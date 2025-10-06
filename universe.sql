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

ALTER TABLE IF EXISTS ONLY public.star DROP CONSTRAINT IF EXISTS star_galaxy_id_fkey;
ALTER TABLE IF EXISTS ONLY public.planet DROP CONSTRAINT IF EXISTS planet_star_id_fkey;
ALTER TABLE IF EXISTS ONLY public.moon DROP CONSTRAINT IF EXISTS moon_planet_id_fkey;
ALTER TABLE IF EXISTS ONLY public.asteroid_belt DROP CONSTRAINT IF EXISTS asteroid_belt_star_id_fkey;
ALTER TABLE IF EXISTS ONLY public.star DROP CONSTRAINT IF EXISTS star_pkey;
ALTER TABLE IF EXISTS ONLY public.star DROP CONSTRAINT IF EXISTS star_name_key;
ALTER TABLE IF EXISTS ONLY public.planet DROP CONSTRAINT IF EXISTS planet_pkey;
ALTER TABLE IF EXISTS ONLY public.planet DROP CONSTRAINT IF EXISTS planet_name_key;
ALTER TABLE IF EXISTS ONLY public.moon DROP CONSTRAINT IF EXISTS moon_pkey;
ALTER TABLE IF EXISTS ONLY public.moon DROP CONSTRAINT IF EXISTS moon_name_key;
ALTER TABLE IF EXISTS ONLY public.galaxy DROP CONSTRAINT IF EXISTS galaxy_pkey;
ALTER TABLE IF EXISTS ONLY public.galaxy DROP CONSTRAINT IF EXISTS galaxy_name_key;
ALTER TABLE IF EXISTS ONLY public.asteroid_belt DROP CONSTRAINT IF EXISTS asteroid_belt_pkey;
ALTER TABLE IF EXISTS ONLY public.asteroid_belt DROP CONSTRAINT IF EXISTS asteroid_belt_name_key;
ALTER TABLE IF EXISTS public.star ALTER COLUMN star_id DROP DEFAULT;
ALTER TABLE IF EXISTS public.planet ALTER COLUMN planet_id DROP DEFAULT;
ALTER TABLE IF EXISTS public.moon ALTER COLUMN moon_id DROP DEFAULT;
ALTER TABLE IF EXISTS public.galaxy ALTER COLUMN galaxy_id DROP DEFAULT;
ALTER TABLE IF EXISTS public.asteroid_belt ALTER COLUMN asteroid_belt_id DROP DEFAULT;
DROP SEQUENCE IF EXISTS public.star_star_id_seq;
DROP TABLE IF EXISTS public.star;
DROP SEQUENCE IF EXISTS public.planet_planet_id_seq;
DROP TABLE IF EXISTS public.planet;
DROP SEQUENCE IF EXISTS public.moon_moon_id_seq;
DROP TABLE IF EXISTS public.moon;
DROP SEQUENCE IF EXISTS public.galaxy_galaxy_id_seq;
DROP TABLE IF EXISTS public.galaxy;
DROP SEQUENCE IF EXISTS public.asteroid_belt_asteroid_belt_id_seq;
DROP TABLE IF EXISTS public.asteroid_belt;
SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: asteroid_belt; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.asteroid_belt (
    asteroid_belt_id integer NOT NULL,
    name character varying(255) NOT NULL,
    star_id integer NOT NULL,
    inner_boundary_au numeric(6,2) NOT NULL,
    outer_boundary_au numeric(6,2) NOT NULL,
    contains_dwarf_planets boolean,
    estimated_asteroid_count integer,
    description text
);


ALTER TABLE public.asteroid_belt OWNER TO freecodecamp;

--
-- Name: asteroid_belt_asteroid_belt_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.asteroid_belt_asteroid_belt_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.asteroid_belt_asteroid_belt_id_seq OWNER TO freecodecamp;

--
-- Name: asteroid_belt_asteroid_belt_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.asteroid_belt_asteroid_belt_id_seq OWNED BY public.asteroid_belt.asteroid_belt_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(255) NOT NULL,
    galaxy_type character varying(100) NOT NULL,
    diameter_ly numeric(10,2),
    age_in_billions_of_years numeric(5,2),
    has_supermassive_black_hole boolean NOT NULL,
    estimated_star_count bigint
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
    name character varying(255) NOT NULL,
    planet_id integer NOT NULL,
    diameter_km numeric(8,2),
    orbital_period_days numeric(10,4),
    has_atmosphere boolean NOT NULL,
    is_spherical boolean,
    discovery_year integer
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
    name character varying(255) NOT NULL,
    star_id integer NOT NULL,
    planet_type character varying(50) NOT NULL,
    has_rings boolean NOT NULL,
    has_life boolean,
    mass_in_earth_masses numeric(8,2),
    orbital_period_days numeric(10,2),
    diameter_km integer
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
    name character varying(255) NOT NULL,
    galaxy_id integer NOT NULL,
    spectral_class character varying(10) NOT NULL,
    temperature_kelvin integer,
    mass_in_solar_masses numeric(6,2),
    is_visible_to_naked_eye boolean NOT NULL,
    luminosity numeric(8,2)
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
-- Name: asteroid_belt asteroid_belt_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid_belt ALTER COLUMN asteroid_belt_id SET DEFAULT nextval('public.asteroid_belt_asteroid_belt_id_seq'::regclass);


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
-- Data for Name: asteroid_belt; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.asteroid_belt VALUES (1, 'Main Asteroid Belt', 1, 2.06, 3.27, true, 1000000, 'Located between Mars and Jupiter');
INSERT INTO public.asteroid_belt VALUES (2, 'Kuiper Belt', 1, 30.00, 50.00, true, 100000, 'Beyond Neptune, contains dwarf planets');
INSERT INTO public.asteroid_belt VALUES (3, 'Vega Belt', 5, 2.50, 4.00, false, 500000, 'Hypothetical asteroid belt around Vega');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Spiral', 100000.00, 13.61, true, 100000000000);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Spiral', 152000.00, 10.01, true, 1000000000000);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Spiral', 60000.00, 6.00, true, 40000000000);
INSERT INTO public.galaxy VALUES (4, 'Centaurus A', 'Elliptical', 60000.00, 12.00, true, 100000000000);
INSERT INTO public.galaxy VALUES (5, 'Whirlpool', 'Spiral', 76000.00, 13.00, true, 100000000000);
INSERT INTO public.galaxy VALUES (6, 'Sombrero', 'Spiral', 50000.00, 13.25, true, 100000000000);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 3, 3474.80, 27.3200, false, true, NULL);
INSERT INTO public.moon VALUES (2, 'Phobos', 4, 22.40, 0.3200, false, false, 1877);
INSERT INTO public.moon VALUES (3, 'Deimos', 4, 12.40, 1.2600, false, false, 1877);
INSERT INTO public.moon VALUES (4, 'Io', 5, 3643.20, 1.7700, true, true, 1610);
INSERT INTO public.moon VALUES (5, 'Europa', 5, 3121.60, 3.5500, true, true, 1610);
INSERT INTO public.moon VALUES (6, 'Ganymede', 5, 5268.20, 7.1500, true, true, 1610);
INSERT INTO public.moon VALUES (7, 'Callisto', 5, 4820.60, 16.6900, true, true, 1610);
INSERT INTO public.moon VALUES (8, 'Mimas', 6, 396.40, 0.9400, false, true, 1789);
INSERT INTO public.moon VALUES (9, 'Enceladus', 6, 504.20, 1.3700, true, true, 1789);
INSERT INTO public.moon VALUES (10, 'Tethys', 6, 1062.20, 1.8900, false, true, 1684);
INSERT INTO public.moon VALUES (11, 'Dione', 6, 1122.80, 2.7400, false, true, 1684);
INSERT INTO public.moon VALUES (12, 'Rhea', 6, 1527.60, 4.5200, false, true, 1672);
INSERT INTO public.moon VALUES (13, 'Titan', 6, 5149.50, 15.9500, true, true, 1655);
INSERT INTO public.moon VALUES (14, 'Iapetus', 6, 1468.60, 79.3300, false, true, 1671);
INSERT INTO public.moon VALUES (15, 'Miranda', 7, 471.60, 1.4100, false, true, 1948);
INSERT INTO public.moon VALUES (16, 'Ariel', 7, 1157.80, 2.5200, false, true, 1851);
INSERT INTO public.moon VALUES (17, 'Umbriel', 7, 1169.40, 4.1400, false, true, 1851);
INSERT INTO public.moon VALUES (18, 'Titania', 7, 1576.80, 8.7100, false, true, 1787);
INSERT INTO public.moon VALUES (19, 'Oberon', 7, 1522.80, 13.4600, false, true, 1787);
INSERT INTO public.moon VALUES (20, 'Triton', 8, 2706.80, 5.8800, true, true, 1846);
INSERT INTO public.moon VALUES (21, 'Nereid', 8, 340.00, 360.1400, false, true, 1949);
INSERT INTO public.moon VALUES (22, 'Charon', 9, 1212.00, 6.3900, false, true, 1978);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 1, 'Terrestrial', false, false, 0.06, 88.00, 4879);
INSERT INTO public.planet VALUES (2, 'Venus', 1, 'Terrestrial', false, false, 0.82, 224.70, 12104);
INSERT INTO public.planet VALUES (3, 'Earth', 1, 'Terrestrial', false, true, 1.00, 365.25, 12742);
INSERT INTO public.planet VALUES (4, 'Mars', 1, 'Terrestrial', false, false, 0.11, 687.00, 6779);
INSERT INTO public.planet VALUES (5, 'Jupiter', 1, 'Gas Giant', true, false, 317.83, 4332.59, 139820);
INSERT INTO public.planet VALUES (6, 'Saturn', 1, 'Gas Giant', true, false, 95.16, 10759.22, 116460);
INSERT INTO public.planet VALUES (7, 'Uranus', 1, 'Ice Giant', true, false, 14.54, 30688.50, 50724);
INSERT INTO public.planet VALUES (8, 'Neptune', 1, 'Ice Giant', true, false, 17.15, 60182.00, 49244);
INSERT INTO public.planet VALUES (9, 'Proxima Centauri b', 6, 'Terrestrial', false, NULL, 1.27, 11.19, 14800);
INSERT INTO public.planet VALUES (10, 'Alpha Centauri Bb', 3, 'Terrestrial', false, NULL, 1.13, 3.24, 12000);
INSERT INTO public.planet VALUES (11, 'Vega b', 5, 'Gas Giant', false, false, 150.00, 2.43, 80000);
INSERT INTO public.planet VALUES (12, 'Sirius Planet X', 2, 'Ice Giant', true, false, 25.00, 500.00, 45000);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 1, 'G2V', 5778, 1.00, true, 1.00);
INSERT INTO public.star VALUES (2, 'Sirius', 1, 'A1V', 9940, 2.02, true, 25.40);
INSERT INTO public.star VALUES (3, 'Alpha Centauri A', 1, 'G2V', 5790, 1.10, true, 1.52);
INSERT INTO public.star VALUES (4, 'Betelgeuse', 1, 'M1I', 3500, 11.60, true, 126000.00);
INSERT INTO public.star VALUES (5, 'Vega', 1, 'A0V', 9602, 2.14, true, 40.12);
INSERT INTO public.star VALUES (6, 'Proxima Centauri', 1, 'M5V', 3042, 0.12, false, 0.00);


--
-- Name: asteroid_belt_asteroid_belt_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.asteroid_belt_asteroid_belt_id_seq', 3, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 22, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: asteroid_belt asteroid_belt_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid_belt
    ADD CONSTRAINT asteroid_belt_name_key UNIQUE (name);


--
-- Name: asteroid_belt asteroid_belt_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid_belt
    ADD CONSTRAINT asteroid_belt_pkey PRIMARY KEY (asteroid_belt_id);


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
-- Name: asteroid_belt asteroid_belt_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid_belt
    ADD CONSTRAINT asteroid_belt_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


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

