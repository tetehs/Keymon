from flask import Flask, render_template, request, redirect, url_for, session
from werkzeug.security import generate_password_hash, check_password_hash
import mysql.connector
from werkzeug.utils import secure_filename
import random
import os
import mercadopago

app = Flask(__name__)
app.secret_key = "chave_super_secreta"
sdk = mercadopago.SDK("APP_USR-5920445768499921-111719-dea89494e9bda0e92b3d58e3dbb2d3a4-2986635413")

@app.route("/pagamento", methods=["POST"])
def pagamento():

    if "id_usuario" not in session:
        return render_template("login.html", erro="Acesso negado!!")

    conexao = conectar_bd()
    cursor = conexao.cursor(dictionary=True)

    cursor.execute("""
        SELECT j.titulo, j.preco, c.quantidade
        FROM carrinho_itens c
        JOIN jogos j ON c.id_jogo = j.id_jogo
        WHERE c.id_usuario = (
        SELECT id_usuario FROM usuarios WHERE usuario = %s
        ) """, (session["usuario"],))

    itens = cursor.fetchall()
    cursor.close()
    conexao.close()

    payment_data = {
        "items": [
            {
                "title": item["titulo"],
                "currency_id": "BRL",
                "unit_price": float(item["preco"]),
                "quantity": item["quantidade"]
            }
            for item in itens
        ],
        "back_urls": {
            "success": "http://127.0.0.1:5000/sucesso",
            "failure": "http://127.0.0.1:5000/erro",
            "pending": "http://127.0.0.1:5000/pendente"
        },
        "marketplace_fee": 0,
        "payer": {
            "name": "Test",
            "surname": "TESTUSER3871384319109958952",
            "email": "thegame10011@gmail.com",
            "phone": {
                "area_code": "11",
                "number": "4444-4444",
            },
        "return": "approved"
        }
    }

    result = sdk.preference().create(payment_data)
    payment = result["response"]

    checkout_url = payment.get("sandbox_init_point") or payment.get("init_point")

    if not checkout_url:
        return f"<h2>Nenhum checkout retornado</h2><pre>{payment}</pre>"

    return redirect(checkout_url)

@app.route("/sucesso")
def sucesso():
    return "<h1>Pagamento aprovado! Obrigado pela compra.</h1>"

@app.route("/erro")
def erro():
    return "<h1>Pagamento não foi concluído.</h1>"

@app.route("/pendente")
def pendente():
    return "<h1>Pagamento pendente de aprovação.</h1>"

#finalizar compra
@app.route("/finalizarcompra")
def finalizar_compra():
    
    if "id_usuario" not in session:
        return render_template("login.html", erro="Acesso negado!!")

    conexao = conectar_bd()
    cursor = conexao.cursor(dictionary=True)

    cursor.execute("""
        SELECT j.id_jogo, j.titulo, j.preco, c.quantidade
        FROM carrinho_itens c
        JOIN jogos j ON c.id_jogo = j.id_jogo
        WHERE c.id_usuario = (
        SELECT id_usuario FROM usuarios WHERE usuario = %s
        )
    """, (session["usuario"],))

    itens = cursor.fetchall()
    cursor.close()
    conexao.close()

    total = sum(item["preco"] * item["quantidade"] for item in itens)

    return render_template("compra.html", itens=itens, total=total)

# Pasta onde as imagens serão salvas
UPLOAD_FOLDER = os.path.join("static", "uploads")
os.makedirs(UPLOAD_FOLDER, exist_ok=True)
app.config["UPLOAD_FOLDER"] = UPLOAD_FOLDER

# Função para conectar ao MySQL
def conectar_bd():
    return mysql.connector.connect(
        host="localhost",
        user="root", 
        password="", 
        database="keymon" 
    )

# Página inicial (carrega os jogos do banco)
@app.route("/")
def feed():
    conexao = conectar_bd()
    cursor = conexao.cursor(dictionary=True)

    # Buscar jogos
    cursor.execute("SELECT * FROM jogos")
    jogos = cursor.fetchall()

    # Buscar propagandas
    cursor.execute("SELECT * FROM propaganda")
    propagandas = cursor.fetchall()

    cursor.close()
    conexao.close()

    # Enviar ambos ao template
    return render_template("feed.html", jogos=jogos, propagandas=propagandas)

# Página do usuário logado
@app.route("/feed/<usuario>")
def feed_usuario(usuario):
    
    if "email" not in session:
        return render_template("login.html", erro="Acesso negado!!")

    # Garante que a URL bate com o usuário da sessão
    if usuario != session["usuario"]:
        return redirect(url_for("feed_usuario", usuario=session["usuario"]))

    conexao = conectar_bd()
    cursor = conexao.cursor(dictionary=True)

    cursor.execute("SELECT * FROM jogos")
    jogos = cursor.fetchall()

    cursor.execute("SELECT * FROM propaganda")
    propagandas = cursor.fetchall()

    cursor.close()
    conexao.close()

    return render_template("feed.html", jogos=jogos, propagandas=propagandas, usuario=session["usuario"])

# Página individual de jogo
@app.route("/jogo/<link>")
def jogo(link):

    conexao = conectar_bd()
    cursor = conexao.cursor(dictionary=True, buffered=True)

    cursor.execute("SELECT * FROM jogos WHERE link = %s", (link,))
    jogo = cursor.fetchone()

    cursor.close()
    conexao.close()

    if not jogo:
        return "Jogo não encontrado", 404

    return render_template("jogo.html", jogo=jogo)

# Página de jogo editavel
@app.route("/jogoedit/<link>")
def jogoedit(link):
    
    if session["status"] not in ["admin", "mod"]:
        return render_template("feed.html", erro="Acesso negado!!")
    
    conexao = conectar_bd()
    cursor = conexao.cursor(dictionary=True)

    cursor.execute("SELECT * FROM jogos WHERE link = %s", (link,))
    jogo = cursor.fetchone()

    cursor.close()
    conexao.close()

    if not jogo:
        return "Jogo não encontrado", 404

    return render_template("jogoedit.html", jogo=jogo)

# Pesquisa (busca jogos por título ou descrição)
@app.route("/pesquisa", methods=["POST"])
def pesquisa():
    termo = request.form.get("BUSCA")

    conexao = conectar_bd()
    cursor = conexao.cursor(dictionary=True)
    cursor.execute("""
        SELECT * FROM jogos 
        WHERE titulo LIKE %s OR descricao LIKE %s OR link LIKE %s
    """, (f"%{termo}%", f"%{termo}%", f"%{termo}%"))
    resultados = cursor.fetchall()
    cursor.close()
    conexao.close()

    # Envia os dados para o HTML
    return render_template("resultados.html", termo=termo, resultados=resultados)

def gerar_uid():
    return random.randint(1000000, 9999999)

# Registro (cadastro de usuário)
@app.route("/addjogo", methods=["GET", "POST"])
def addjogo():
    
    # Verifica se é um administrador
    if "id_usuario" not in session:
        return render_template("login.html", erro="Acesso negado!!")
    
    if session["status"] not in ["admin", "mod"]:
        return render_template("feed.html", erro="Acesso negado!!")
    
    if request.method == "POST":
        titulo = request.form.get("titulo")
        localizacao = request.form.get("localizacao")
        descricao = request.form.get("descricao")
        preco = request.form.get("preco")
        imagem_capa = request.form.get("imagem_capa")
        link = request.form.get("link")
        trailer = request.form.get("trailer")
        img_trailer = request.form.get("img_trailer")
        img_1 = request.form.get("img_1")
        img_2 = request.form.get("img_2")
        img_3 = request.form.get("img_3")

        conexao = conectar_bd()
        cursor = conexao.cursor()
        
        try:
            cursor.execute("""INSERT INTO jogos (titulo, localizacao, descricao, preco, imagem_capa, link, trailer, img_trailer, img_1, img_2, img_3)
            VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s)""", 
            (titulo, localizacao, descricao, preco, imagem_capa, link, trailer, img_trailer, img_1, img_2, img_3))
            conexao.commit()
        except mysql.connector.Error as err:
            # Tratamento de erros (Jogo já existe)
            return render_template("addjogo.html", erro=f"Jogo já existe!")
        finally:
            cursor.close()
            conexao.close()

        return redirect(url_for("feed_usuario", usuario=session["id_usuario"]))

    return render_template("addjogo.html")  

# Registro (cadastro de usuário)
@app.route("/registro", methods=["GET", "POST"])
def registro():
    
    if request.method == "POST":
        id_usuario = gerar_uid
        usuario = request.form.get("usuario")
        nome = request.form.get("nome")
        email = request.form.get("email")
        senha = request.form.get("senha")
        confirmar_senha = request.form.get("confirmar_senha")

        # Confere se as senhas coincidem
        if not senha or senha != confirmar_senha:
            return render_template("registro.html", erro="As senhas não coincidem!")

        # Gera hash seguro da senha
        senha_hash = generate_password_hash(senha)

        conexao = conectar_bd()
        cursor = conexao.cursor()
        
        try:
            cursor.execute(
                "INSERT INTO usuarios (usuario, nome, email, senha) VALUES (%s, %s, %s, %s)",
                (usuario, nome, email, senha_hash)
            )
            conexao.commit()
        except mysql.connector.Error as err:
            # Tratamento de erros (usuário ou email duplicado)
            return render_template("registro.html", erro=f"Usuário já existe!")
        finally:
            cursor.close()
            conexao.close()

        return redirect(url_for("login"))

    return render_template("registro.html")

# Login
@app.route("/login", methods=["GET", "POST"])
def login():
    if request.method == "POST":
        email = request.form.get("email")
        senha = request.form.get("senha")

        conexao = conectar_bd()
        cursor = conexao.cursor(dictionary=True)
        cursor.execute("SELECT * FROM usuarios WHERE email = %s", (email,))
        usuario = cursor.fetchone()
        cursor.close()
        conexao.close()

        # Verifica se existe e confere senha com hash
        if usuario is None:
            return render_template("login.html", erro="Usuário não encontrado!")

        if usuario["status"] not in ['cliente','admin','mod']:
            return render_template("login.html", erro="Usuário desativado!")

        if not check_password_hash(usuario["senha"], senha):
            return render_template("login.html", erro="Senha incorreta!")

        # Login válido - salva sessão
        session["email"] = usuario["email"]
        session["usuario"] = usuario["usuario"]
        session["id_usuario"] = usuario["id_usuario"]
        session["status"] = usuario["status"]

        if usuario["status"] in ["admin", "mod"]:
            return redirect(url_for("admin"))
        else:
            return redirect(url_for("feed_usuario", usuario=usuario["usuario"]))

    return render_template("login.html")

#Administração
@app.route("/admin")
def admin():
    
    # Verifica se é um administrador
    if "id_usuario" not in session:
        return render_template("login.html", erro="Acesso negado!!")
    
    if session["status"] not in ["admin", "mod"]:
        return render_template("feed.html", erro="Acesso negado!!")

    # Se for admin continua
    conexao = conectar_bd()
    cursor = conexao.cursor(dictionary=True)
    cursor.execute("SELECT * FROM usuarios")
    usuarios = cursor.fetchall()

    cursor.close()
    conexao.close()
    
    return render_template("admin.html", usuarios=usuarios)

#Inativar usuario
@app.route("/inativar_usuario/<int:id>", methods=["POST"])
def inativar_usuario(id):

    conexao = conectar_bd()
    cursor = conexao.cursor()
    cursor.execute("UPDATE usuarios SET status = 'inativo' WHERE id_usuario = %s", (id,))
    conexao.commit()
    cursor.close()
    conexao.close()
    
    return redirect(url_for("admin"))

#Reativar usuario
@app.route("/reativar_usuario/<int:id>", methods=["POST"])
def reativar_usuario(id):
    
    conexao = conectar_bd()
    cursor = conexao.cursor()
    cursor.execute("UPDATE usuarios SET status = 'cliente' WHERE id_usuario = %s", (id,))
    conexao.commit()
    cursor.close()
    conexao.close()

    return redirect(url_for("admin"))

#Deletar usuario
@app.route("/deletar_usuario/<int:id>", methods=["POST"])
def deletar_usuario(id):
    
    conexao = conectar_bd()
    cursor = conexao.cursor()
    cursor.execute("DELETE FROM usuarios WHERE id_usuario = %s", (id,))
    conexao.commit()
    cursor.close()
    conexao.close()

    return redirect(url_for("admin"))

#Definir cliente
@app.route("/definir_cliente/<int:id>", methods=["POST"])
def definir_cliente(id):
    
    conexao = conectar_bd()
    cursor = conexao.cursor()
    cursor.execute("UPDATE usuarios SET status = 'cliente' WHERE id_usuario = %s", (id,))
    conexao.commit()
    cursor.close()
    conexao.close()

    return redirect(url_for("admin"))

#Definir moderador
@app.route("/definir_moderador/<int:id>", methods=["POST"])
def definir_moderador(id):
    
    conexao = conectar_bd()
    cursor = conexao.cursor()
    cursor.execute("UPDATE usuarios SET status = 'mod' WHERE id_usuario = %s", (id,))
    conexao.commit()
    cursor.close()
    conexao.close()

    return redirect(url_for("admin"))

# Logout
@app.route("/logout")
def logout():
    session.clear()  # Remove o usuário da sessão
    return redirect(url_for("feed"))  # Redireciona para a tela de login

@app.context_processor
def contexto_imagem_perfil():
    if "id_usuario" in session:
        imagem = obter_imagem_perfil(session["id_usuario"])
    else:
        imagem = "keymon_usuario.jpg"
    return {"imagem_perfil": imagem}

def obter_imagem_perfil(id_usuario):
    conexao = conectar_bd()
    cursor = conexao.cursor(dictionary=True)

    cursor.execute("SELECT imagem_perfil FROM usuarios WHERE id_usuario = %s", (id_usuario,))
    resultado = cursor.fetchone()

    cursor.close()
    conexao.close()

    if resultado and resultado.get("imagem_perfil"):
        return resultado["imagem_perfil"]
    return "keymon_usuario.jpg"

@app.route("/perfil")
def perfil():

    if "usuario" not in session:
        return render_template("login.html", erro="Usuário não está logado!")  # Redireciona para a página de login
    
    usuario = session["usuario"]

    conexao = conectar_bd()
    cursor = conexao.cursor(dictionary=True)
    cursor.execute("SELECT * FROM usuarios WHERE usuario = %s", (usuario,))
    usuario = cursor.fetchone()
    conexao.close()

    if usuario:
        if not usuario["imagem_perfil"]:
            usuario["imagem_perfil"] = "keymon_usuario.jpg"
        return render_template("perfil.html", usuario=usuario)
    else:
        return "Usuário não encontrado", 404


@app.route("/upload_imagem_perfil", methods=["POST"])
def upload_imagem_perfil():

    if "usuario" not in session:
        return render_template("login.html", erro="Usuário não está logado!")  # Redireciona para a página de login

    if "imagem" not in request.files:
        return "Nenhum arquivo enviado", 400

    imagem = request.files["imagem"]
    if imagem.filename == "":
        return "Nenhum arquivo selecionado", 400

    nome_arquivo = secure_filename(imagem.filename)
    caminho = os.path.join(app.config["UPLOAD_FOLDER"], nome_arquivo)
    imagem.save(caminho)

    conexao = conectar_bd()
    cursor = conexao.cursor()
    cursor.execute(
        "UPDATE usuarios SET imagem_perfil = %s WHERE id_usuario = %s",
        (nome_arquivo, session["id_usuario"])
    )
    conexao.commit()
    cursor.close()
    conexao.close()

    return redirect(url_for("perfil"))

# Carrinho
@app.route("/carrinho")
def carrinho():
    
    if "usuario" not in session:
        return render_template("login.html", erro="Usuário não está logado!")  # Redireciona para a página de login

    conexao = conectar_bd()
    cursor = conexao.cursor(dictionary=True)

    cursor.execute("""
        SELECT j.id_jogo, j.titulo, j.preco, j.imagem_capa, c.quantidade
        FROM carrinho_itens c
        JOIN jogos j ON c.id_jogo = j.id_jogo
        WHERE c.id_usuario = (
        SELECT id_usuario FROM usuarios WHERE usuario = %s
        )
    """, (session["usuario"],))

    itens = cursor.fetchall()
    cursor.close()
    conexao.close()

    total = sum(item["preco"] * item["quantidade"] for item in itens)

    return render_template("carrinho.html", itens=itens, total=total)

# Adicionar jogo ao carrinho
@app.route("/adicionar_carrinho/<int:id_jogo>", methods=["POST"])
def adicionar_carrinho(id_jogo):
    if "usuario" not in session:
        return redirect(url_for("login"))

    conexao = conectar_bd()
    cursor = conexao.cursor(dictionary=True)

    # Pega o id do usuário logado
    cursor.execute("SELECT id_usuario FROM usuarios WHERE usuario = %s", (session["usuario"],))
    user = cursor.fetchone()

    if user:
        cursor.execute("""
            INSERT INTO carrinho_itens (id_usuario, id_jogo, quantidade)
            VALUES (%s, %s, 1)
            ON DUPLICATE KEY UPDATE quantidade = quantidade + 1
        """, (user["id_usuario"], id_jogo))
        conexao.commit()

    cursor.close()
    conexao.close()

    return redirect(url_for("carrinho"))

#remover carrinho
@app.route("/remover_carrinho/<int:id_jogo>", methods=["POST"])
def remover_carrinho(id_jogo):
    conexao = conectar_bd()
    cursor = conexao.cursor(dictionary=True)

    cursor.execute("SELECT id_usuario FROM usuarios WHERE usuario = %s", (session["usuario"],))
    user = cursor.fetchone()

    if user:
        # Diminui a quantidade ou remove o item
        cursor.execute("""
            UPDATE carrinho_itens
            SET quantidade = quantidade - 1
            WHERE id_usuario = %s AND id_jogo = %s
        """, (user["id_usuario"], id_jogo))
        conexao.commit()

        # Remove se a quantidade for 0
        cursor.execute("""
            DELETE FROM carrinho_itens
            WHERE quantidade <= 0
        """)
        conexao.commit()

    cursor.close()
    conexao.close()

    return redirect(url_for("carrinho"))

if __name__ == "__main__":
    app.run(debug=True) 