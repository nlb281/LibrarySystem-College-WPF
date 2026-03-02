--
-- PostgreSQL database dump
--

\restrict 8f7GShWboNF9oE5S9PAWPJwKlhsau2uDe9TeNgEJ6VmT6BkBdSbONF8BQzosbST

-- Dumped from database version 18.1
-- Dumped by pg_dump version 18.1

-- Started on 2026-03-02 14:19:10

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
-- TOC entry 4941 (class 1262 OID 16601)
-- Name: libraryDB; Type: DATABASE; Schema: -; Owner: postgres
--

CREATE DATABASE "libraryDB" WITH TEMPLATE = template0 ENCODING = 'UTF8' LOCALE_PROVIDER = libc LOCALE = 'Russian_Russia.1251';


ALTER DATABASE "libraryDB" OWNER TO postgres;

\unrestrict 8f7GShWboNF9oE5S9PAWPJwKlhsau2uDe9TeNgEJ6VmT6BkBdSbONF8BQzosbST
\connect "libraryDB"
\restrict 8f7GShWboNF9oE5S9PAWPJwKlhsau2uDe9TeNgEJ6VmT6BkBdSbONF8BQzosbST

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
-- TOC entry 224 (class 1259 OID 16625)
-- Name: books; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.books (
    id integer NOT NULL,
    title character varying NOT NULL,
    author character varying NOT NULL,
    year integer NOT NULL,
    availablecopies integer NOT NULL,
    genreid integer NOT NULL
);


ALTER TABLE public.books OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 16624)
-- Name: books_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.books ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.books_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 222 (class 1259 OID 16615)
-- Name: genres; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.genres (
    id integer NOT NULL,
    name character varying NOT NULL
);


ALTER TABLE public.genres OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 16614)
-- Name: genres_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.genres ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.genres_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 226 (class 1259 OID 16644)
-- Name: rentals; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.rentals (
    id integer NOT NULL,
    userid integer NOT NULL,
    bookid integer NOT NULL,
    rentdate date NOT NULL
);


ALTER TABLE public.rentals OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 16643)
-- Name: rentals_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.rentals ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.rentals_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 220 (class 1259 OID 16603)
-- Name: users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.users (
    id integer NOT NULL,
    login character varying NOT NULL,
    password character varying NOT NULL,
    role character varying NOT NULL
);


ALTER TABLE public.users OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 16602)
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.users ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.users_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 4933 (class 0 OID 16625)
-- Dependencies: 224
-- Data for Name: books; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (2, 'Имя ветра', 'Патрик Ротфусс', 2007, 15, 4);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (3, 'Дюна', 'Фрэнк Герберт', 1965, 17, 2);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (4, 'Нейромант', 'Уильям Гибсон', 1984, 5, 2);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (5, 'Убийство в Восточном экспрессе', 'Агата Кристи', 1934, 10, 3);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (7, 'Гордость и предубеждение', 'Джейн Остин', 1813, 30, 1);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (8, 'Мастер и Маргарита', 'Михаил Булгаков', 1967, 45, 1);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (9, 'Оно', 'Стивен Кинг', 1986, 22, 5);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (11, 'Дракула', 'Брэм Стокер', 1897, 9, 5);
INSERT INTO public.books OVERRIDING SYSTEM VALUE VALUES (1, 'Хоббит, или Туда и обратно', 'Дж. Р. Р. Толкин', 1937, 23, 4);


--
-- TOC entry 4931 (class 0 OID 16615)
-- Dependencies: 222
-- Data for Name: genres; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.genres OVERRIDING SYSTEM VALUE VALUES (1, 'роман');
INSERT INTO public.genres OVERRIDING SYSTEM VALUE VALUES (2, 'научная фантастика');
INSERT INTO public.genres OVERRIDING SYSTEM VALUE VALUES (3, 'детектив');
INSERT INTO public.genres OVERRIDING SYSTEM VALUE VALUES (4, 'фэнтези');
INSERT INTO public.genres OVERRIDING SYSTEM VALUE VALUES (5, 'ужасы');


--
-- TOC entry 4935 (class 0 OID 16644)
-- Dependencies: 226
-- Data for Name: rentals; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.rentals OVERRIDING SYSTEM VALUE VALUES (1, 2, 1, '2026-03-02');
INSERT INTO public.rentals OVERRIDING SYSTEM VALUE VALUES (2, 2, 1, '2026-03-02');


--
-- TOC entry 4929 (class 0 OID 16603)
-- Dependencies: 220
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES (1, 'login_1', 'qwerty', 'admin');
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES (2, 'login_2', '123456', 'reader');


--
-- TOC entry 4942 (class 0 OID 0)
-- Dependencies: 223
-- Name: books_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.books_id_seq', 13, true);


--
-- TOC entry 4943 (class 0 OID 0)
-- Dependencies: 221
-- Name: genres_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.genres_id_seq', 5, true);


--
-- TOC entry 4944 (class 0 OID 0)
-- Dependencies: 225
-- Name: rentals_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.rentals_id_seq', 4, true);


--
-- TOC entry 4945 (class 0 OID 0)
-- Dependencies: 219
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.users_id_seq', 2, true);


--
-- TOC entry 4775 (class 2606 OID 16637)
-- Name: books books_pk; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.books
    ADD CONSTRAINT books_pk PRIMARY KEY (id);


--
-- TOC entry 4773 (class 2606 OID 16623)
-- Name: genres genres_pk; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.genres
    ADD CONSTRAINT genres_pk PRIMARY KEY (id);


--
-- TOC entry 4777 (class 2606 OID 16652)
-- Name: rentals rentals_pk; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.rentals
    ADD CONSTRAINT rentals_pk PRIMARY KEY (id);


--
-- TOC entry 4771 (class 2606 OID 16613)
-- Name: users users_pk; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pk PRIMARY KEY (id);


--
-- TOC entry 4778 (class 2606 OID 16638)
-- Name: books books_genres_fk; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.books
    ADD CONSTRAINT books_genres_fk FOREIGN KEY (genreid) REFERENCES public.genres(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- TOC entry 4779 (class 2606 OID 16658)
-- Name: rentals rentals_books_fk; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.rentals
    ADD CONSTRAINT rentals_books_fk FOREIGN KEY (bookid) REFERENCES public.books(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- TOC entry 4780 (class 2606 OID 16653)
-- Name: rentals rentals_users_fk; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.rentals
    ADD CONSTRAINT rentals_users_fk FOREIGN KEY (userid) REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE CASCADE;


-- Completed on 2026-03-02 14:19:10

--
-- PostgreSQL database dump complete
--

\unrestrict 8f7GShWboNF9oE5S9PAWPJwKlhsau2uDe9TeNgEJ6VmT6BkBdSbONF8BQzosbST

