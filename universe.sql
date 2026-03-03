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

DROP DATABASE universe;
--
-- Name: universe; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE universe WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE universe OWNER TO freecodecamp;

\connect universe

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
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(30) NOT NULL,
    light_year_size double precision,
    star_count integer,
    years_in_billion numeric(6,2)
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(30) NOT NULL,
    diameter_size integer,
    descripcion text,
    planet_id integer,
    type character varying(10) NOT NULL
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: nebula; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.nebula (
    type character varying(10) NOT NULL,
    nebula_id integer NOT NULL,
    name character varying(30) NOT NULL
);


ALTER TABLE public.nebula OWNER TO freecodecamp;

--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(30) NOT NULL,
    moon_count integer NOT NULL,
    moons_names text,
    has_moon boolean,
    has_life boolean,
    descripcion text,
    star_id integer
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(30) NOT NULL,
    galaxy_id integer,
    star_type character varying(20) NOT NULL,
    diameter_in_km character varying(20),
    years_in_billion character varying(20)
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

COPY public.galaxy (galaxy_id, name, light_year_size, star_count, years_in_billion) FROM stdin;
1	andromeda	220000	100000000	10.20
2	falor	224556	1053535	145.20
6	mimimi	52525	666635	54.20
3	tutututu	6445453432	777777	11.20
5	elelelelel	12345	4000000	1.20
4	sircon	89000	2222222	0.20
7	nueve	999999	9999999	9.90
\.


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

COPY public.moon (moon_id, name, diameter_size, descripcion, planet_id, type) FROM stdin;
1	La luna	3475	La luna es un satelite que orbita en la tierra	3	regular
2	Fobos	22	Satelite natural de marte	4	regular
3	Deimos	13	Segundo satelite de marte	4	regular
4	Io	3643	Luna volcanica de jupiter	6	regular
5	Europa	3122	Luna helada con oceano subterraneo	6	regular
6	Ganimedes	5268	La luna mas grande del sistema solar	6	regular
7	Calisto	4821	Luna craterizada de jupiter	6	regular
8	Titan	5150	Luna mas grande de saturno con atmosfera densa	4	regular
9	Encelado	504	Luna con geysers de hielo	4	regular
10	Mimas	396	Luna con gran crater central	6	regular
12	Proteo	420	Satelite irregular de neptuno	9	irregular
13	Ariel	1158	Luna de urano con superficie helada	8	regular
14	Umbriel	1169	Luna oscura de urano	8	regular
15	Oberon	1523	La luna mas externa de urano	8	regular
16	Miranda	472	Luna pequeña con relieve extremo	8	regular
17	Charon	1212	Gran luna de pluton	15	regular
18	Nix	50	Pequeña luna de pluton	15	irregular
19	Hidra	43	Otra luna pequeña de pluton	15	irregular
21	Dione	1123	Luna helada de saturno	4	regular
22	Atlas	31	Luna interior de saturno	1	irregular
\.


--
-- Data for Name: nebula; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

COPY public.nebula (type, nebula_id, name) FROM stdin;
Emision	1	Nebulosa Roseta
Reflexión	2	Nebulosa en las Pléyades
Planetaria	3	Nebulosa del Anillo
\.


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

COPY public.planet (planet_id, name, moon_count, moons_names, has_moon, has_life, descripcion, star_id) FROM stdin;
1	mercurio	1	lima	t	f	aifiafiajsdaisdjiadjfuadjns	3
2	venus	0	\N	f	f	dfafsffgdfssdffs	3
3	tierra	1	\N	t	t	pos la tierra jsjsjs	3
4	marte	2	\N	t	f	el planeta rojo	3
6	jupiter	79	\N	t	f	gigante gaseoso del sistema	3
8	urano	27	\N	t	f	planeta inclinado	3
11	kepler-22b	1	\N	t	f	exoplaneta potencialmente habitable	4
12	proxima b	0	\N	f	f	exoplaneta cercano a proxima centauri	6
18	gaia	2	\N	t	t	mundo verde lleno de biodiversidad	1
17	xenon	5	\N	t	f	planeta gaseoso desconocido	4
13	pandora	3	\N	t	t	planeta ficticio con vida avanzada	6
15	arrakis	2	\N	t	f	planeta desertico con especia	7
9	neptuno	14	\N	t	f	planeta azul lejano	3
\.


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

COPY public.star (star_id, name, galaxy_id, star_type, diameter_in_km, years_in_billion) FROM stdin;
4	Sal	1	irRegular	777	4.5
6	orion-6	4	regular	666666	6.6
1	Helios	3	Regular	5644456	10.4
2	Sol	5	Regular	666	12.4
3	orion-5	7	irregular	11344	7.7
7	orion-9	7	irregular	999999999	9.9
\.


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_id_key UNIQUE (moon_id);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: nebula nebula_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.nebula
    ADD CONSTRAINT nebula_id_key UNIQUE (nebula_id);


--
-- Name: nebula nebula_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.nebula
    ADD CONSTRAINT nebula_pkey PRIMARY KEY (nebula_id);


--
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_id_key UNIQUE (star_id);


--
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

