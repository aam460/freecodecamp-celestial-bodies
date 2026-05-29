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
-- Name: asteroid; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.asteroid (
    asteroid_id integer NOT NULL,
    name character varying(20) NOT NULL,
    size integer,
    mass integer,
    description text NOT NULL,
    age numeric(4,1),
    has_ice boolean,
    has_gravity boolean
);


ALTER TABLE public.asteroid OWNER TO freecodecamp;

--
-- Name: astroid_astroid_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.astroid_astroid_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.astroid_astroid_id_seq OWNER TO freecodecamp;

--
-- Name: astroid_astroid_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.astroid_astroid_id_seq OWNED BY public.asteroid.asteroid_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(20) NOT NULL,
    size integer,
    mass integer,
    description text NOT NULL,
    age numeric(4,1),
    has_life boolean,
    is_spherical boolean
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
    name character varying(20) NOT NULL,
    size integer,
    mass integer,
    description text NOT NULL,
    age numeric(4,1),
    has_life boolean,
    is_spherical boolean,
    planet_id integer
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
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(20) NOT NULL,
    size integer,
    mass integer,
    description text NOT NULL,
    age numeric(4,1),
    has_life boolean,
    is_spherical boolean,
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
    name character varying(20) NOT NULL,
    size integer,
    mass integer,
    description text NOT NULL,
    age numeric(4,1),
    has_life boolean,
    is_spherical boolean,
    galaxy_id integer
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
-- Name: asteroid asteroid_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid ALTER COLUMN asteroid_id SET DEFAULT nextval('public.astroid_astroid_id_seq'::regclass);


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: asteroid; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.asteroid VALUES (1, 'Ceres', 946, 939, 'Largest object in the asteroid belt', 4.5, true, true);
INSERT INTO public.asteroid VALUES (2, 'Vesta', 525, 259, 'Second-largest asteroid in the belt', 4.4, false, true);
INSERT INTO public.asteroid VALUES (3, 'Eros', 17, 7, 'Near-Earth asteroid with elongated shape', 3.2, false, false);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 105700, 1500000, 'Barred spiral galaxy containing the Solar System', 13.6, true, true);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 220000, 2300000, 'Nearest major galaxy to the Milky Way', 10.1, false, true);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 60000, 500000, 'Small spiral galaxy in the Local Group', 12.3, false, true);
INSERT INTO public.galaxy VALUES (4, 'Whirlpool', 76000, 1600000, 'Interacting grand-design spiral galaxy', 11.4, false, true);
INSERT INTO public.galaxy VALUES (5, 'Sombrero', 49000, 800000, 'Galaxy with a bright nucleus and large central bulge', 9.8, false, true);
INSERT INTO public.galaxy VALUES (6, 'Cartwheel', 150000, 2900000, 'Ring galaxy formed by galactic collision', 8.7, false, true);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 3474, 73, 'Natural satellite of Earth', 4.5, false, true, 3);
INSERT INTO public.moon VALUES (2, 'Phobos', 22, 1, 'Largest moon of Mars', 4.3, false, false, 4);
INSERT INTO public.moon VALUES (3, 'Deimos', 12, 1, 'Small outer moon of Mars', 4.2, false, false, 4);
INSERT INTO public.moon VALUES (4, 'Io', 3643, 893, 'Volcanically active moon of Jupiter', 4.5, false, true, 5);
INSERT INTO public.moon VALUES (5, 'Europa', 3122, 480, 'Ice-covered moon with subsurface ocean', 4.5, false, true, 5);
INSERT INTO public.moon VALUES (6, 'Ganymede', 5268, 1482, 'Largest moon in the Solar System', 4.6, false, true, 5);
INSERT INTO public.moon VALUES (7, 'Callisto', 4821, 1076, 'Heavily cratered Jovian moon', 4.6, false, true, 5);
INSERT INTO public.moon VALUES (8, 'Titan', 5150, 1345, 'Largest moon of Saturn with thick atmosphere', 4.5, false, true, 6);
INSERT INTO public.moon VALUES (9, 'Enceladus', 504, 11, 'Ice moon with water geysers', 4.4, false, true, 6);
INSERT INTO public.moon VALUES (10, 'Mimas', 396, 4, 'Moon with giant impact crater', 4.1, false, true, 6);
INSERT INTO public.moon VALUES (11, 'Rhea', 1528, 23, 'Second-largest moon of Saturn', 4.2, false, true, 6);
INSERT INTO public.moon VALUES (12, 'Titania', 1578, 35, 'Largest moon of Uranus', 4.0, false, true, 7);
INSERT INTO public.moon VALUES (13, 'Oberon', 1523, 30, 'Outer moon of Uranus', 4.0, false, true, 7);
INSERT INTO public.moon VALUES (14, 'Miranda', 472, 7, 'Moon with unusual surface features', 3.9, false, true, 7);
INSERT INTO public.moon VALUES (15, 'Triton', 2706, 214, 'Largest moon of Neptune', 4.1, false, true, 8);
INSERT INTO public.moon VALUES (16, 'Nereid', 340, 3, 'Irregular moon of Neptune', 3.8, false, false, 8);
INSERT INTO public.moon VALUES (17, 'Larissa', 194, 2, 'Inner moon of Neptune', 3.7, false, false, 8);
INSERT INTO public.moon VALUES (18, 'Kepler Moon A', 2100, 120, 'Fictional moon orbiting Kepler-22b', 2.0, false, true, 9);
INSERT INTO public.moon VALUES (19, 'Gliese Moon X', 1800, 100, 'Fictional moon orbiting Gliese 581g', 2.2, false, true, 10);
INSERT INTO public.moon VALUES (20, 'Proxima Moon One', 2400, 140, 'Rocky moon orbiting Proxima b', 4.0, false, true, 12);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 4879, 330, 'Small rocky planet closest to the Sun', 4.5, false, true, 1);
INSERT INTO public.planet VALUES (2, 'Venus', 12104, 4868, 'Hot planet with dense toxic atmosphere', 4.5, false, true, 1);
INSERT INTO public.planet VALUES (3, 'Earth', 12742, 5972, 'Only known planet supporting life', 4.5, true, true, 1);
INSERT INTO public.planet VALUES (4, 'Mars', 6779, 641, 'Red planet with large volcanoes', 4.6, false, true, 1);
INSERT INTO public.planet VALUES (5, 'Jupiter', 139820, 1898000, 'Largest planet in the Solar System', 4.6, false, true, 2);
INSERT INTO public.planet VALUES (6, 'Saturn', 116460, 568000, 'Gas giant with prominent ring system', 4.5, false, true, 2);
INSERT INTO public.planet VALUES (7, 'Uranus', 50724, 86800, 'Ice giant with tilted rotation axis', 4.3, false, true, 3);
INSERT INTO public.planet VALUES (8, 'Neptune', 49244, 102000, 'Distant blue ice giant planet', 4.3, false, true, 3);
INSERT INTO public.planet VALUES (9, 'Kepler-22b', 30000, 12000, 'Exoplanet in habitable zone', 2.4, false, true, 4);
INSERT INTO public.planet VALUES (10, 'Gliese 581g', 18000, 9000, 'Potentially habitable exoplanet', 3.1, false, true, 5);
INSERT INTO public.planet VALUES (11, 'HD 209458 b', 143000, 220000, 'Hot Jupiter exoplanet', 2.0, false, true, 6);
INSERT INTO public.planet VALUES (12, 'Proxima b', 11400, 7000, 'Rocky exoplanet orbiting Proxima Centauri', 4.8, false, true, 5);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 1391000, 1989000, 'Yellow dwarf star at the center of the Solar System', 4.6, true, true, 1);
INSERT INTO public.star VALUES (2, 'Sirius', 2400000, 4020000, 'Brightest star in the night sky', 0.3, false, true, 1);
INSERT INTO public.star VALUES (3, 'Betelgeuse', 1200000000, 16400000, 'Red supergiant nearing supernova stage', 8.0, false, true, 2);
INSERT INTO public.star VALUES (4, 'Rigel', 97000000, 21000000, 'Blue supergiant star in Orion', 8.5, false, true, 2);
INSERT INTO public.star VALUES (5, 'Proxima Centauri', 200000, 122000, 'Closest known star to the Sun', 4.9, false, true, 3);
INSERT INTO public.star VALUES (6, 'Vega', 2700000, 4100000, 'Bright star in the Lyra constellation', 0.5, false, true, 4);


--
-- Name: astroid_astroid_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.astroid_astroid_id_seq', 3, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 1, false);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: asteroid astroid_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT astroid_name_key UNIQUE (name);


--
-- Name: asteroid astroid_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT astroid_pkey PRIMARY KEY (asteroid_id);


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
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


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

