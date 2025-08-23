--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)
-- Dumped by pg_dump version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)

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

DROP DATABASE number_guess;
--
-- Name: number_guess; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE number_guess WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE number_guess OWNER TO freecodecamp;

\connect number_guess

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
-- Name: userdata; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.userdata (
    username character varying(22) NOT NULL,
    games_played integer DEFAULT 0,
    best_game integer DEFAULT 0
);


ALTER TABLE public.userdata OWNER TO freecodecamp;

--
-- Data for Name: userdata; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.userdata VALUES ('Anna', 4, 3);
INSERT INTO public.userdata VALUES ('Tumpy', 2, 0);
INSERT INTO public.userdata VALUES ('user_1755947825282', 2, 0);
INSERT INTO public.userdata VALUES ('user_1755948956044', 2, 30);
INSERT INTO public.userdata VALUES ('user_1755947825283', 5, 0);
INSERT INTO public.userdata VALUES ('user_1755948956045', 5, 120);
INSERT INTO public.userdata VALUES ('user_1755947882072', 2, 0);
INSERT INTO public.userdata VALUES ('user_1755947882073', 5, 0);
INSERT INTO public.userdata VALUES ('user_1755947992517', 2, 0);
INSERT INTO public.userdata VALUES ('user_1755947992518', 5, 0);
INSERT INTO public.userdata VALUES ('user_67899', 1, 0);
INSERT INTO public.userdata VALUES ('user_1755948243069', 2, 132);
INSERT INTO public.userdata VALUES ('user_1755948243070', 5, 193);
INSERT INTO public.userdata VALUES ('Chisel', 7, 10);
INSERT INTO public.userdata VALUES ('user_1755948440747', 2, 828);
INSERT INTO public.userdata VALUES ('user_1755948440748', 5, 214);


--
-- Name: userdata userdata_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.userdata
    ADD CONSTRAINT userdata_pkey PRIMARY KEY (username);


--
-- PostgreSQL database dump complete
--

