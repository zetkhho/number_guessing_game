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
-- Name: games; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.games (
    game_id integer NOT NULL,
    user_id integer NOT NULL,
    guesses integer NOT NULL,
    secret_number integer NOT NULL
);


ALTER TABLE public.games OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.games_game_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.games_game_id_seq OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.games_game_id_seq OWNED BY public.games.game_id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    username character varying(22) NOT NULL
);


ALTER TABLE public.users OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.users_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.users_user_id_seq OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.users_user_id_seq OWNED BY public.users.user_id;


--
-- Name: games game_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games ALTER COLUMN game_id SET DEFAULT nextval('public.games_game_id_seq'::regclass);


--
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- Data for Name: games; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.games VALUES (1, 1, 9, 645);
INSERT INTO public.games VALUES (2, 2, 11, 60);
INSERT INTO public.games VALUES (3, 3, 390, 389);
INSERT INTO public.games VALUES (4, 3, 890, 889);
INSERT INTO public.games VALUES (5, 4, 69, 68);
INSERT INTO public.games VALUES (6, 4, 948, 947);
INSERT INTO public.games VALUES (7, 3, 655, 652);
INSERT INTO public.games VALUES (8, 3, 983, 982);
INSERT INTO public.games VALUES (9, 3, 91, 90);
INSERT INTO public.games VALUES (10, 5, 560, 559);
INSERT INTO public.games VALUES (11, 5, 535, 534);
INSERT INTO public.games VALUES (12, 6, 171, 170);
INSERT INTO public.games VALUES (13, 6, 700, 699);
INSERT INTO public.games VALUES (14, 5, 895, 892);
INSERT INTO public.games VALUES (15, 5, 664, 663);
INSERT INTO public.games VALUES (16, 5, 941, 940);
INSERT INTO public.games VALUES (17, 7, 289, 288);
INSERT INTO public.games VALUES (18, 7, 232, 231);
INSERT INTO public.games VALUES (19, 8, 672, 671);
INSERT INTO public.games VALUES (20, 8, 72, 71);
INSERT INTO public.games VALUES (21, 7, 659, 656);
INSERT INTO public.games VALUES (22, 7, 716, 715);
INSERT INTO public.games VALUES (23, 7, 855, 854);
INSERT INTO public.games VALUES (24, 9, 682, 681);
INSERT INTO public.games VALUES (25, 9, 445, 444);
INSERT INTO public.games VALUES (26, 10, 24, 23);
INSERT INTO public.games VALUES (27, 10, 558, 557);
INSERT INTO public.games VALUES (28, 9, 18, 15);
INSERT INTO public.games VALUES (29, 9, 605, 604);
INSERT INTO public.games VALUES (30, 9, 737, 736);
INSERT INTO public.games VALUES (31, 11, 196, 195);
INSERT INTO public.games VALUES (32, 11, 177, 176);
INSERT INTO public.games VALUES (33, 12, 192, 191);
INSERT INTO public.games VALUES (34, 12, 69, 68);
INSERT INTO public.games VALUES (35, 11, 346, 343);
INSERT INTO public.games VALUES (36, 11, 141, 140);
INSERT INTO public.games VALUES (37, 11, 299, 298);
INSERT INTO public.games VALUES (38, 13, 700, 699);
INSERT INTO public.games VALUES (39, 13, 89, 88);
INSERT INTO public.games VALUES (40, 14, 552, 551);
INSERT INTO public.games VALUES (41, 14, 37, 36);
INSERT INTO public.games VALUES (42, 13, 787, 784);
INSERT INTO public.games VALUES (43, 13, 92, 91);
INSERT INTO public.games VALUES (44, 13, 66, 65);
INSERT INTO public.games VALUES (45, 1, 8, 578);
INSERT INTO public.games VALUES (46, 15, 324, 323);
INSERT INTO public.games VALUES (47, 15, 935, 934);
INSERT INTO public.games VALUES (48, 16, 403, 402);
INSERT INTO public.games VALUES (49, 16, 135, 134);
INSERT INTO public.games VALUES (50, 15, 412, 409);
INSERT INTO public.games VALUES (51, 15, 667, 666);
INSERT INTO public.games VALUES (52, 15, 314, 313);
INSERT INTO public.games VALUES (53, 17, 26, 25);
INSERT INTO public.games VALUES (54, 17, 120, 119);
INSERT INTO public.games VALUES (55, 18, 525, 524);
INSERT INTO public.games VALUES (56, 18, 983, 982);
INSERT INTO public.games VALUES (57, 17, 835, 832);
INSERT INTO public.games VALUES (58, 17, 311, 310);
INSERT INTO public.games VALUES (59, 17, 256, 255);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (1, 'Ezequiel');
INSERT INTO public.users VALUES (2, 'Jonatan');
INSERT INTO public.users VALUES (3, 'user_1765301262268');
INSERT INTO public.users VALUES (4, 'user_1765301262267');
INSERT INTO public.users VALUES (5, 'user_1765301940169');
INSERT INTO public.users VALUES (6, 'user_1765301940168');
INSERT INTO public.users VALUES (7, 'user_1765301979785');
INSERT INTO public.users VALUES (8, 'user_1765301979784');
INSERT INTO public.users VALUES (9, 'user_1765302064677');
INSERT INTO public.users VALUES (10, 'user_1765302064676');
INSERT INTO public.users VALUES (11, 'user_1765302136684');
INSERT INTO public.users VALUES (12, 'user_1765302136683');
INSERT INTO public.users VALUES (13, 'user_1765302165136');
INSERT INTO public.users VALUES (14, 'user_1765302165135');
INSERT INTO public.users VALUES (15, 'user_1765302686275');
INSERT INTO public.users VALUES (16, 'user_1765302686274');
INSERT INTO public.users VALUES (17, 'user_1765302694566');
INSERT INTO public.users VALUES (18, 'user_1765302694565');


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 59, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 18, true);


--
-- Name: games games_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_pkey PRIMARY KEY (game_id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- Name: users users_username_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_key UNIQUE (username);


--
-- Name: games games_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id);


--
-- PostgreSQL database dump complete
--

