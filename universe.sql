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
-- Name: asteroids; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.asteroids (
    asteroids_id integer NOT NULL,
    name character varying(20) NOT NULL,
    is_spherical boolean,
    curiosity text
);


ALTER TABLE public.asteroids OWNER TO freecodecamp;

--
-- Name: asteroids_asteroids_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.asteroids_asteroids_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.asteroids_asteroids_id_seq OWNER TO freecodecamp;

--
-- Name: asteroids_asteroids_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.asteroids_asteroids_id_seq OWNED BY public.asteroids.asteroids_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(20) NOT NULL,
    estimated_stars integer,
    age_in_millions_of_years integer,
    size_in_light_years integer,
    curiosity text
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
    is_habitable boolean,
    is_spherical boolean,
    has_life boolean,
    planet_id integer,
    curiosity text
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
    distance_from_sun numeric,
    has_life boolean,
    age_in_millions_of_years integer,
    star_id integer,
    curiosity text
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
    surface_temperature integer,
    galaxy_id integer NOT NULL,
    is_spherical boolean,
    curiosity text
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
-- Name: asteroids asteroids_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroids ALTER COLUMN asteroids_id SET DEFAULT nextval('public.asteroids_asteroids_id_seq'::regclass);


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
-- Data for Name: asteroids; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.asteroids VALUES (1, 'Asteroid alpha', false, 'Small rocky body orbiting the sun, mostly found in the asteroid belt.');
INSERT INTO public.asteroids VALUES (2, 'Asteroid dream', true, 'Small rocky body orbiting the sun, mostly found in the asteroid belt.');
INSERT INTO public.asteroids VALUES (3, 'Asteroid centauri', false, 'Small rocky body orbiting the sun, mostly found in the asteroid belt.');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'andromeda', 12, NULL, NULL, 'A vast system of stars, gas, and dust bound together by gravity.');
INSERT INTO public.galaxy VALUES (2, 'Via Lactea', 12, NULL, NULL, 'A vast system of stars, gas, and dust bound together by gravity.');
INSERT INTO public.galaxy VALUES (3, 'Magallanes', 14, NULL, NULL, 'A vast system of stars, gas, and dust bound together by gravity.');
INSERT INTO public.galaxy VALUES (4, 'hut', 12, NULL, NULL, 'A vast system of stars, gas, and dust bound together by gravity.');
INSERT INTO public.galaxy VALUES (5, 'cigarette', 15, NULL, NULL, 'A vast system of stars, gas, and dust bound together by gravity.');
INSERT INTO public.galaxy VALUES (6, 'Black eye', 12, NULL, NULL, 'A vast system of stars, gas, and dust bound together by gravity.');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', false, true, false, 1, 'A mysterious celestial body orbiting its parent planet.');
INSERT INTO public.moon VALUES (2, 'Platinum', false, true, false, 4, 'A mysterious celestial body orbiting its parent planet.');
INSERT INTO public.moon VALUES (3, 'Proton', false, true, false, 4, 'A mysterious celestial body orbiting its parent planet.');
INSERT INTO public.moon VALUES (4, 'X1-moon', false, true, false, 4, 'A mysterious celestial body orbiting its parent planet.');
INSERT INTO public.moon VALUES (5, 'X2-moon', false, true, false, 4, 'A mysterious celestial body orbiting its parent planet.');
INSERT INTO public.moon VALUES (6, 'X3-moon', false, true, false, 6, 'A mysterious celestial body orbiting its parent planet.');
INSERT INTO public.moon VALUES (7, 'X4-moon', false, true, false, 6, 'A mysterious celestial body orbiting its parent planet.');
INSERT INTO public.moon VALUES (8, 'X5-moon', false, true, false, 6, 'A mysterious celestial body orbiting its parent planet.');
INSERT INTO public.moon VALUES (9, 'X6-moon', false, true, false, 6, 'A mysterious celestial body orbiting its parent planet.');
INSERT INTO public.moon VALUES (10, 'X7-moon', false, true, false, 6, 'A mysterious celestial body orbiting its parent planet.');
INSERT INTO public.moon VALUES (11, 'X8-moon', false, true, false, 7, 'A mysterious celestial body orbiting its parent planet.');
INSERT INTO public.moon VALUES (12, 'X9-moon', false, true, false, 7, 'A mysterious celestial body orbiting its parent planet.');
INSERT INTO public.moon VALUES (13, 'X10-moon', false, true, false, 7, 'A mysterious celestial body orbiting its parent planet.');
INSERT INTO public.moon VALUES (14, 'X11-moon', false, true, false, 9, 'A mysterious celestial body orbiting its parent planet.');
INSERT INTO public.moon VALUES (15, 'x12-moon', false, true, false, 9, 'A mysterious celestial body orbiting its parent planet.');
INSERT INTO public.moon VALUES (16, 'X13-moon', false, true, false, 9, 'A mysterious celestial body orbiting its parent planet.');
INSERT INTO public.moon VALUES (17, 'X14-moon', false, true, false, 9, 'A mysterious celestial body orbiting its parent planet.');
INSERT INTO public.moon VALUES (18, 'X15-moon', false, true, false, 3, 'A mysterious celestial body orbiting its parent planet.');
INSERT INTO public.moon VALUES (19, 'X16-moon', false, true, false, 3, 'A mysterious celestial body orbiting its parent planet.');
INSERT INTO public.moon VALUES (20, 'Isgeb', false, true, false, 3, 'A mysterious celestial body orbiting its parent planet.');


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Earth', 645286, true, 456, 1, 'A celestial body that orbits a star and has cleared its neighborhood.');
INSERT INTO public.planet VALUES (2, 'Centauri Proxima', 745555, false, 555, 2, 'A celestial body that orbits a star and has cleared its neighborhood.');
INSERT INTO public.planet VALUES (3, 'Centauri lejana', 587896, false, 121, 3, 'A celestial body that orbits a star and has cleared its neighborhood.');
INSERT INTO public.planet VALUES (4, 'Saturn', 7787, false, 122, 4, 'A celestial body that orbits a star and has cleared its neighborhood.');
INSERT INTO public.planet VALUES (5, 'Pluto', 45789952, false, 512, 5, 'A celestial body that orbits a star and has cleared its neighborhood.');
INSERT INTO public.planet VALUES (6, 'Jupiter', 65988, false, 5123, 6, 'A celestial body that orbits a star and has cleared its neighborhood.');
INSERT INTO public.planet VALUES (7, 'Marte', 96654, false, 53, 3, 'A celestial body that orbits a star and has cleared its neighborhood.');
INSERT INTO public.planet VALUES (8, 'Mercurio', 1290129, false, 300, 3, 'A celestial body that orbits a star and has cleared its neighborhood.');
INSERT INTO public.planet VALUES (9, 'Uranio', 12939, false, 220, 4, 'A celestial body that orbits a star and has cleared its neighborhood.');
INSERT INTO public.planet VALUES (10, 'Neptuno', 56879, false, 225, 4, 'A celestial body that orbits a star and has cleared its neighborhood.');
INSERT INTO public.planet VALUES (11, 'Ceres', 12314, false, 1115, 1, 'A celestial body that orbits a star and has cleared its neighborhood.');
INSERT INTO public.planet VALUES (12, 'Eris', 215878, false, 10000, 3, 'A celestial body that orbits a star and has cleared its neighborhood.');


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Alpha', 5899, 1, NULL, 'A luminous sphere of plasma held together by its own gravity.');
INSERT INTO public.star VALUES (2, 'Sharpness', 9888, 2, NULL, 'A luminous sphere of plasma held together by its own gravity.');
INSERT INTO public.star VALUES (3, 'Light cutter', 669518, 3, NULL, 'A luminous sphere of plasma held together by its own gravity.');
INSERT INTO public.star VALUES (4, 'Big hut', 78997, 4, NULL, 'A luminous sphere of plasma held together by its own gravity.');
INSERT INTO public.star VALUES (5, 'Mainetz-Haven', 321789, 5, NULL, 'A luminous sphere of plasma held together by its own gravity.');
INSERT INTO public.star VALUES (6, 'The big one', 987231, 6, NULL, 'A luminous sphere of plasma held together by its own gravity.');


--
-- Name: asteroids_asteroids_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.asteroids_asteroids_id_seq', 1, false);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 1, false);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 1, false);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 1, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 1, false);


--
-- Name: asteroids asteroids_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroids
    ADD CONSTRAINT asteroids_name_key UNIQUE (name);


--
-- Name: asteroids asteroids_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroids
    ADD CONSTRAINT asteroids_pkey PRIMARY KEY (asteroids_id);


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

