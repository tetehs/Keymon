CREATE DATABASE  IF NOT EXISTS `keymon` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `keymon`;
-- MySQL dump 10.13  Distrib 8.0.42, for Win64 (x86_64)
--
-- Host: localhost    Database: keymon
-- ------------------------------------------------------
-- Server version	9.1.0

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `carrinho_itens`
--

DROP TABLE IF EXISTS `carrinho_itens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `carrinho_itens` (
  `id_carrinho_item` int NOT NULL AUTO_INCREMENT,
  `id_usuario` int DEFAULT NULL,
  `id_jogo` int DEFAULT NULL,
  `quantidade` int DEFAULT '1',
  PRIMARY KEY (`id_carrinho_item`),
  UNIQUE KEY `unico_usuario_jogo` (`id_usuario`,`id_jogo`),
  KEY `id_jogo` (`id_jogo`)
) ENGINE=MyISAM AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `carrinho_itens`
--

LOCK TABLES `carrinho_itens` WRITE;
/*!40000 ALTER TABLE `carrinho_itens` DISABLE KEYS */;
INSERT INTO `carrinho_itens` VALUES (1,1,1,1),(2,1,2,1),(4,12,1,1),(5,5175662,1,1),(6,5175662,2,1),(7,5175662,3,1),(8,5175662,4,1),(9,5175662,5,1),(10,5175662,6,1),(11,5175662,7,1);
/*!40000 ALTER TABLE `carrinho_itens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jogos`
--

DROP TABLE IF EXISTS `jogos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jogos` (
  `id_jogo` int NOT NULL AUTO_INCREMENT,
  `titulo` varchar(150) NOT NULL,
  `localizacao` text,
  `descricao` text,
  `preco` decimal(6,2) NOT NULL,
  `imagem_capa` varchar(500) DEFAULT NULL,
  `link` text,
  `trailer` varchar(500) DEFAULT NULL,
  `img_trailer` varchar(500) DEFAULT NULL,
  `img_1` varchar(500) DEFAULT NULL,
  `img_2` varchar(500) DEFAULT NULL,
  `img_3` varchar(500) DEFAULT NULL,
  `tags` enum('jogo') DEFAULT (_utf8mb4'jogo'),
  PRIMARY KEY (`id_jogo`)
) ENGINE=MyISAM AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jogos`
--

LOCK TABLES `jogos` WRITE;
/*!40000 ALTER TABLE `jogos` DISABLE KEYS */;
INSERT INTO `jogos` VALUES (1,'Marvels Spider-Man 2','GLOBAL','Peter Parker e Miles Morales voltam em uma nova e emocionante aventura em Nova York. Agora, os dois heróis precisam lidar com seus próprios dilemas pessoais enquanto enfrentam ameaças poderosas que colocam a cidade em risco — incluindo o temido Venom. Com gráficos impressionantes, movimentação fluida e combates ainda mais dinâmicos, o jogo entrega uma experiência cinematográfica cheia de ação, emoção e humor característico do Homem-Aranha. O sistema de troca entre Peter e Miles traz variedade ao gameplay, e a narrativa explora profundamente o lado humano por trás das máscaras. Uma sequência épica e imperdível para os fãs da Marvel.',130.00,'https://i.gadgets360cdn.com/products/large/spider-man-2-poster-1543x2160-1686288382.jpg','spiderman2','https://www.youtube.com/embed/qIQ3xNqkVC4?rel=0&modestbranding=1&showinfo=0&controls=1','https://i.postimg.cc/grXzhStQ/imagem-video-spider.png','https://shared.fastly.steamstatic.com/store_item_assets/steam/apps/2651280/ss_e4b67059ddedaeebd91fce113745f3eb99736f56.jpg','https://shared.fastly.steamstatic.com/store_item_assets/steam/apps/2651280/ss_7ef8bc176702470fdc73f62f8e537c3912e70444.jpg','https://shared.fastly.steamstatic.com/store_item_assets/steam/apps/2651280/ss_cde4862328227ea8cfb2981c92b6411b705ed0f4.jpg','jogo'),(2,'Halo 2','BRASIL','O icônico Master Chief retorna em uma guerra de proporções galácticas contra a aliança alienígena Covenant. Halo 2 aprofunda o universo da franquia, apresentando uma narrativa que alterna entre a perspectiva do herói humano e do Arbiter, um guerreiro Covenant em busca de redenção. Com melhorias gráficas marcantes, trilha sonora inesquecível e o modo multiplayer que redefiniu o gênero de tiro, Halo 2 é considerado um dos maiores marcos da história dos videogames. É uma experiência épica de ficção científica que combina ação intensa e momentos emocionantes de narrativa.',50.00,'https://th.bing.com/th/id/R.7544d71bf9e6ca19c0008bce97dd8889?rik=SyOMWW0qvmAhrw&pid=ImgRaw&r=0','halo2','https://www.youtube.com/embed/hLC1mVEJHe8?si=v0IJ1yDeBxYjV6ep','https://i.postimg.cc/VkspXyZK/halo2thumb.jpg','https://shared.fastly.steamstatic.com/store_item_assets/steam/apps/1064270/ss_b2f12273fa46c3865ed9af9368f52c94b6756155.jpg','https://shared.fastly.steamstatic.com/store_item_assets/steam/apps/1064270/ss_6dff6845e542f78a244bdf36fc1d06450e2ba947.jpg','https://shared.fastly.steamstatic.com/store_item_assets/steam/apps/1064270/ss_7143cc786cc7a1876051a28c3dedae7292275cfe.jpg','jogo'),(3,'Minecraft Java & Bedrock Edition','GLOBAL','Minecraft é um jogo de mundo aberto onde você pode explorar, construir e sobreviver. O jogador pode criar estruturas, minerar recursos e enfrentar criaturas no modo sobrevivência ou simplesmente construir livremente no modo criativo. O universo de Minecraft é gerado proceduralmente, garantindo que cada aventura seja diferente. Além disso, o jogo suporta multiplayer, permitindo que amigos se unam para explorar, construir ou competir em minijogos.',80.00,'https://upload.wikimedia.org/wikipedia/pt/9/9c/Minecraft_capa.png','minecraft','https://www.youtube.com/embed/qNMfF9TYETM?si=q_EF2ActU0ie74hJ','https://i.postimg.cc/0NL3wzJ3/minethumb.jpg','https://tse4.mm.bing.net/th/id/OIP.kycbe9csHCb1krXrOfTJzAHaEK?rs=1&pid=ImgDetMain&o=7&rm=3','https://png.pngtree.com/background/20230611/original/pngtree-minecraft-castle-in-the-middle-of-the-mountains-picture-image_3136285.jpg','https://wallpapers.com/images/hd/beautiful-minecraft-pink-mountain-jeiwb83n9yvg474y.jpg','jogo'),(4,'Mortal Kombat 11','GLOBAL','O tempo é o campo de batalha em Mortal Kombat 11, onde os lutadores clássicos e novos colidem em uma história cheia de reviravoltas. Kronika, a guardiã do tempo, busca reiniciar a história para restaurar a ordem, e heróis e vilões precisam se unir — ou se destruir — para decidir o destino do universo. Com gráficos ultrarrealistas, personalização profunda de personagens e o icônico sistema de Fatalities e Brutalities, o jogo entrega combates intensos e cheios de impacto. É a combinação perfeita entre nostalgia e modernidade, mantendo viva a brutalidade lendária da série.',25.00,'https://i.pinimg.com/736x/b6/0d/fb/b60dfb434303e1ff5954c5112f5d3a7a.jpg','mortalkombat11','https://www.youtube.com/embed/UoTams2yc0s?si=Uy6wWJoG341j14et','https://i.postimg.cc/nLcVPwRt/mk11thumbcerta.jpg','https://shared.fastly.steamstatic.com/store_item_assets/steam/apps/976310/ss_e5cd8debd74027dbfafd9729fc32986a63393333.jpg','https://shared.fastly.steamstatic.com/store_item_assets/steam/apps/976310/ss_ecddafdaee86bfb66b0a7290dda445f43195b48d.jpg','https://shared.fastly.steamstatic.com/store_item_assets/steam/apps/976310/ss_aa70f659fe14e3c07033474249096b60c17021b3.jpg','jogo'),(5,'Blasphemous','GLOBAL','Em Cvstodia, um reino sombrio e cheio de penitência, você assume o papel do Penitente, o único sobrevivente do Massacre da Tristeza Silenciosa. Com uma estética inspirada na arte sacra e no sofrimento religioso, o jogo mistura plataforma e ação em um estilo metroidvania, com combate desafiador e atmosfera densa. Cada inimigo e cenário carrega simbolismos profundos sobre culpa, fé e redenção. “Blasphemous” é brutal e belo ao mesmo tempo — um mergulho perturbador e fascinante na dor e no arrependimento.',95.00,'https://conteudo.imguol.com.br/c/entretenimento/45/2019/09/18/blasphemous-capa-1568816789937_v2_450x600.jpg','blasphemous','https://www.youtube.com/embed/T3SxYMu5qGY?si=PzYGz7P-yr7AzujG','https://i.postimg.cc/yYz60dHV/blasphomous-thumb.png','https://shared.fastly.steamstatic.com/store_item_assets/steam/apps/774361/ss_23c70f980432d67b527ed562a42c41f55d9f9fc8.jpg','https://shared.fastly.steamstatic.com/store_item_assets/steam/apps/774361/ss_770720a3db9408ae7ae6625ba157bfb9195a3a68.jpg','https://shared.fastly.steamstatic.com/store_item_assets/steam/apps/774361/ss_18ba96d8179a90adb569efd2362110be142048b5.jpg','jogo'),(6,'Devil May Cry 5','GLOBAL','Os caçadores de demônios estão de volta! Nero, Dante e o misterioso V se unem em uma batalha contra forças demoníacas que ameaçam destruir o mundo. Cada personagem possui um estilo único de combate e habilidades especiais, permitindo combinações espetaculares de golpes, acrobacias e armas. O jogo é um show de ação frenética, trilha sonora eletrizante e humor característico da série. Com gráficos incríveis e gameplay fluido, Devil May Cry 5 é um espetáculo visual e técnico, perfeito para quem ama ação estilosa e personagens carismáticos.',100.00,'https://i.pinimg.com/736x/84/25/0b/84250b333f9d66307323f4b07a12e582.jpg','devilmaycry5','https://www.youtube.com/embed/dG6_CAdiLPM?si=eoN1ZiVmehNl8Mpy','https://i.postimg.cc/h4myH47c/dmc5-thumb.png','https://shared.fastly.steamstatic.com/store_item_assets/steam/apps/601150/ss_d1e0b403f593f17ad195c5382a7788d71c6f406a.jpg','https://shared.fastly.steamstatic.com/store_item_assets/steam/apps/601150/ss_f669d4627db07e61b87728d94d72bc1eabfd0349.jpg','https://shared.fastly.steamstatic.com/store_item_assets/steam/apps/601150/ss_4ce180ed8979a51c72de51f985e9e9ba13500508.jpg','jogo'),(7,'Forza Horizon 5','AMÉRICA LATINA','Acelere pelas paisagens vibrantes do México em um dos mundos abertos mais belos já criados. Forza Horizon 5 oferece liberdade total: participe de corridas, descubra segredos escondidos, explore vulcões, selvas, desertos e cidades cheias de vida. Com mais de 500 carros detalhados e personalizáveis, condições climáticas dinâmicas e eventos em tempo real, cada corrida se torna uma experiência única. É mais do que um jogo de corrida — é uma celebração da cultura automotiva, da música e da diversão sem limites.',200.00,'https://store-images.s-microsoft.com/image/apps.23625.13806078025361171.9723cf5e-1e29-4d9d-ad0a-cc37a95bb75d.e02f4ead-d89b-45cd-8eb5-5dcbf44ae91f','forzahorizon5','https://www.youtube.com/embed/FYH9n37B7Yw?si=L_TteW_1IkYoQYvp','https://i.postimg.cc/CKgZcNDz/FORZATHUMB.jpg','https://shared.fastly.steamstatic.com/store_item_assets/steam/apps/1551360/ss_cf56e25a0290556ba83229eb0ab370d10be0407c.jpg','https://shared.fastly.steamstatic.com/store_item_assets/steam/apps/1551360/ss_3654a5988db68f9b47740f9f6a9299682c365599.jpg','https://shared.fastly.steamstatic.com/store_item_assets/steam/apps/1551360/ss_733100a0e305025cfea4797c14cb55a9e2673521.jpg','jogo'),(8,'Star Wars Jedi: Fallen Order','GLOBAL','Após a execução da Ordem 66, quase todos os Jedi foram exterminados. Você é Cal Kestis, um jovem padawan sobrevivente que vive escondido até ser forçado a enfrentar seu destino. Em uma jornada épica pelo universo Star Wars, Cal precisa dominar a Força, reconstruir seu sabre de luz e encarar o temido Império. O jogo mistura exploração, combate com sabre de luz, e narrativa cinematográfica, recriando com perfeição o clima clássico da saga. É uma aventura de redenção, coragem e poder — ideal para fãs e novos jogadores.',50.00,'https://i.pinimg.com/1200x/9d/43/be/9d43be03888e0c4a9c6a8f3bbb47968b.jpg','starwarsjedifallenorder','https://www.youtube.com/embed/xIl2z5wwjdA?si=4zrj5nPBzScyvpFG','https://i.postimg.cc/x8DTdjRq/JEDITHUMB.jpg','https://shared.fastly.steamstatic.com/store_item_assets/steam/apps/1172380/ss_cfad9481db1a3b68fb5fcb2298cfc74bcb6a469e.jpg','https://shared.fastly.steamstatic.com/store_item_assets/steam/apps/1172380/ss_fcdc1d9848bbc604fb38e1b740eee00e90b0a366.jpg','https://shared.fastly.steamstatic.com/store_item_assets/steam/apps/1172380/ss_045d78dba983384cf8282e617e7ba04e40a9e2e9.jpg','jogo'),(9,'Stardew Valley','GLOBAL','Cansado da vida agitada da cidade, você herda uma antiga fazenda no interior e decide começar uma nova vida. Stardew Valley combina agricultura, relacionamentos e aventura em um dos jogos mais aconchegantes e viciantes já feitos. Plante, crie animais, pesque, explore cavernas e participe de eventos da vila enquanto constrói laços com os moradores. Por trás da simplicidade, há profundidade e emoção — é um jogo sobre crescer, recomeçar e encontrar sentido nas pequenas coisas.',20.00,'https://store-images.s-microsoft.com/image/apps.44413.65985311967005000.4f51b5e9-febf-4990-8951-33ba59b634c9.924253ef-36b2-4cc0-8bb1-9a97c88d4828','stardewvalley','https://www.youtube.com/embed/ot7uXNQskhs?si=X5csilEJTm5HYaxC','https://i.postimg.cc/qMKyQgYb/STVLTHUMB.jpg','https://shared.fastly.steamstatic.com/store_item_assets/steam/apps/413150/ss_9ac899fe2cda15d48b0549bba77ef8c4a090a71c.jpg','https://shared.fastly.steamstatic.com/store_item_assets/steam/apps/413150/ss_30aeedc47e731232ade368831a598d6545346f70.jpg','https://shared.fastly.steamstatic.com/store_item_assets/steam/apps/413150/ss_64d942a86eb527ac817f30cc04406796860a6fc1.jpg','jogo'),(10,'Bloodborne','GLOBAL','Em meio à sombria cidade de Yharnam, amaldiçoada por uma praga que transforma pessoas em monstros, você se torna um caçador em busca da verdade. “Bloodborne” é conhecido por seu combate rápido, ambientação gótica e narrativa enigmática contada por meio de detalhes e simbolismos. Cada passo é um desafio, cada inimigo é um terror. É um jogo que mistura horror, ação e filosofia, recompensando quem ousa mergulhar em sua atmosfera perturbadora e magnífica.',85.00,'https://i.pinimg.com/736x/45/a2/b9/45a2b9db104fc92313ac815bcf8af71d.jpg','bloodborne','https://www.youtube.com/embed/G203e1HhixY?si=J1y-ndnzxOq8vlgC','https://i.postimg.cc/Hng7V14L/bloodbounrethumb.jpg','https://tse1.mm.bing.net/th/id/OIP.Dg8Q_k5d4KVhen-U5MRVEQHaEK?rs=1&pid=ImgDetMain&o=7&rm=3','https://tech4gamers.com/wp-content/uploads/2022/09/Bloodborne-Featured-Image-1.jpg','https://th.bing.com/th/id/R.8f4c9ed5d354a466b6ea0a864d4e85d0?rik=nf9rsCb7VUc0FQ&pid=ImgRaw&r=0','jogo'),(11,'Control','GLOBAL','Você é Jesse Faden, nova diretora do Federal Bureau of Control, uma agência secreta que investiga fenômenos paranormais. Ao explorar o misterioso Prédio Mais Antigo, Jesse descobre segredos, ganha poderes telecinéticos e enfrenta uma entidade corrompida conhecida como o Hiss. Com visual surreal, narrativa intrigante e ambientação única, “Control” desafia as leis da física e da realidade, entregando uma experiência intensa e inteligente, onde cada sala esconde algo extraordinário.',70.00,'https://th.bing.com/th/id/R.ce2f822c73e806128369ffabf65daeac?rik=hL9c%2bKgvWbC%2bfw&pid=ImgRaw&r=0','control','https://www.youtube.com/embed/F74LLDhAhhI?si=HlmAGnd_F_xkdZ9s','https://i.postimg.cc/fTHJh9Fk/control-thumb.jpg','https://shared.fastly.steamstatic.com/store_item_assets/steam/apps/870780/ss_455ab81ea90f5668ff384d60d68baef1e2e74e55.jpg','https://shared.fastly.steamstatic.com/store_item_assets/steam/apps/870780/ss_06b7e4baac0ac7f2ecfcc8d3198f707339c6296f.jpg','https://shared.fastly.steamstatic.com/store_item_assets/steam/apps/870780/ss_8376498631b089e52fb5c75ffe119e0de5e6aed1.jpg','jogo'),(12,'Elden Ring','GLOBAL','De Hidetaka Miyazaki e George R. R. Martin, nasce um mundo vasto e repleto de mistérios: as Terras Intermédias. Você é um “Maculado”, destinado a restaurar o Elden Ring e se tornar o Lorde Prístino. Com liberdade total para explorar, o jogador enfrenta criaturas colossais, cavaleiros lendários e deuses esquecidos. “Elden Ring” combina o desafio característico da FromSoftware com um mundo aberto riquíssimo, tornando-se um dos maiores épicos de fantasia e aventura da história dos games.',260.00,'https://digiseller.ru/preview/1034230/p1_3295515_507b2716.jpeg','eldenring','https://www.youtube.com/embed/E3Huy2cdih0?si=ksLVOOuTdWc3Mpb5','https://i.postimg.cc/WbfbyPFf/elden-ring-thumb.jpg','https://shared.fastly.steamstatic.com/store_item_assets/steam/apps/1245620/ss_510a02cf3045e841e180f2b77fb87545e0c8b59d.jpg','https://shared.fastly.steamstatic.com/store_item_assets/steam/apps/1245620/ss_c2baf8aada6140beee79d701d14043899e91af47.jpg','https://shared.fastly.steamstatic.com/store_item_assets/steam/apps/1245620/ss_ef61b771ee6b269b1f0cb484233e07a0bfb5f81b.jpg','jogo'),(13,'God of War Ragnarök','GLOBAL','Após os eventos do jogo anterior, Kratos e seu filho Atreus enfrentam o início do Ragnarök, o fim dos tempos na mitologia nórdica. Enquanto tentam compreender o papel de Atreus no destino do mundo, pai e filho enfrentam deuses, monstros e dilemas pessoais. Com narrativa emocional, combates brutais e visuais de tirar o fôlego, “God of War Ragnarök” é uma obra-prima sobre amor, perda e redenção — encerrando com maestria a saga nórdica de Kratos.',235.00,'https://tse3.mm.bing.net/th/id/OIP.oJOrbGoF8UQJs24_npxd2wHaKc?w=496&h=700&rs=1&pid=ImgDetMain&o=7&rm=3','godofwarragnarok','https://www.youtube.com/embed/EE-4GvjKcfs?si=zzGeRCZBUENc_qjv','https://i.postimg.cc/hj75KTpF/godofwar-ranthumb.jpg','https://shared.fastly.steamstatic.com/store_item_assets/steam/apps/2322010/ss_c6240e5611e6aa1c2219dbf778f79b2b5244d912.jpg','https://shared.fastly.steamstatic.com/store_item_assets/steam/apps/2322010/ss_974a7b998c0c14da7fe52a342cf36c98850a57ac.jpg','https://shared.fastly.steamstatic.com/store_item_assets/steam/apps/2322010/ss_05f27139b15c5410d07cd59b7b52adbdf73e13da.jpg','jogo'),(14,'Death Stranding','GLOBAL','Em um futuro devastado por eventos sobrenaturais, o mundo foi desconectado. Você é Sam Porter Bridges, um entregador encarregado de reconectar cidades isoladas e reconstruir os laços da humanidade. Criado por Hideo Kojima, “Death Stranding” mistura exploração, narrativa filosófica e elementos únicos de jogabilidade, onde cada entrega representa esperança e conexão. É uma experiência profunda, solitária e emocional sobre o peso da responsabilidade, a importância das conexões e o significado de seguir em frente — mesmo quando tudo parece perdido.',140.00,'https://i.pinimg.com/736x/ab/ac/01/abac0156d9ae0681653e942ed442c8e0.jpg','deathstranding','https://www.youtube.com/embed/H2Hy96sOnq8?si=drMN3ZSG92sZY0pS','https://i.postimg.cc/DyCdYmPX/death-strandthumb.jpg','https://shared.fastly.steamstatic.com/store_item_assets/steam/apps/1850570/ss_f64a1140651ff5af30eb63bb6e5b41753d00a98e.jpg','https://shared.fastly.steamstatic.com/store_item_assets/steam/apps/1850570/ss_b8461572e3737f09012decf301bf228c5dea74dd.jpg','https://shared.fastly.steamstatic.com/store_item_assets/steam/apps/1850570/ss_d47bde2e349606b3ef1f641e2d8fb7ccf1adba77.jpg','jogo'),(15,'Hollow Knight','GLOBAL','Hollow Knight é um jogo 2D que combina exploração, combate e resolução de quebra-cabeças. O jogador controla um cavaleiro que explora um vasto mundo interconectado, enfrentando inimigos e chefes desafiadores. O jogo é conhecido por sua mecânica de combate fluida e pela necessidade de adquirir novas habilidades para acessar áreas anteriormente inacessíveis. O cavaleiro utiliza uma arma chamada ferrão e pode aprender magias que permitem ataques à distância. A narrativa de Hollow Knight é sutil e fragmentada, revelada através de encontros com NPCs, itens encontrados e o ambiente do jogo. O jogador deve explorar o reino de Hallownest, que está infestado por uma corrupção causada por um deus esquecido, e descobrir como ajudar as criaturas afetadas. ',40.00,'https://i.ibb.co/zWDyFffx/OIP.jpeg','hollowknight','https://www.youtube.com/embed/nSPJXlYjENE?si=8qJC5kJnyMiAMyL0','https://i.postimg.cc/0NSnX91F/hollowknightthumb.png','https://shared.fastly.steamstatic.com/store_item_assets/steam/apps/367520/ss_bd76bd88bc5334ee56ae3d5f0d8dec4455e8e3b8.jpg','https://shared.fastly.steamstatic.com/store_item_assets/steam/apps/367520/ss_92c7e8f34c00bdb455070ecdd5b746f0d2f6d808.jpg','https://shared.fastly.steamstatic.com/store_item_assets/steam/apps/367520/ss_33a645903d6dd9beec39f272a3daf57174a6cc26.jpg','jogo');
/*!40000 ALTER TABLE `jogos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `propaganda`
--

DROP TABLE IF EXISTS `propaganda`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `propaganda` (
  `id_propaganda` int NOT NULL AUTO_INCREMENT,
  `imagem` varchar(255) NOT NULL,
  PRIMARY KEY (`id_propaganda`)
) ENGINE=MyISAM AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `propaganda`
--

LOCK TABLES `propaganda` WRITE;
/*!40000 ALTER TABLE `propaganda` DISABLE KEYS */;
INSERT INTO `propaganda` VALUES (1,'https://i.ibb.co/GfNQKZBF/natal-real.jpg'),(2,'https://i.ibb.co/HfD56czt/ano-novo.jpg'),(3,'https://i.ibb.co/TxdNYw1m/blackfriday.jpg'),(4,'https://i.ibb.co/wGYZHHz/halloween.jpg'),(5,'https://i.ibb.co/gbQK7FQV/sobrevivencia.jpg'),(6,'https://i.ibb.co/vx4JG6Tp/ver-o.jpg');
/*!40000 ALTER TABLE `propaganda` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuarios`
--

DROP TABLE IF EXISTS `usuarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuarios` (
  `id_usuario` bigint NOT NULL,
  `usuario` varchar(100) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `email` varchar(60) NOT NULL,
  `senha` varchar(255) NOT NULL,
  `status` enum('cliente','inativo','admin','mod') DEFAULT 'cliente',
  `imagem_perfil` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id_usuario`),
  UNIQUE KEY `usuario` (`usuario`),
  UNIQUE KEY `email` (`email`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuarios`
--

LOCK TABLES `usuarios` WRITE;
/*!40000 ALTER TABLE `usuarios` DISABLE KEYS */;
INSERT INTO `usuarios` VALUES (5175662,'Admin','Admin do Keymon','Admin','scrypt:32768:8:1$xYjOXNRN4KcBN77m$7156fb2fbcd296c77e6f6fdf21d3543e7b7fc92971580135d52a38acddaa5a3543fd6e2ff31fd20cb210c04cbb9a9604cfcf823112622f38e789d3d3bb8ec476','admin','keymon-admin.jpg'),(4399122,'Moderador','Moderador do Keymon','Mod','scrypt:32768:8:1$CnsUHlL6Zo6H6Qo9$8c53f6aa2056a5bc22f73d292653dc601fb8214a655fe9e9be03b9c75f0421fa2a2db51f9b69fe72d40d59d4c0819a6912b6be0ae85621b0c2f4fa18dac98819','mod',NULL),(7423898,'Cliente','Cliente do Keymon','cliente@gmail.com','scrypt:32768:8:1$x7ve248sk9pjHEqw$3869d0c759eb1d52bdd247e4790fffef13747d16651638fcdc5de9df753a9d9427261e27a3649f63bbfcce4b5b7156f0e89a4d00be3e4035e98ad5ed41b86893','cliente',NULL),(4359342,'Keymon','Keymon Local Cnta','keymon@localhost','scrypt:32768:8:1$ZozSsuzdlawQpAe1$6f1cdcacf49066a89d9626438a35dc7e780bd467a49275dd2302e9fddfb2969d9ea59c10260bbd3cddb83e31f586bdd583c567587803f04ea55afe0a6be4979c','cliente','logocolorida.png');
/*!40000 ALTER TABLE `usuarios` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = '' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `gerar_uid` BEFORE INSERT ON `usuarios` FOR EACH ROW BEGIN
    IF NEW.id_usuario IS NULL THEN
        SET NEW.id_usuario = FLOOR(RAND() * 9000000) + 1000000;
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Dumping events for database 'keymon'
--

--
-- Dumping routines for database 'keymon'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-11-10 19:18:26
