--
-- PostgreSQL database dump
--

-- Dumped from database version 12.2 (Debian 12.2-2.pgdg100+1)
-- Dumped by pg_dump version 12.2 (Debian 12.2-2.pgdg100+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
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
-- Name: goods; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.goods (
    gid character varying(50) NOT NULL,
    name character varying(50) NOT NULL,
    wid character varying(50) NOT NULL,
    in_stock integer NOT NULL,
    price integer NOT NULL
);


ALTER TABLE public.goods OWNER TO postgres;

--
-- Name: wholesaler; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.wholesaler (
    wid character varying(50) NOT NULL,
    name character varying(50) NOT NULL,
    location character varying(355) NOT NULL
);


ALTER TABLE public.wholesaler OWNER TO postgres;

--
-- Data for Name: goods; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.goods (gid, name, wid, in_stock, price) FROM stdin;
557	Apple	23XY	50	21
85520	Pear	A15F	0	78
63311	Pear	FVT35	211	49
36773	Kiwi	23XY	50	21
36773	Kiwi	FVT35	29	22
\.


--
-- Data for Name: wholesaler; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.wholesaler (wid, name, location) FROM stdin;
23XY	GreatFruits	Wellington
FVT35	Yummy	Wellington
F15A	GreatFruits	Levin
A15F	BetterFruits	Lower Hutt
5AB32	NiceFruits	null
\.


--
-- Name: goods gid_wid; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.goods
    ADD CONSTRAINT gid_wid PRIMARY KEY (gid, wid);


--
-- Name: wholesaler wholesaler_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wholesaler
    ADD CONSTRAINT wholesaler_pkey PRIMARY KEY (wid);


--
-- Name: goods goods_wid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.goods
    ADD CONSTRAINT goods_wid_fkey FOREIGN KEY (wid) REFERENCES public.wholesaler(wid);


--
-- PostgreSQL database dump complete
--

