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
    guesses integer DEFAULT 0,
    user_id integer NOT NULL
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

INSERT INTO public.games VALUES (88, 886, 23);
INSERT INTO public.games VALUES (54, 46, 15);
INSERT INTO public.games VALUES (89, 535, 23);
INSERT INTO public.games VALUES (18, 44, 5);
INSERT INTO public.games VALUES (90, 676, 24);
INSERT INTO public.games VALUES (1, 16, 2);
INSERT INTO public.games VALUES (51, 22, 16);
INSERT INTO public.games VALUES (2, 3, 1);
INSERT INTO public.games VALUES (3, 1, 1);
INSERT INTO public.games VALUES (14, 150, 5);
INSERT INTO public.games VALUES (4, 6, 1);
INSERT INTO public.games VALUES (60, 44, 17);
INSERT INTO public.games VALUES (5, 2, 1);
INSERT INTO public.games VALUES (91, 194, 24);
INSERT INTO public.games VALUES (29, 144, 9);
INSERT INTO public.games VALUES (36, 151, 11);
INSERT INTO public.games VALUES (46, 42, 13);
INSERT INTO public.games VALUES (92, 926, 23);
INSERT INTO public.games VALUES (93, 816, 23);
INSERT INTO public.games VALUES (94, 813, 23);
INSERT INTO public.games VALUES (9, 108, 4);
INSERT INTO public.games VALUES (12, 48, 3);
INSERT INTO public.games VALUES (95, 239, 25);
INSERT INTO public.games VALUES (33, 58, 9);
INSERT INTO public.games VALUES (43, 149, 13);
INSERT INTO public.games VALUES (96, 210, 25);
INSERT INTO public.games VALUES (23, 106, 8);
INSERT INTO public.games VALUES (10, 42, 3);
INSERT INTO public.games VALUES (97, 772, 26);
INSERT INTO public.games VALUES (98, 669, 26);
INSERT INTO public.games VALUES (26, 46, 7);
INSERT INTO public.games VALUES (27, 1, 1);
INSERT INTO public.games VALUES (22, 23, 8);
INSERT INTO public.games VALUES (24, 42, 7);
INSERT INTO public.games VALUES (8, 23, 4);
INSERT INTO public.games VALUES (40, 48, 11);
INSERT INTO public.games VALUES (99, 272, 25);
INSERT INTO public.games VALUES (100, 74, 25);
INSERT INTO public.games VALUES (20, 60, 7);
INSERT INTO public.games VALUES (101, 489, 25);
INSERT INTO public.games VALUES (102, 739, 27);
INSERT INTO public.games VALUES (45, 107, 14);
INSERT INTO public.games VALUES (48, 48, 13);
INSERT INTO public.games VALUES (103, 970, 27);
INSERT INTO public.games VALUES (6, 60, 3);
INSERT INTO public.games VALUES (56, 59, 17);
INSERT INTO public.games VALUES (57, 151, 17);
INSERT INTO public.games VALUES (104, 438, 28);
INSERT INTO public.games VALUES (19, 48, 5);
INSERT INTO public.games VALUES (16, 108, 6);
INSERT INTO public.games VALUES (35, 61, 11);
INSERT INTO public.games VALUES (105, 57, 28);
INSERT INTO public.games VALUES (53, 44, 15);
INSERT INTO public.games VALUES (106, 555, 27);
INSERT INTO public.games VALUES (42, 60, 13);
INSERT INTO public.games VALUES (13, 61, 5);
INSERT INTO public.games VALUES (17, 44, 5);
INSERT INTO public.games VALUES (107, 613, 27);
INSERT INTO public.games VALUES (15, 26, 6);
INSERT INTO public.games VALUES (59, 105, 18);
INSERT INTO public.games VALUES (30, 14, 10);
INSERT INTO public.games VALUES (37, 24, 12);
INSERT INTO public.games VALUES (108, 376, 27);
INSERT INTO public.games VALUES (62, 45, 17);
INSERT INTO public.games VALUES (32, 53, 9);
INSERT INTO public.games VALUES (11, 49, 3);
INSERT INTO public.games VALUES (63, 10, 1);
INSERT INTO public.games VALUES (64, 0, 19);
INSERT INTO public.games VALUES (44, 24, 14);
INSERT INTO public.games VALUES (65, 0, 19);
INSERT INTO public.games VALUES (31, 67, 10);
INSERT INTO public.games VALUES (7, 151, 3);
INSERT INTO public.games VALUES (34, 54, 9);
INSERT INTO public.games VALUES (28, 61, 9);
INSERT INTO public.games VALUES (66, 0, 20);
INSERT INTO public.games VALUES (39, 42, 11);
INSERT INTO public.games VALUES (67, 0, 20);
INSERT INTO public.games VALUES (68, 0, 19);
INSERT INTO public.games VALUES (21, 147, 7);
INSERT INTO public.games VALUES (69, 0, 19);
INSERT INTO public.games VALUES (70, 0, 19);
INSERT INTO public.games VALUES (71, 0, 1);
INSERT INTO public.games VALUES (25, 46, 7);
INSERT INTO public.games VALUES (72, 0, 1);
INSERT INTO public.games VALUES (58, 23, 18);
INSERT INTO public.games VALUES (55, 50, 15);
INSERT INTO public.games VALUES (52, 107, 16);
INSERT INTO public.games VALUES (47, 46, 13);
INSERT INTO public.games VALUES (38, 106, 12);
INSERT INTO public.games VALUES (50, 151, 15);
INSERT INTO public.games VALUES (41, 48, 11);
INSERT INTO public.games VALUES (73, 11, 1);
INSERT INTO public.games VALUES (74, 14, 1);
INSERT INTO public.games VALUES (75, 11, 1);
INSERT INTO public.games VALUES (76, 14, 1);
INSERT INTO public.games VALUES (77, 0, 1);
INSERT INTO public.games VALUES (49, 58, 15);
INSERT INTO public.games VALUES (78, 0, 1);
INSERT INTO public.games VALUES (79, 0, 1);
INSERT INTO public.games VALUES (80, 12, 1);
INSERT INTO public.games VALUES (81, 262, 21);
INSERT INTO public.games VALUES (61, 49, 17);
INSERT INTO public.games VALUES (82, 24, 21);
INSERT INTO public.games VALUES (83, 889, 22);
INSERT INTO public.games VALUES (84, 991, 22);
INSERT INTO public.games VALUES (85, 613, 21);
INSERT INTO public.games VALUES (86, 982, 21);
INSERT INTO public.games VALUES (87, 995, 21);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (1, 'nigga');
INSERT INTO public.users VALUES (2, 'wigga');
INSERT INTO public.users VALUES (3, 'user_1773179696858');
INSERT INTO public.users VALUES (4, 'user_1773179696857');
INSERT INTO public.users VALUES (5, 'user_1773180364589');
INSERT INTO public.users VALUES (6, 'user_1773180364588');
INSERT INTO public.users VALUES (7, 'user_1773180628160');
INSERT INTO public.users VALUES (8, 'user_1773180628159');
INSERT INTO public.users VALUES (9, 'user_1773180890719');
INSERT INTO public.users VALUES (10, 'user_1773180890718');
INSERT INTO public.users VALUES (11, 'user_1773181100388');
INSERT INTO public.users VALUES (12, 'user_1773181100387');
INSERT INTO public.users VALUES (13, 'user_1773181360374');
INSERT INTO public.users VALUES (14, 'user_1773181360373');
INSERT INTO public.users VALUES (15, 'user_1773181495534');
INSERT INTO public.users VALUES (16, 'user_1773181495533');
INSERT INTO public.users VALUES (17, 'user_1773181574226');
INSERT INTO public.users VALUES (18, 'user_1773181574225');
INSERT INTO public.users VALUES (19, 'user_1773182642812');
INSERT INTO public.users VALUES (20, 'user_1773182642811');
INSERT INTO public.users VALUES (21, 'user_1773185143592');
INSERT INTO public.users VALUES (22, 'user_1773185143591');
INSERT INTO public.users VALUES (23, 'user_1773185204651');
INSERT INTO public.users VALUES (24, 'user_1773185204650');
INSERT INTO public.users VALUES (25, 'user_1773185559170');
INSERT INTO public.users VALUES (26, 'user_1773185559169');
INSERT INTO public.users VALUES (27, 'user_1773239144695');
INSERT INTO public.users VALUES (28, 'user_1773239144694');


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 108, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 28, true);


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

