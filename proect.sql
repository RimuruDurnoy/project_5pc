--
-- PostgreSQL database cluster dump
--

-- Started on 2026-11-28 11:02:16

\restrict Ni5J5PtD4KiQkBnvfuDnLRHBQ8dgSoBHPduxc7vODVQne36xkgH2z9TMPfx1fSp

SET default_transaction_read_only = off;

SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;

--
-- Roles
--

CREATE ROLE postgres;
ALTER ROLE postgres WITH SUPERUSER INHERIT CREATEROLE CREATEDB LOGIN REPLICATION BYPASSRLS PASSWORD 'SCRAM-SHA-256$4096:1Z+3nTGMcbKwghxnR0FfLA==$9vJd8vyLh082QcSA7SIKTekBshvYGdiuo8J/Yq5E0RU=:/3jq1Po3TfjyL0RbdAAdXmVOZLcHvN2Yf42ybg/eAYo=';

--
-- User Configurations
--








\unrestrict Ni5J5PtD4KiQkBnvfuDnLRHBQ8dgSoBHPduxc7vODVQne36xkgH2z9TMPfx1fSp

--
-- Databases
--

--
-- Database "template1" dump
--

\connect template1

--
-- PostgreSQL database dump
--

\restrict H93oscTMyZWqUvrsWvhxuqAOyyZX0eT6d9G9rCVNUUsy8XSk9YAkVf51DH9mu10

-- Dumped from database version 18.7
-- Dumped by pg_dump version 18.7

-- Started on 2026-11-28 11:02:16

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

-- Completed on 2026-11-28 11:02:17

--
-- PostgreSQL database dump complete
--

\unrestrict H93oscTMyZWqUvrsWvhxuqAOyyZX0eT6d9G9rCVNUUsy8XSk9YAkVf51DH9mu10

--
-- Database "Flowers_marcet" dump
--

--
-- PostgreSQL database dump
--

\restrict bSn0KRPPYUxkbuwTIBkFTvu6qNgfaYBe7mNn8dPh2nHckOLKGgvqMSlbbWoCiFo

-- Dumped from database version 18.7
-- Dumped by pg_dump version 18.7

-- Started on 2026-11-28 11:02:17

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
-- TOC entry 4973 (class 1262 OID 16404)
-- Name: Flowers_marcet; Type: DATABASE; Schema: -; Owner: postgres
--

CREATE DATABASE "Flowers_marcet" WITH TEMPLATE = template0 ENCODING = 'UTF8' LOCALE_PROVIDER = libc LOCALE = 'Russian_Russia.1251';


ALTER DATABASE "Flowers_marcet" OWNER TO postgres;

\unrestrict bSn0KRPPYUxkbuwTIBkFTvu6qNgfaYBe7mNn8dPh2nHckOLKGgvqMSlbbWoCiFo
\connect "Flowers_marcet"
\restrict bSn0KRPPYUxkbuwTIBkFTvu6qNgfaYBe7mNn8dPh2nHckOLKGgvqMSlbbWoCiFo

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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 219 (class 1259 OID 16405)
-- Name: Заказы; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Заказы" (
    id integer NOT NULL,
    "Клиент" character varying,
    "Покупка" character varying(100),
    "Цена" numeric,
    "Время и дата" time with time zone
);


ALTER TABLE public."Заказы" OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 16424)
-- Name: Категории; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Категории" (
    id integer NOT NULL,
    "Название" character varying,
    "Цена" numeric,
    "Доплата" numeric
);


ALTER TABLE public."Категории" OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 16433)
-- Name: Клиенты; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Клиенты" (
    id integer NOT NULL,
    "Фио" character varying(250),
    "Номер телефона" integer NOT NULL,
    "Адрес" character varying,
    "Номер заказа" integer
);


ALTER TABLE public."Клиенты" OWNER TO postgres;

--
-- TOC entry 222 (class 1259 OID 16432)
-- Name: Клиенты_Номер телефона_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public."Клиенты_Номер телефона_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."Клиенты_Номер телефона_seq" OWNER TO postgres;

--
-- TOC entry 4974 (class 0 OID 0)
-- Dependencies: 222
-- Name: Клиенты_Номер телефона_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public."Клиенты_Номер телефона_seq" OWNED BY public."Клиенты"."Номер телефона";


--
-- TOC entry 227 (class 1259 OID 16488)
-- Name: Промежуточная; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Промежуточная" (
    id integer NOT NULL,
    "Заказ_клиент" integer,
    "Заказ_покупка" integer
);


ALTER TABLE public."Промежуточная" OWNER TO postgres;

--
-- TOC entry 224 (class 1259 OID 16443)
-- Name: Рекомендации; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Рекомендации" (
    id integer NOT NULL,
    "Рейтинг" character varying,
    "Спрос" character varying
);


ALTER TABLE public."Рекомендации" OWNER TO postgres;

--
-- TOC entry 220 (class 1259 OID 16413)
-- Name: Склад; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Склад" (
    "Кол-во штук" character(100),
    "Цена" numeric,
    "Дата поступления" date,
    id integer NOT NULL,
    "Товар" integer
);


ALTER TABLE public."Склад" OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 16451)
-- Name: Товар; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Товар" (
    id integer NOT NULL,
    "Название" character varying,
    "Цвет" character varying,
    "Размер" character varying,
    "Описание" character varying,
    "Дополнение" character varying
);


ALTER TABLE public."Товар" OWNER TO postgres;

--
-- TOC entry 226 (class 1259 OID 16459)
-- Name: Цены; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Цены" (
    id integer NOT NULL,
    "Название товара" character varying NOT NULL,
    "Цена за шт." numeric NOT NULL,
    "Дополнение" character varying,
    "Итог. цена" numeric
);


ALTER TABLE public."Цены" OWNER TO postgres;

--
-- TOC entry 4783 (class 2604 OID 16436)
-- Name: Клиенты Номер телефона; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Клиенты" ALTER COLUMN "Номер телефона" SET DEFAULT nextval('public."Клиенты_Номер телефона_seq"'::regclass);


--
-- TOC entry 4959 (class 0 OID 16405)
-- Dependencies: 219
-- Data for Name: Заказы; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Заказы" (id, "Клиент", "Покупка", "Цена", "Время и дата") FROM stdin;
\.


--
-- TOC entry 4961 (class 0 OID 16424)
-- Dependencies: 221
-- Data for Name: Категории; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Категории" (id, "Название", "Цена", "Доплата") FROM stdin;
\.


--
-- TOC entry 4963 (class 0 OID 16433)
-- Dependencies: 223
-- Data for Name: Клиенты; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Клиенты" (id, "Фио", "Номер телефона", "Адрес", "Номер заказа") FROM stdin;
\.


--
-- TOC entry 4967 (class 0 OID 16488)
-- Dependencies: 227
-- Data for Name: Промежуточная; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Промежуточная" (id, "Заказ_клиент", "Заказ_покупка") FROM stdin;
\.


--
-- TOC entry 4964 (class 0 OID 16443)
-- Dependencies: 224
-- Data for Name: Рекомендации; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Рекомендации" (id, "Рейтинг", "Спрос") FROM stdin;
\.


--
-- TOC entry 4960 (class 0 OID 16413)
-- Dependencies: 220
-- Data for Name: Склад; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Склад" ("Кол-во штук", "Цена", "Дата поступления", id, "Товар") FROM stdin;
\.


--
-- TOC entry 4965 (class 0 OID 16451)
-- Dependencies: 225
-- Data for Name: Товар; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Товар" (id, "Название", "Цвет", "Размер", "Описание", "Дополнение") FROM stdin;
\.


--
-- TOC entry 4966 (class 0 OID 16459)
-- Dependencies: 226
-- Data for Name: Цены; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Цены" (id, "Название товара", "Цена за шт.", "Дополнение", "Итог. цена") FROM stdin;
\.


--
-- TOC entry 4975 (class 0 OID 0)
-- Dependencies: 222
-- Name: Клиенты_Номер телефона_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public."Клиенты_Номер телефона_seq"', 1, false);


--
-- TOC entry 4785 (class 2606 OID 16412)
-- Name: Заказы Заказы_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Заказы"
    ADD CONSTRAINT "Заказы_pkey" PRIMARY KEY (id);


--
-- TOC entry 4787 (class 2606 OID 16505)
-- Name: Заказы Заказы_Клиент_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Заказы"
    ADD CONSTRAINT "Заказы_Клиент_key" UNIQUE ("Клиент");


--
-- TOC entry 4789 (class 2606 OID 16507)
-- Name: Заказы Заказы_Покупка_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Заказы"
    ADD CONSTRAINT "Заказы_Покупка_key" UNIQUE ("Покупка");


--
-- TOC entry 4803 (class 2606 OID 16470)
-- Name: Цены Итоговая цена; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Цены"
    ADD CONSTRAINT "Итоговая цена" UNIQUE ("Итог. цена");


--
-- TOC entry 4793 (class 2606 OID 16431)
-- Name: Категории Категории_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Категории"
    ADD CONSTRAINT "Категории_pkey" PRIMARY KEY (id);


--
-- TOC entry 4795 (class 2606 OID 16442)
-- Name: Клиенты Клиенты_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Клиенты"
    ADD CONSTRAINT "Клиенты_pkey" PRIMARY KEY (id);


--
-- TOC entry 4799 (class 2606 OID 16477)
-- Name: Товар Название; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Товар"
    ADD CONSTRAINT "Название" UNIQUE ("Название");


--
-- TOC entry 4807 (class 2606 OID 16493)
-- Name: Промежуточная Промежуточная_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Промежуточная"
    ADD CONSTRAINT "Промежуточная_pkey" PRIMARY KEY (id);


--
-- TOC entry 4797 (class 2606 OID 16450)
-- Name: Рекомендации Рекомендации_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Рекомендации"
    ADD CONSTRAINT "Рекомендации_pkey" PRIMARY KEY (id);


--
-- TOC entry 4791 (class 2606 OID 16520)
-- Name: Склад Склад_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Склад"
    ADD CONSTRAINT "Склад_pkey" PRIMARY KEY (id);


--
-- TOC entry 4801 (class 2606 OID 16458)
-- Name: Товар Товар_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Товар"
    ADD CONSTRAINT "Товар_pkey" PRIMARY KEY (id);


--
-- TOC entry 4805 (class 2606 OID 16468)
-- Name: Цены Цены_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Цены"
    ADD CONSTRAINT "Цены_pkey" PRIMARY KEY (id);


--
-- TOC entry 4808 (class 2606 OID 16471)
-- Name: Заказы Заказ_цена; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Заказы"
    ADD CONSTRAINT "Заказ_цена" FOREIGN KEY ("Цена") REFERENCES public."Цены"("Итог. цена") NOT VALID;


--
-- TOC entry 4810 (class 2606 OID 16508)
-- Name: Промежуточная Промежуточная_Заказ_клиент_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Промежуточная"
    ADD CONSTRAINT "Промежуточная_Заказ_клиент_fkey" FOREIGN KEY ("Заказ_клиент") REFERENCES public."Клиенты"(id) NOT VALID;


--
-- TOC entry 4811 (class 2606 OID 16521)
-- Name: Промежуточная Промежуточная_Заказ_покупка_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Промежуточная"
    ADD CONSTRAINT "Промежуточная_Заказ_покупка_fkey" FOREIGN KEY ("Заказ_покупка") REFERENCES public."Склад"(id) NOT VALID;


--
-- TOC entry 4809 (class 2606 OID 16526)
-- Name: Склад Склад_Товар_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Склад"
    ADD CONSTRAINT "Склад_Товар_fkey" FOREIGN KEY ("Товар") REFERENCES public."Товар"(id) NOT VALID;


-- Completed on 2026-11-28 11:02:17

--
-- PostgreSQL database dump complete
--

\unrestrict bSn0KRPPYUxkbuwTIBkFTvu6qNgfaYBe7mNn8dPh2nHckOLKGgvqMSlbbWoCiFo

--
-- Database "postgres" dump
--

\connect postgres

--
-- PostgreSQL database dump
--

\restrict jrB7og6a0yl4UltZcpB1d6qvo2gUGv1vk5rmcs4b5k8AT1wbeKA5Wx2j4bMGuWh

-- Dumped from database version 18.7
-- Dumped by pg_dump version 18.7

-- Started on 2026-11-28 11:02:17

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

-- Completed on 2026-11-28 11:02:18

--
-- PostgreSQL database dump complete
--

\unrestrict jrB7og6a0yl4UltZcpB1d6qvo2gUGv1vk5rmcs4b5k8AT1wbeKA5Wx2j4bMGuWh

--
-- Database "testi" dump
--

--
-- PostgreSQL database dump
--

\restrict h4hPVS9rhpd19rT9knsRuQzyq22r4z7mrh2dkkzLe6YxxQVyZ7TEZhnJVP2bWhx

-- Dumped from database version 18.7
-- Dumped by pg_dump version 18.7

-- Started on 2026-11-28 11:02:18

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
-- TOC entry 4910 (class 1262 OID 16390)
-- Name: testi; Type: DATABASE; Schema: -; Owner: postgres
--

CREATE DATABASE testi WITH TEMPLATE = template0 ENCODING = 'UTF8' LOCALE_PROVIDER = libc LOCALE = 'Russian_Russia.1251';


ALTER DATABASE testi OWNER TO postgres;

\unrestrict h4hPVS9rhpd19rT9knsRuQzyq22r4z7mrh2dkkzLe6YxxQVyZ7TEZhnJVP2bWhx
\connect testi
\restrict h4hPVS9rhpd19rT9knsRuQzyq22r4z7mrh2dkkzLe6YxxQVyZ7TEZhnJVP2bWhx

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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 219 (class 1259 OID 16392)
-- Name: users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.users (
    id integer NOT NULL,
    name character varying(30),
    age integer,
    email character varying(100)
);


ALTER TABLE public.users OWNER TO postgres;

--
-- TOC entry 218 (class 1259 OID 16391)
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.users_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.users_id_seq OWNER TO postgres;

--
-- TOC entry 4911 (class 0 OID 0)
-- Dependencies: 218
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- TOC entry 4753 (class 2604 OID 16395)
-- Name: users id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- TOC entry 4904 (class 0 OID 16392)
-- Dependencies: 219
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.users (id, name, age, email) FROM stdin;
3	Анна Попов	44	алексей48@outlook.com
4	Наталья Петров	63	алексей85@outlook.com
5	Михаил Попов	32	ольга47@gmail.com
6	Юлия Попов	44	ольга64@example.com
7	Николай Кузнецов	61	иван57@yandex.ru
8	Мария Кузнецов	60	иван75@outlook.com
9	Алексей Федоров	58	наталья92@gmail.com
10	Александр Васильев	55	ольга58@gmail.com
11	Ольга Новиков	35	михаил8@example.com
12	Мария Попов	52	сергей10@outlook.com
13	Андрей Кузнецов	48	александр3@mail.ru
14	Алексей Федоров	47	мария53@mail.ru
15	Андрей Кузнецов	63	юлия91@outlook.com
16	Алексей Петров	30	наталья41@yandex.ru
17	Наталья Михайлов	23	иван6@example.com
18	Михаил Смирнов	46	татьяна4@mail.ru
19	Наталья Михайлов	21	татьяна11@yandex.ru
20	Александр Иванов	22	юлия75@example.com
21	Ольга Смирнов	56	андрей57@yandex.ru
22	Мария Соколов	55	александр94@gmail.com
\.


--
-- TOC entry 4912 (class 0 OID 0)
-- Dependencies: 218
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.users_id_seq', 22, true);


--
-- TOC entry 4755 (class 2606 OID 16398)
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


-- Completed on 2026-11-28 11:02:18

--
-- PostgreSQL database dump complete
--

\unrestrict h4hPVS9rhpd19rT9knsRuQzyq22r4z7mrh2dkkzLe6YxxQVyZ7TEZhnJVP2bWhx

-- Completed on 2026-11-28 11:02:18

--
-- PostgreSQL database cluster dump complete
--

