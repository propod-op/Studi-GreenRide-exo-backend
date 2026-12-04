--
-- PostgreSQL database dump
--

\restrict 0tcFvgzyhpG7IZsmokqEaDTs0qBVp1h15ic2H1RPtrJ2mngTCYrpAyjAShesNC9

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Ubuntu 17.12-1.pgdg24.04+1)

-- Started on 2026-12-04 16:41:17 CET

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

--
-- TOC entry 7 (class 2615 OID 41141)
-- Name: greenride; Type: SCHEMA; Schema: -; Owner: olivier
--

CREATE SCHEMA greenride;


ALTER SCHEMA greenride OWNER TO olivier;

--
-- TOC entry 873 (class 1247 OID 41162)
-- Name: statut_reservation; Type: TYPE; Schema: greenride; Owner: olivier
--

CREATE TYPE greenride.statut_reservation AS ENUM (
    'CONFIRMEE',
    'ANNULEE',
    'EN_ATTENTE'
);


ALTER TYPE greenride.statut_reservation OWNER TO olivier;

--
-- TOC entry 870 (class 1247 OID 41152)
-- Name: statut_trajet; Type: TYPE; Schema: greenride; Owner: olivier
--

CREATE TYPE greenride.statut_trajet AS ENUM (
    'OUVERT',
    'COMPLET',
    'ANNULE',
    'TERMINE'
);


ALTER TYPE greenride.statut_trajet OWNER TO olivier;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 228 (class 1259 OID 41142)
-- Name: _prisma_migrations; Type: TABLE; Schema: greenride; Owner: olivier
--

CREATE TABLE greenride._prisma_migrations (
    id character varying(36) NOT NULL,
    checksum character varying(64) NOT NULL,
    finished_at timestamp with time zone,
    migration_name character varying(255) NOT NULL,
    logs text,
    rolled_back_at timestamp with time zone,
    started_at timestamp with time zone DEFAULT now() NOT NULL,
    applied_steps_count integer DEFAULT 0 NOT NULL
);


ALTER TABLE greenride._prisma_migrations OWNER TO olivier;

--
-- TOC entry 230 (class 1259 OID 41170)
-- Name: conducteur; Type: TABLE; Schema: greenride; Owner: olivier
--

CREATE TABLE greenride.conducteur (
    id integer NOT NULL,
    nom character varying(100) NOT NULL,
    prenom character varying(100) NOT NULL,
    email character varying(100) NOT NULL,
    telephone text,
    date_inscription timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    note_moyenne integer NOT NULL
);


ALTER TABLE greenride.conducteur OWNER TO olivier;

--
-- TOC entry 229 (class 1259 OID 41169)
-- Name: conducteur_id_seq; Type: SEQUENCE; Schema: greenride; Owner: olivier
--

CREATE SEQUENCE greenride.conducteur_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE greenride.conducteur_id_seq OWNER TO olivier;

--
-- TOC entry 3517 (class 0 OID 0)
-- Dependencies: 229
-- Name: conducteur_id_seq; Type: SEQUENCE OWNED BY; Schema: greenride; Owner: olivier
--

ALTER SEQUENCE greenride.conducteur_id_seq OWNED BY greenride.conducteur.id;


--
-- TOC entry 236 (class 1259 OID 41204)
-- Name: passager; Type: TABLE; Schema: greenride; Owner: olivier
--

CREATE TABLE greenride.passager (
    id integer NOT NULL,
    nom character varying(100) NOT NULL,
    prenom character varying(100) NOT NULL,
    email character varying(100) NOT NULL,
    telephone text,
    date_inscription timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE greenride.passager OWNER TO olivier;

--
-- TOC entry 235 (class 1259 OID 41203)
-- Name: passager_id_seq; Type: SEQUENCE; Schema: greenride; Owner: olivier
--

CREATE SEQUENCE greenride.passager_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE greenride.passager_id_seq OWNER TO olivier;

--
-- TOC entry 3518 (class 0 OID 0)
-- Dependencies: 235
-- Name: passager_id_seq; Type: SEQUENCE OWNED BY; Schema: greenride; Owner: olivier
--

ALTER SEQUENCE greenride.passager_id_seq OWNED BY greenride.passager.id;


--
-- TOC entry 234 (class 1259 OID 41195)
-- Name: reservation; Type: TABLE; Schema: greenride; Owner: olivier
--

CREATE TABLE greenride.reservation (
    id integer NOT NULL,
    trajet_id integer NOT NULL,
    passager_id integer NOT NULL,
    "dateReservation" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    nombre_places_reservees integer NOT NULL,
    statut greenride.statut_reservation DEFAULT 'EN_ATTENTE'::greenride.statut_reservation NOT NULL
);


ALTER TABLE greenride.reservation OWNER TO olivier;

--
-- TOC entry 233 (class 1259 OID 41194)
-- Name: reservation_id_seq; Type: SEQUENCE; Schema: greenride; Owner: olivier
--

CREATE SEQUENCE greenride.reservation_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE greenride.reservation_id_seq OWNER TO olivier;

--
-- TOC entry 3519 (class 0 OID 0)
-- Dependencies: 233
-- Name: reservation_id_seq; Type: SEQUENCE OWNED BY; Schema: greenride; Owner: olivier
--

ALTER SEQUENCE greenride.reservation_id_seq OWNED BY greenride.reservation.id;


--
-- TOC entry 238 (class 1259 OID 41241)
-- Name: trajet; Type: TABLE; Schema: greenride; Owner: olivier
--

CREATE TABLE greenride.trajet (
    id integer NOT NULL,
    conducteur_id integer NOT NULL,
    vehicule_id integer NOT NULL,
    date_trajet timestamp(3) without time zone NOT NULL,
    heure_depart timestamp(3) without time zone NOT NULL,
    places_disponibles integer NOT NULL,
    prix_par_place numeric(10,2) NOT NULL,
    statut greenride.statut_trajet DEFAULT 'OUVERT'::greenride.statut_trajet NOT NULL,
    ville_arrivee character varying(100) NOT NULL,
    ville_depart character varying(100) NOT NULL
);


ALTER TABLE greenride.trajet OWNER TO olivier;

--
-- TOC entry 237 (class 1259 OID 41240)
-- Name: trajet_id_seq; Type: SEQUENCE; Schema: greenride; Owner: olivier
--

CREATE SEQUENCE greenride.trajet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE greenride.trajet_id_seq OWNER TO olivier;

--
-- TOC entry 3520 (class 0 OID 0)
-- Dependencies: 237
-- Name: trajet_id_seq; Type: SEQUENCE OWNED BY; Schema: greenride; Owner: olivier
--

ALTER SEQUENCE greenride.trajet_id_seq OWNED BY greenride.trajet.id;


--
-- TOC entry 232 (class 1259 OID 41180)
-- Name: vehicule; Type: TABLE; Schema: greenride; Owner: olivier
--

CREATE TABLE greenride.vehicule (
    id integer NOT NULL,
    conducteur_id integer NOT NULL,
    marque character varying(100) NOT NULL,
    modele character varying(100) NOT NULL,
    immatriculation character varying(9) NOT NULL,
    nombre_places integer NOT NULL,
    critair integer NOT NULL
);


ALTER TABLE greenride.vehicule OWNER TO olivier;

--
-- TOC entry 231 (class 1259 OID 41179)
-- Name: vehicule_id_seq; Type: SEQUENCE; Schema: greenride; Owner: olivier
--

CREATE SEQUENCE greenride.vehicule_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE greenride.vehicule_id_seq OWNER TO olivier;

--
-- TOC entry 3521 (class 0 OID 0)
-- Dependencies: 231
-- Name: vehicule_id_seq; Type: SEQUENCE OWNED BY; Schema: greenride; Owner: olivier
--

ALTER SEQUENCE greenride.vehicule_id_seq OWNED BY greenride.vehicule.id;


--
-- TOC entry 3327 (class 2604 OID 41502)
-- Name: conducteur id; Type: DEFAULT; Schema: greenride; Owner: olivier
--

ALTER TABLE ONLY greenride.conducteur ALTER COLUMN id SET DEFAULT nextval('greenride.conducteur_id_seq'::regclass);


--
-- TOC entry 3333 (class 2604 OID 41503)
-- Name: passager id; Type: DEFAULT; Schema: greenride; Owner: olivier
--

ALTER TABLE ONLY greenride.passager ALTER COLUMN id SET DEFAULT nextval('greenride.passager_id_seq'::regclass);


--
-- TOC entry 3330 (class 2604 OID 41504)
-- Name: reservation id; Type: DEFAULT; Schema: greenride; Owner: olivier
--

ALTER TABLE ONLY greenride.reservation ALTER COLUMN id SET DEFAULT nextval('greenride.reservation_id_seq'::regclass);


--
-- TOC entry 3335 (class 2604 OID 41244)
-- Name: trajet id; Type: DEFAULT; Schema: greenride; Owner: olivier
--

ALTER TABLE ONLY greenride.trajet ALTER COLUMN id SET DEFAULT nextval('greenride.trajet_id_seq'::regclass);


--
-- TOC entry 3329 (class 2604 OID 41505)
-- Name: vehicule id; Type: DEFAULT; Schema: greenride; Owner: olivier
--

ALTER TABLE ONLY greenride.vehicule ALTER COLUMN id SET DEFAULT nextval('greenride.vehicule_id_seq'::regclass);


--
-- TOC entry 3501 (class 0 OID 41142)
-- Dependencies: 228
-- Data for Name: _prisma_migrations; Type: TABLE DATA; Schema: greenride; Owner: olivier
--

COPY greenride._prisma_migrations (id, checksum, finished_at, migration_name, logs, rolled_back_at, started_at, applied_steps_count) FROM stdin;
3a142387-0a4a-4b00-90f4-e336d564c8b1	2b2addd0d23081078ef69a4c71b178fec11478d95bfa60f63e05e0786c5083b5	2026-12-04 15:33:21.117135+00	20261204141801_init	\N	\N	2026-12-04 15:33:21.091238+00	1
e34d7583-83c0-4353-acdd-03636c46967d	c6165a267219262498ad98f079f9be8b142c6e62715f74a3dd5d6a71a82c4bf8	2026-12-04 15:33:21.122942+00	20261204143519_note_removed_from_trajet	\N	\N	2026-12-04 15:33:21.118448+00	1
b1dcfeb1-62e0-4296-a61b-42cf1e9211fa	4008e56ae32330f1c029ca0c8a9c84402b9eff91cc6d224a79e2b953fe7549fa	2026-12-04 15:33:21.129288+00	20261204143854_immatriculation7_to_9_chars	\N	\N	2026-12-04 15:33:21.124295+00	1
a1f148ae-39c2-4cf6-b8af-fb51971b7eb8	ca0c521eb64e54342788c27271340c157e855a11c35e73fa003155882c21d47f	2026-12-04 15:33:21.146632+00	20261204145627_trajet_remap	\N	\N	2026-12-04 15:33:21.130931+00	1
4e79ef70-807b-4fba-9fce-68851bc87e60	519f2755b73809d46930e36e4b5b59de8fc6904bbcd2a3da6aa680b6e663e803	2026-12-04 15:33:25.469382+00	20261204153325_remap_trajet	\N	\N	2026-12-04 15:33:25.457133+00	1
edf6e9a5-214b-4501-a354-88fca5a70d0e	2b2addd0d23081078ef69a4c71b178fec11478d95bfa60f63e05e0786c5083b5	2026-12-04 15:21:17.624067+00	20261204141801_init	\N	\N	2026-12-04 15:21:17.595901+00	1
bb460549-9618-4e46-9f25-f49270f09ba8	c6165a267219262498ad98f079f9be8b142c6e62715f74a3dd5d6a71a82c4bf8	2026-12-04 15:21:17.630957+00	20261204143519_note_removed_from_trajet	\N	\N	2026-12-04 15:21:17.625843+00	1
c6883066-a713-4aef-b3af-503faf8cf89e	4008e56ae32330f1c029ca0c8a9c84402b9eff91cc6d224a79e2b953fe7549fa	2026-12-04 15:21:17.636839+00	20261204143854_immatriculation7_to_9_chars	\N	\N	2026-12-04 15:21:17.632574+00	1
8ffce4f2-5716-44e3-912b-ea999c7cb4d1	ca0c521eb64e54342788c27271340c157e855a11c35e73fa003155882c21d47f	2026-12-04 15:21:17.655723+00	20261204145627_trajet_remap	\N	\N	2026-12-04 15:21:17.638556+00	1
\.


--
-- TOC entry 3503 (class 0 OID 41170)
-- Dependencies: 230
-- Data for Name: conducteur; Type: TABLE DATA; Schema: greenride; Owner: olivier
--

COPY greenride.conducteur (id, nom, prenom, email, telephone, date_inscription, note_moyenne) FROM stdin;
1	michel	michou	michou@europe.fr		2026-12-04 15:28:26.202	9
2	didier	doudou	doudou@europe.fr		2026-12-04 15:28:26.206	8
3	patricia	patou	patou@europe.fr		2026-12-04 15:28:59.493	8
4	genevieve	genou	genou@europe.fr		2026-12-04 15:29:51.854	7
5	stephane	steph	steph@europe.fr		2026-12-04 15:29:51.864	7
\.


--
-- TOC entry 3509 (class 0 OID 41204)
-- Dependencies: 236
-- Data for Name: passager; Type: TABLE DATA; Schema: greenride; Owner: olivier
--

COPY greenride.passager (id, nom, prenom, email, telephone, date_inscription) FROM stdin;
1	Gonzalez	Eric	erc.gonz@gmail.com		2026-12-04 15:44:51.227
2	Martinez	Matilda	m.martin@gmail.com		2026-12-04 15:45:33.158
3	Bonhomme	Henri	h.bonhomme@yahoo.fr		2026-12-04 15:46:04.416
4	MacDonald	Amy	amy.macdo@live.fr		2026-12-04 15:46:35.117
\.


--
-- TOC entry 3507 (class 0 OID 41195)
-- Dependencies: 234
-- Data for Name: reservation; Type: TABLE DATA; Schema: greenride; Owner: olivier
--

COPY greenride.reservation (id, trajet_id, passager_id, "dateReservation", nombre_places_reservees, statut) FROM stdin;
\.


--
-- TOC entry 3511 (class 0 OID 41241)
-- Dependencies: 238
-- Data for Name: trajet; Type: TABLE DATA; Schema: greenride; Owner: olivier
--

COPY greenride.trajet (id, conducteur_id, vehicule_id, date_trajet, heure_depart, places_disponibles, prix_par_place, statut, ville_arrivee, ville_depart) FROM stdin;
\.


--
-- TOC entry 3505 (class 0 OID 41180)
-- Dependencies: 232
-- Data for Name: vehicule; Type: TABLE DATA; Schema: greenride; Owner: olivier
--

COPY greenride.vehicule (id, conducteur_id, marque, modele, immatriculation, nombre_places, critair) FROM stdin;
1	1	mercedes	classe A	QP-789-RG	4	1
2	2	peugeot	8007	ER-234-DD	7	4
3	2	skoda	fabia	QP-456-MT	4	4
\.


--
-- TOC entry 3522 (class 0 OID 0)
-- Dependencies: 229
-- Name: conducteur_id_seq; Type: SEQUENCE SET; Schema: greenride; Owner: olivier
--

SELECT pg_catalog.setval('greenride.conducteur_id_seq', 1, false);


--
-- TOC entry 3523 (class 0 OID 0)
-- Dependencies: 235
-- Name: passager_id_seq; Type: SEQUENCE SET; Schema: greenride; Owner: olivier
--

SELECT pg_catalog.setval('greenride.passager_id_seq', 1, false);


--
-- TOC entry 3524 (class 0 OID 0)
-- Dependencies: 233
-- Name: reservation_id_seq; Type: SEQUENCE SET; Schema: greenride; Owner: olivier
--

SELECT pg_catalog.setval('greenride.reservation_id_seq', 1, false);


--
-- TOC entry 3525 (class 0 OID 0)
-- Dependencies: 237
-- Name: trajet_id_seq; Type: SEQUENCE SET; Schema: greenride; Owner: olivier
--

SELECT pg_catalog.setval('greenride.trajet_id_seq', 1, false);


--
-- TOC entry 3526 (class 0 OID 0)
-- Dependencies: 231
-- Name: vehicule_id_seq; Type: SEQUENCE SET; Schema: greenride; Owner: olivier
--

SELECT pg_catalog.setval('greenride.vehicule_id_seq', 1, false);


--
-- TOC entry 3338 (class 2606 OID 41150)
-- Name: _prisma_migrations _prisma_migrations_pkey; Type: CONSTRAINT; Schema: greenride; Owner: olivier
--

ALTER TABLE ONLY greenride._prisma_migrations
    ADD CONSTRAINT _prisma_migrations_pkey PRIMARY KEY (id);


--
-- TOC entry 3341 (class 2606 OID 41178)
-- Name: conducteur conducteur_pkey; Type: CONSTRAINT; Schema: greenride; Owner: olivier
--

ALTER TABLE ONLY greenride.conducteur
    ADD CONSTRAINT conducteur_pkey PRIMARY KEY (id);


--
-- TOC entry 3348 (class 2606 OID 41212)
-- Name: passager passager_pkey; Type: CONSTRAINT; Schema: greenride; Owner: olivier
--

ALTER TABLE ONLY greenride.passager
    ADD CONSTRAINT passager_pkey PRIMARY KEY (id);


--
-- TOC entry 3345 (class 2606 OID 41202)
-- Name: reservation reservation_pkey; Type: CONSTRAINT; Schema: greenride; Owner: olivier
--

ALTER TABLE ONLY greenride.reservation
    ADD CONSTRAINT reservation_pkey PRIMARY KEY (id);


--
-- TOC entry 3350 (class 2606 OID 41247)
-- Name: trajet trajet_pkey; Type: CONSTRAINT; Schema: greenride; Owner: olivier
--

ALTER TABLE ONLY greenride.trajet
    ADD CONSTRAINT trajet_pkey PRIMARY KEY (id);


--
-- TOC entry 3343 (class 2606 OID 41185)
-- Name: vehicule vehicule_pkey; Type: CONSTRAINT; Schema: greenride; Owner: olivier
--

ALTER TABLE ONLY greenride.vehicule
    ADD CONSTRAINT vehicule_pkey PRIMARY KEY (id);


--
-- TOC entry 3339 (class 1259 OID 41213)
-- Name: conducteur_email_key; Type: INDEX; Schema: greenride; Owner: olivier
--

CREATE UNIQUE INDEX conducteur_email_key ON greenride.conducteur USING btree (email);


--
-- TOC entry 3346 (class 1259 OID 41214)
-- Name: passager_email_key; Type: INDEX; Schema: greenride; Owner: olivier
--

CREATE UNIQUE INDEX passager_email_key ON greenride.passager USING btree (email);


--
-- TOC entry 3352 (class 2606 OID 41235)
-- Name: reservation reservation_passager_id_fkey; Type: FK CONSTRAINT; Schema: greenride; Owner: olivier
--

ALTER TABLE ONLY greenride.reservation
    ADD CONSTRAINT reservation_passager_id_fkey FOREIGN KEY (passager_id) REFERENCES greenride.passager(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- TOC entry 3353 (class 2606 OID 41258)
-- Name: reservation reservation_trajet_id_fkey; Type: FK CONSTRAINT; Schema: greenride; Owner: olivier
--

ALTER TABLE ONLY greenride.reservation
    ADD CONSTRAINT reservation_trajet_id_fkey FOREIGN KEY (trajet_id) REFERENCES greenride.trajet(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- TOC entry 3354 (class 2606 OID 41253)
-- Name: trajet trajet_conducteur_id_fkey; Type: FK CONSTRAINT; Schema: greenride; Owner: olivier
--

ALTER TABLE ONLY greenride.trajet
    ADD CONSTRAINT trajet_conducteur_id_fkey FOREIGN KEY (conducteur_id) REFERENCES greenride.conducteur(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- TOC entry 3355 (class 2606 OID 41248)
-- Name: trajet trajet_vehicule_id_fkey; Type: FK CONSTRAINT; Schema: greenride; Owner: olivier
--

ALTER TABLE ONLY greenride.trajet
    ADD CONSTRAINT trajet_vehicule_id_fkey FOREIGN KEY (vehicule_id) REFERENCES greenride.vehicule(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- TOC entry 3351 (class 2606 OID 41215)
-- Name: vehicule vehicule_conducteur_id_fkey; Type: FK CONSTRAINT; Schema: greenride; Owner: olivier
--

ALTER TABLE ONLY greenride.vehicule
    ADD CONSTRAINT vehicule_conducteur_id_fkey FOREIGN KEY (conducteur_id) REFERENCES greenride.conducteur(id) ON UPDATE CASCADE ON DELETE RESTRICT;


-- Completed on 2026-12-04 16:41:17 CET

--
-- PostgreSQL database dump complete
--

\unrestrict 0tcFvgzyhpG7IZsmokqEaDTs0qBVp1h15ic2H1RPtrJ2mngTCYrpAyjAShesNC9

