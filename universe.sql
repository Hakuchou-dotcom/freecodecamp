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
    constellation character varying(30),
    origin_of_name text,
    note text
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(30) NOT NULL,
    planet_id integer,
    star_nearby character varying(30),
    color_from_earth character varying(30),
    galaxy integer
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: moon_planet_distance_ly; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon_planet_distance_ly (
    moon_id integer NOT NULL,
    planet_id integer NOT NULL,
    distance numeric(20,20),
    name character varying(30) NOT NULL,
    moon_planet_distance_ly_id integer NOT NULL
);


ALTER TABLE public.moon_planet_distance_ly OWNER TO freecodecamp;

--
-- Name: moon_planet_distance_ly_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_planet_distance_ly_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_planet_distance_ly_id_seq OWNER TO freecodecamp;

--
-- Name: moon_planet_distance_ly_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_planet_distance_ly_id_seq OWNED BY public.moon_planet_distance_ly.moon_planet_distance_ly_id;


--
-- Name: moon_planet_distance_ly_name_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_planet_distance_ly_name_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_planet_distance_ly_name_seq OWNER TO freecodecamp;

--
-- Name: moon_planet_distance_ly_name_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_planet_distance_ly_name_seq OWNED BY public.moon_planet_distance_ly.name;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(30),
    galaxy_id integer,
    distance_from_earth text,
    has_life boolean DEFAULT true NOT NULL,
    star_id integer
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(30) NOT NULL,
    galaxy_id integer,
    distance_from_earth character varying(30),
    can_see boolean DEFAULT true NOT NULL,
    galaxy integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_star_id_seq OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: moon_planet_distance_ly name; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon_planet_distance_ly ALTER COLUMN name SET DEFAULT nextval('public.moon_planet_distance_ly_name_seq'::regclass);


--
-- Name: moon_planet_distance_ly moon_planet_distance_ly_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon_planet_distance_ly ALTER COLUMN moon_planet_distance_ly_id SET DEFAULT nextval('public.moon_planet_distance_ly_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Alcyoneus', 'Lynx', NULL, 'A low-exitation, Fanaroff and Riley Class II radio galaxy, one of the largest discovered.');
INSERT INTO public.galaxy VALUES (2, 'Andromeda I', 'Andromeda', 'Andromeda I was named because the galaxy is in the constellation Andromeda', 'Andromeda I is a dwarf spheroidal galaxy (dSph) about 2.40 million light-years away in the constellation Andromeda. Andromeda I is part of the local group of galaxies and a satellite galaxy of the Andromeda Galaxy (M31). It is roughly 3.5 degrees south and slightly east of M31. As of 2005, it is the closest known dSph companion to M31 at an estimated projected distance of ~40 kpc or ~150,000 light-years.');
INSERT INTO public.galaxy VALUES (3, 'Milky Way', 'Sagittarius', 'The appearance from Earth of the galaxy—a band of light[citation needed ]', 'The galaxy containing the Sun and its Solar System, and therefore Earth.');
INSERT INTO public.galaxy VALUES (4, 'Andromeda Galaxy', NULL, NULL, NULL);
INSERT INTO public.galaxy VALUES (5, 'NGC 3561', NULL, NULL, NULL);
INSERT INTO public.galaxy VALUES (6, 'Antennae Galaxies', NULL, NULL, NULL);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'The Moon', 1, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (2, 'Phobos', 5, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (3, 'Deimos', 5, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (4, 'Io', 6, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (5, 'Europa', 6, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (6, 'Ganymede', 6, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (7, 'Callisto', 6, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (8, 'Amalthea', 6, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (9, 'Titan', 7, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (10, 'Enceladus', 7, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (11, 'Mimas', 7, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (12, 'Rhea', 7, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (13, 'Iapetus', 7, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (14, 'Dione', 7, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (15, 'Tethys', 7, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (16, 'Hyperion', 7, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (17, 'Phoebe', 7, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (18, 'Titania', 8, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (19, 'Oberon', 8, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (20, 'Miranda', 8, NULL, NULL, NULL);


--
-- Data for Name: moon_planet_distance_ly; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon_planet_distance_ly VALUES (1, 1, 0.00000004060000000000, 'earththemoon', 1);
INSERT INTO public.moon_planet_distance_ly VALUES (2, 5, 0.00000000099100000000, 'marsphobos', 2);
INSERT INTO public.moon_planet_distance_ly VALUES (3, 5, 0.00000000248000000000, 'marsdeimos', 4);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (3, 'Mercury', 3, 'about 155 million kilometers', false, 1);
INSERT INTO public.planet VALUES (2, 'Proxima Centauri b', 3, '4.24 light-years', false, 4);
INSERT INTO public.planet VALUES (1, 'Earth', 3, NULL, true, 1);
INSERT INTO public.planet VALUES (5, 'Mars', 3, NULL, false, 5);
INSERT INTO public.planet VALUES (6, 'Jupiter', 3, NULL, false, 6);
INSERT INTO public.planet VALUES (7, 'Saturn', 3, NULL, false, 7);
INSERT INTO public.planet VALUES (8, 'Uranus', 3, NULL, false, 8);
INSERT INTO public.planet VALUES (9, 'Venus', 3, NULL, false, 1);
INSERT INTO public.planet VALUES (10, 'Neptune', 3, NULL, false, 1);
INSERT INTO public.planet VALUES (11, 'Ceres', 3, NULL, false, 1);
INSERT INTO public.planet VALUES (12, 'Pluto', 3, NULL, false, 1);
INSERT INTO public.planet VALUES (4, 'Haumea', 3, NULL, false, 1);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 3, 'about 1.496×108 kilometres', true, NULL);
INSERT INTO public.star VALUES (2, 'Sirius', 3, '2.64 parsecs (8.6 ly)', true, NULL);
INSERT INTO public.star VALUES (3, 'VY Canis Majoris', 3, '4,900 light-years (1.5 kpc)', false, NULL);
INSERT INTO public.star VALUES (4, 'Proxima Centauri', 3, '4.25 light-years', false, NULL);
INSERT INTO public.star VALUES (5, 'Antares', 3, NULL, true, NULL);
INSERT INTO public.star VALUES (6, 'Regulus', 3, NULL, true, NULL);
INSERT INTO public.star VALUES (7, 'Diphda ', 3, NULL, true, NULL);
INSERT INTO public.star VALUES (8, 'Aldebaran ', 3, NULL, true, NULL);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: moon_planet_distance_ly_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_planet_distance_ly_id_seq', 4, true);


--
-- Name: moon_planet_distance_ly_name_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_planet_distance_ly_name_seq', 1, false);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 8, true);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: moon_planet_distance_ly moon_planet_distance_ly_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon_planet_distance_ly
    ADD CONSTRAINT moon_planet_distance_ly_pkey PRIMARY KEY (moon_planet_distance_ly_id);


--
-- Name: moon moon_unique_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_unique_name UNIQUE (name);


--
-- Name: moon_planet_distance_ly moonplanet; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon_planet_distance_ly
    ADD CONSTRAINT moonplanet UNIQUE (moon_id, planet_id);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: planet planet_unique_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_unique_name UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: star star_unique_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_unique_name UNIQUE (name);


--
-- Name: galaxy unique_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT unique_name UNIQUE (name);


--
-- Name: planet fk_galaxy_id; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT fk_galaxy_id FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- Name: star fk_id; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT fk_id FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- Name: moon_planet_distance_ly fk_moondis_id; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon_planet_distance_ly
    ADD CONSTRAINT fk_moondis_id FOREIGN KEY (moon_id) REFERENCES public.moon(moon_id);


--
-- Name: moon fk_planet_id_can_see; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT fk_planet_id_can_see FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: moon_planet_distance_ly fk_planetdis_id; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon_planet_distance_ly
    ADD CONSTRAINT fk_planetdis_id FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet fk_star_id; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT fk_star_id FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- PostgreSQL database dump complete
--

