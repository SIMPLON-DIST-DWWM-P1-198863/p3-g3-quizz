--
-- PostgreSQL database dump
--

\restrict x6w7E71kgKCiHfZNV7iMpmowKfTdX875QA2svtM0yu4MspBhfaTYgVwCVv5EhKq

-- Dumped from database version 19.0
-- Dumped by pg_dump version 19.0

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

ALTER TABLE IF EXISTS ONLY public.questions DROP CONSTRAINT IF EXISTS questions_quiz_id_fkey;
ALTER TABLE IF EXISTS ONLY public.score DROP CONSTRAINT IF EXISTS score_pkey;
ALTER TABLE IF EXISTS ONLY public.quiz DROP CONSTRAINT IF EXISTS quiz_title_key;
ALTER TABLE IF EXISTS ONLY public.quiz DROP CONSTRAINT IF EXISTS quiz_pkey;
ALTER TABLE IF EXISTS ONLY public.questions DROP CONSTRAINT IF EXISTS questions_pkey;
ALTER TABLE IF EXISTS ONLY public.level DROP CONSTRAINT IF EXISTS level_pkey;
ALTER TABLE IF EXISTS ONLY public.article DROP CONSTRAINT IF EXISTS article_pkey;
DROP TABLE IF EXISTS public.score;
DROP TABLE IF EXISTS public.quiz;
DROP TABLE IF EXISTS public.questions;
DROP TABLE IF EXISTS public.level;
DROP TABLE IF EXISTS public.article;
SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: article; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.article (
    id integer NOT NULL,
    title character varying(255) NOT NULL,
    update_date timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    content text NOT NULL
);


--
-- Name: article_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.article ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.article_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: level; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.level (
    id integer NOT NULL,
    name character varying(50) NOT NULL,
    min_score integer DEFAULT 0 NOT NULL
);


--
-- Name: level_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.level ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.level_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: questions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.questions (
    id integer NOT NULL,
    quiz_id integer NOT NULL,
    question text NOT NULL,
    option_1 text NOT NULL,
    option_2 text NOT NULL,
    option_3 text NOT NULL,
    option_4 text NOT NULL,
    correct_option integer NOT NULL,
    CONSTRAINT questions_correct_option_check CHECK (((correct_option >= 1) AND (correct_option <= 4)))
);


--
-- Name: questions_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.questions ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.questions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: quiz; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.quiz (
    id integer NOT NULL,
    title text NOT NULL,
    img_url text
);


--
-- Name: quiz_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.quiz ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.quiz_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: score; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.score (
    id integer NOT NULL,
    player_name character varying(50),
    score integer DEFAULT 0 NOT NULL
);


--
-- Name: score_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.score ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.score_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Data for Name: article; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.article (id, title, update_date, content) FROM stdin;
5	Projet Interactive Quiz - Loïc - Semaine 01	2026-12-22 10:11:12.046235	Cette semaine, avec mon groupe, nous avons initialisé un projet full-stack sur le thème d'un quiz intéractif, nous avons créé un Product Backlog ainsi qu'un Trello. Suite à cela, j'ai choisi les US que je voulais réaliser, et cette semaine j'ai donc créé la base de données et mise en place un formulaire de création de quiz et un autre formulaire de création de question.
6	Projet Interactive Quiz - Théo - Semaine 01 et 02	2026-12-22 11:14:40.328424	Ces 2 dernières semaines, nous avons pu commencer à réaliser le début de notre projet avec mon groupe, portant sur un site proposant des quiz en ligne, InteractiveQuiz, nous avons notamment pu commencer à réaliser plusieurs choses :\n\n-Nos wireframes (ainsi que la maquette avec les couleurs un peu plus tard)\n-Notre charte graphique \n-Notre PBacklog (qui sera probablement encore modifié avec les US à rajouter au fur et à mesure)\n\nNous avons également pu commencer à nous répartir les US et je me suis occupé de mon côté de faire des petites cartes cliquables pour présenter les quiz (même si pour le moment elles ne sont pas utilisables) \n\nJ'ai également pu travailler sur la réalisation d'un backoffice, et le début du blog pour pouvoir rédiger des articles réguliers (comme celui-là par exemple!)\n\nJe pense que nous allons pouvoir commencer à travailler la partie complexe du projet à notre retour de vacances, je parle de l'implémentation des quiz en eux-mêmes   
\.


--
-- Data for Name: level; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.level (id, name, min_score) FROM stdin;
1	Débutant	0
2	Novice	100
3	Intermédiaire	250
4	Confirmé	500
5	Expert	1000
6	Maître	2000
7	Légende	5000
\.


--
-- Data for Name: questions; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.questions (id, quiz_id, question, option_1, option_2, option_3, option_4, correct_option) FROM stdin;
1	1	Quel est le plus grand animal terrestre ?	Girafe	Éléphant d'Afrique	Rhinocéros blanc	Hippopotame	2
2	1	Combien de cœurs possède une pieuvre ?	1	2	3	4	3
3	1	Quel est l'animal terrestre le plus rapide ?	Lion	Antilope	Guépard	Cheval	3
4	1	Comment appelle-t-on le petit du kangourou ?	Joey	Faon	Chiot	Poussin	1
5	1	Quel est le seul mammifère capable de voler ?	Écureuil volant	Chauve-souris	Lémurien	Pangolin	2
6	1	Quel est le plus grand animal du monde ?	Requin-baleine	Éléphant d'Afrique	Cachalot	Baleine bleue	4
7	1	Combien de pattes a une araignée ?	6	8	10	12	2
8	1	Dans quel pays vit le koala à l'état sauvage ?	Nouvelle-Zélande	Afrique du Sud	Australie	Brésil	3
9	1	Quel oiseau ne peut pas voler ?	Hirondelle	Autruche	Aigle	Perroquet	2
10	1	Comment appelle-t-on un groupe de loups ?	Troupeau	Banc	Essaim	Meute	4
11	2	Combien de joueurs une équipe de football a-t-elle sur le terrain, gardien compris ?	9	10	11	12	3
12	2	Dans quelle ville se sont déroulés les Jeux olympiques d'été de 2024 ?	Londres	Paris	Tokyo	Los Angeles	2
13	2	Quel pays a gagné la Coupe du monde de football en 2018 ?	Croatie	Allemagne	Brésil	France	4
14	2	Combien de points vaut un essai au rugby à XV ?	3	5	7	10	2
15	2	Quel sport se joue à Roland-Garros ?	Tennis	Golf	Badminton	Football	1
16	2	Quelle est la distance officielle d'un marathon ?	40 km	42,195 km	45 km	50 km	2
17	2	Avec quel objet joue-t-on au badminton ?	Un ballon	Une balle	Un volant	Un palet	3
18	2	Quelle médaille récompense la première place aux Jeux olympiques ?	Bronze	Argent	Or	Platine	3
19	2	Combien de joueurs d'une équipe de basket sont sur le terrain en même temps ?	5	6	7	11	1
20	2	Quel pays est à l'origine du judo ?	Chine	Corée du Sud	Thaïlande	Japon	4
21	3	De quel pays vient la pizza ?	Italie	France	Grèce	Espagne	1
22	3	Quel est l'ingrédient principal du guacamole ?	Concombre	Avocat	Courgette	Poivron	2
23	3	Quel est l'ingrédient principal du houmous ?	Lentilles	Haricots rouges	Pois chiches	Petits pois	3
24	3	Dans quel pays est née la paella ?	Mexique	Portugal	Italie	Espagne	4
25	3	Quel fromage met-on traditionnellement sur une pizza margherita ?	Mozzarella	Roquefort	Camembert	Emmental	1
26	3	Quel aliment est la base des sushis ?	Pâtes	Pain	Riz	Semoule	3
27	3	Quel verbe désigne une cuisson lente à feu doux dans un liquide ?	Griller	Mijoter	Frire	Flamber	2
28	3	Quel pays est le premier producteur mondial de sirop d'érable ?	Canada	États-Unis	Norvège	Japon	1
29	3	Quelle partie de l'œuf utilise-t-on pour faire des meringues ?	Le jaune	La coquille	Le blanc	La membrane	3
30	3	Quelle épice est l'une des plus chères au monde ?	Poivre noir	Cannelle	Paprika	Safran	4
31	4	Quelle est la capitale du Japon ?	Kyoto	Osaka	Tokyo	Séoul	3
32	4	Dans quel pays se trouve le Machu Picchu ?	Mexique	Pérou	Chili	Colombie	2
33	4	Quel est le plus long fleuve d'Europe ?	Danube	Rhin	Seine	Volga	4
34	4	Sur quel continent se trouve le désert du Sahara ?	Asie	Amérique du Sud	Afrique	Océanie	3
35	4	Dans quelle ville se trouve le Colisée ?	Athènes	Rome	Madrid	Istanbul	2
36	4	Quel pays a la forme d'une botte ?	Italie	Grèce	Portugal	Norvège	1
37	4	Quelle est la capitale de l'Australie ?	Sydney	Melbourne	Perth	Canberra	4
38	4	Dans quel pays se trouvent les pyramides de Gizeh ?	Mexique	Égypte	Soudan	Irak	2
39	4	Quelle mer se trouve entre l'Europe et le nord de l'Afrique ?	Mer Rouge	Mer Baltique	Mer Méditerranée	Mer Noire	3
40	4	Quel est le plus haut sommet du monde ?	Mont Blanc	Kilimandjaro	K2	Everest	4
41	5	Quel est le prénom du héros de One Piece ?	Naruto	Luffy	Goku	Ichigo	2
42	5	Comment s'appelle le village où vit Naruto ?	Konoha	Suna	Kiri	Iwa	1
43	5	Comment s'appelle le peuple de Son Goku dans Dragon Ball ?	Namekiens	Saiyans	Terriens	Majins	2
44	5	Comment s'appelle le dieu de la mort qui accompagne Light dans Death Note ?	Rem	Ryuk	Kira	L	2
45	5	Quel est le prénom du héros de L'Attaque des Titans ?	Eren	Levi	Armin	Mikasa	1
46	5	Qui est l'auteur de Bleach ?	Masashi Kishimoto	Eiichiro Oda	Tite Kubo	Hajime Isayama	3
47	5	Quel manga suit l'histoire de Tanjiro Kamado ?	Jujutsu Kaisen	Bleach	Fairy Tail	Demon Slayer	4
48	5	Quel est le prénom du héros de My Hero Academia ?	Katsuki	Izuku	Shoto	Tenya	2
49	5	Comment s'appellent les deux frères héros de Fullmetal Alchemist ?	Luffy et Ace	Naruto et Sasuke	Edward et Alphonse Elric	Gon et Killua	3
50	5	Qui est l'auteur de Dragon Ball ?	Akira Toriyama	Tite Kubo	Masashi Kishimoto	Eiichiro Oda	1
51	6	Combien de cordes a une guitare classique ?	4	5	6	8	3
52	6	Quel groupe a chanté "Bohemian Rhapsody" ?	The Beatles	Queen	Pink Floyd	Led Zeppelin	2
53	6	Combien de touches a un piano standard ?	76	88	96	100	2
54	6	Quel instrument se joue avec un archet ?	Guitare	Piano	Violon	Flûte	3
55	6	Quelle chanteuse a sorti la chanson "Rolling in the Deep" ?	Adele	Beyoncé	Rihanna	Lady Gaga	1
56	6	Dans quel pays se trouve Salzbourg, la ville natale de Mozart ?	Allemagne	Autriche	Suisse	Italie	2
57	6	Quel instrument fait partie d'une batterie ?	Harpe	Flûte	Trompette	Cymbale	4
58	6	Quel groupe est composé de John Lennon, Paul McCartney, George Harrison et Ringo Starr ?	The Rolling Stones	Queen	The Beatles	Pink Floyd	3
59	6	Quel artiste est surnommé le "Roi de la pop" ?	Elvis Presley	Michael Jackson	Prince	David Bowie	2
60	6	Comment appelle-t-on la personne qui dirige un orchestre ?	Compositeur	Soliste	Chef d'orchestre	Chanteur	3
\.


--
-- Data for Name: quiz; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.quiz (id, title, img_url) FROM stdin;
1	Animaux	https://i.postimg.cc/Gty2m96P/animaux.png
2	Sport	https://i.postimg.cc/y6Zy1pdW/sport.png
3	Cuisine	https://i.postimg.cc/zfyRd3HV/cuisine.png
4	Voyages	https://i.postimg.cc/4ysyT3nJ/voyages.png
5	Manga	https://i.postimg.cc/63wt8mKW/manga.png
6	Musique	https://i.postimg.cc/13qQJQ5H/musique.png
\.


--
-- Data for Name: score; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.score (id, player_name, score) FROM stdin;
2	\N	150
3	\N	350
4	\N	750
5	\N	1200
6	\N	2500
\.


--
-- Name: article_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.article_id_seq', 6, true);


--
-- Name: level_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.level_id_seq', 7, true);


--
-- Name: questions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.questions_id_seq', 60, true);


--
-- Name: quiz_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.quiz_id_seq', 12, true);


--
-- Name: score_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.score_id_seq', 6, true);


--
-- Name: article article_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.article
    ADD CONSTRAINT article_pkey PRIMARY KEY (id);


--
-- Name: level level_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.level
    ADD CONSTRAINT level_pkey PRIMARY KEY (id);


--
-- Name: questions questions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.questions
    ADD CONSTRAINT questions_pkey PRIMARY KEY (id);


--
-- Name: quiz quiz_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.quiz
    ADD CONSTRAINT quiz_pkey PRIMARY KEY (id);


--
-- Name: quiz quiz_title_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.quiz
    ADD CONSTRAINT quiz_title_key UNIQUE (title);


--
-- Name: score score_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.score
    ADD CONSTRAINT score_pkey PRIMARY KEY (id);


--
-- Name: questions questions_quiz_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.questions
    ADD CONSTRAINT questions_quiz_id_fkey FOREIGN KEY (quiz_id) REFERENCES public.quiz(id);


--
-- PostgreSQL database dump complete
--

\unrestrict x6w7E71kgKCiHfZNV7iMpmowKfTdX875QA2svtM0yu4MspBhfaTYgVwCVv5EhKq

