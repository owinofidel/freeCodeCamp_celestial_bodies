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
-- Name: constallation; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.constallation (
    constallation_id integer NOT NULL,
    name character varying(20) NOT NULL,
    abbreviation character varying(3) NOT NULL,
    quadrant character varying(2) NOT NULL,
    visible_season character varying(10)
);


ALTER TABLE public.constallation OWNER TO freecodecamp;

--
-- Name: constallation_constallation_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.constallation_constallation_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.constallation_constallation_id_seq OWNER TO freecodecamp;

--
-- Name: constallation_constallation_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.constallation_constallation_id_seq OWNED BY public.constallation.constallation_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(20) NOT NULL,
    size integer,
    time_to_orbit integer,
    description text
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
    diameter integer,
    distance_from_planet numeric(5,3),
    planet_id integer,
    time_around_planet numeric(10,2)
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_monn_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_monn_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_monn_id_seq OWNER TO freecodecamp;

--
-- Name: moon_monn_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_monn_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(20) NOT NULL,
    inhabittable boolean NOT NULL,
    population integer,
    no_of_water_bodies integer,
    time_around_sun numeric(5,2),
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
    temp integer,
    always_visible boolean NOT NULL,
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
-- Name: constallation constallation_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.constallation ALTER COLUMN constallation_id SET DEFAULT nextval('public.constallation_constallation_id_seq'::regclass);


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_monn_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: constallation; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.constallation VALUES (1, 'Orion', 'Ori', 'NQ', 'Winter');
INSERT INTO public.constallation VALUES (2, 'Ursa Major', 'UMa', 'NQ', 'All Year');
INSERT INTO public.constallation VALUES (3, 'Crux', 'Cru', 'SQ', 'Spring');
INSERT INTO public.constallation VALUES (4, 'Cassiopeia', 'Cas', 'NQ', 'Autumn');
INSERT INTO public.constallation VALUES (5, 'Centaurus', 'Cen', 'SQ', 'Summer');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 100000, 230, 'Home to Earth and roughly 400 billion stars.');
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 220000, 250, 'The largest galaxy in our local cluster.');
INSERT INTO public.galaxy VALUES (3, 'Sombrero', 50000, 180, 'Known for its unusually bright nucleus and dust lane.');
INSERT INTO public.galaxy VALUES (4, 'Triangulum', 60000, 200, 'A spiral galaxy and the third-largest in our Local Group.');
INSERT INTO public.galaxy VALUES (5, 'Whirlpool', 76000, 190, 'Famous for its well-defined spiral structure.');
INSERT INTO public.galaxy VALUES (6, 'Black Eye', 52000, 210, 'Has a dark band of dust blocking its bright center.');
INSERT INTO public.galaxy VALUES (7, 'Centaurus A', 60000, 150, 'A prominent lenticular galaxy with a massive black hole.');
INSERT INTO public.galaxy VALUES (8, 'Bodes', 94000, 160, 'A grand design spiral galaxy in Ursa Major.');
INSERT INTO public.galaxy VALUES (9, 'Cartwheel', 150000, 400, 'Formed by a high-speed collision between two galaxies.');
INSERT INTO public.galaxy VALUES (10, 'Cigar Galaxy', 37000, 120, 'Known for its high rate of star formation.');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'The Moon', 3474, 0.384, 1, 27.32);
INSERT INTO public.moon VALUES (2, 'Phobos', 22, 0.009, 2, 0.32);
INSERT INTO public.moon VALUES (3, 'Deimos', 12, 0.023, 2, 1.26);
INSERT INTO public.moon VALUES (4, 'Io', 3642, 0.421, 5, 1.77);
INSERT INTO public.moon VALUES (5, 'Europa', 3121, 0.670, 5, 3.55);
INSERT INTO public.moon VALUES (6, 'Ganymede', 5262, 1.070, 5, 7.15);
INSERT INTO public.moon VALUES (7, 'Callisto', 4820, 1.882, 5, 16.69);
INSERT INTO public.moon VALUES (8, 'Mimas', 396, 0.185, 6, 0.94);
INSERT INTO public.moon VALUES (9, 'Enceladus', 504, 0.238, 6, 1.37);
INSERT INTO public.moon VALUES (10, 'Tethys', 1062, 0.294, 6, 1.89);
INSERT INTO public.moon VALUES (11, 'Dione', 1122, 0.377, 6, 2.74);
INSERT INTO public.moon VALUES (12, 'Rhea', 1527, 0.527, 6, 4.52);
INSERT INTO public.moon VALUES (13, 'Titan', 5149, 1.221, 6, 15.95);
INSERT INTO public.moon VALUES (14, 'Iapetus', 1468, 3.560, 6, 79.32);
INSERT INTO public.moon VALUES (15, 'Miranda', 471, 0.129, 7, 1.41);
INSERT INTO public.moon VALUES (16, 'Ariel', 1157, 0.191, 7, 2.52);
INSERT INTO public.moon VALUES (17, 'Umbriel', 1169, 0.266, 7, 4.14);
INSERT INTO public.moon VALUES (18, 'Titania', 1577, 0.435, 7, 8.71);
INSERT INTO public.moon VALUES (19, 'Oberon', 1522, 0.583, 7, 13.46);
INSERT INTO public.moon VALUES (20, 'Triton', 2706, 0.354, 8, 5.87);
INSERT INTO public.moon VALUES (21, 'Nereid', 340, 5.513, 8, 360.13);
INSERT INTO public.moon VALUES (22, 'Charon', 1212, 0.019, 9, 6.38);
INSERT INTO public.moon VALUES (23, 'Nix', 49, 0.048, 9, 24.85);
INSERT INTO public.moon VALUES (24, 'Hydra', 51, 0.064, 9, 38.20);
INSERT INTO public.moon VALUES (25, 'Arrakis-I', 150, 0.200, 11, 20.50);
INSERT INTO public.moon VALUES (26, 'Arrakis-II', 90, 0.450, 11, 45.10);
INSERT INTO public.moon VALUES (27, 'Endor Moon', 4900, 0.380, 18, 25.00);
INSERT INTO public.moon VALUES (28, 'Forest Moon', 3200, 0.250, 18, 12.40);
INSERT INTO public.moon VALUES (29, 'Kamino-Alpha', 800, 0.110, 17, 5.20);
INSERT INTO public.moon VALUES (30, 'Kamino-Beta', 450, 0.150, 17, 8.90);
INSERT INTO public.moon VALUES (31, 'Bespin-Prime', 1200, 0.900, 19, 150.00);
INSERT INTO public.moon VALUES (32, 'Scarif-A', 500, 0.050, 20, 2.10);
INSERT INTO public.moon VALUES (33, 'Scarif-B', 300, 0.080, 20, 4.30);
INSERT INTO public.moon VALUES (34, 'Tatoo-I', 210, 0.120, 13, 18.00);
INSERT INTO public.moon VALUES (35, 'Tatoo-II', 180, 0.220, 13, 32.00);
INSERT INTO public.moon VALUES (36, 'Mustafar-A', 600, 0.040, 16, 1.10);
INSERT INTO public.moon VALUES (37, 'Dagobah-Minor', 300, 0.280, 15, 22.45);
INSERT INTO public.moon VALUES (38, 'Coruscant-1', 1100, 0.400, 14, 28.00);
INSERT INTO public.moon VALUES (39, 'Coruscant-2', 900, 0.550, 14, 45.00);
INSERT INTO public.moon VALUES (40, 'Coruscant-3', 400, 0.700, 14, 90.00);
INSERT INTO public.moon VALUES (41, 'Coruscant-4', 200, 0.950, 14, 120.00);
INSERT INTO public.moon VALUES (42, 'Kepler-Moon', 1400, 0.330, 7, 26.00);
INSERT INTO public.moon VALUES (43, 'Proxima-M1', 50, 0.015, 6, 0.50);
INSERT INTO public.moon VALUES (44, 'Gliese-Luna', 2200, 0.410, 7, 30.00);
INSERT INTO public.moon VALUES (45, 'Osiris-Shadow', 10, 0.005, 8, 0.10);
INSERT INTO public.moon VALUES (46, 'Bodes-Moon', 1300, 0.600, 10, 50.00);
INSERT INTO public.moon VALUES (47, 'Cartwheel-Sat', 5000, 1.500, 11, 200.00);
INSERT INTO public.moon VALUES (48, 'Cigar-Small', 50, 0.020, 12, 0.80);
INSERT INTO public.moon VALUES (49, 'Black-Eye-1', 900, 0.440, 6, 31.00);
INSERT INTO public.moon VALUES (50, 'Whirlpool-A', 1100, 0.520, 5, 40.00);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Earth', true, 8000, 5, 1.00, 1);
INSERT INTO public.planet VALUES (2, 'Mars', false, 0, 0, 1.88, 1);
INSERT INTO public.planet VALUES (3, 'Venus', false, 0, 0, 0.62, 1);
INSERT INTO public.planet VALUES (4, 'Mercury', false, 0, 0, 0.24, 1);
INSERT INTO public.planet VALUES (5, 'Jupiter', false, 0, 0, 11.86, 1);
INSERT INTO public.planet VALUES (6, 'Saturn', false, 0, 0, 29.45, 1);
INSERT INTO public.planet VALUES (7, 'Kepler-186f', true, 0, 12, 0.35, 2);
INSERT INTO public.planet VALUES (8, 'Proxima B', true, 0, 3, 0.03, 3);
INSERT INTO public.planet VALUES (9, 'Gliese 581g', true, 0, 8, 0.10, 4);
INSERT INTO public.planet VALUES (10, 'Osiris', false, 0, 0, 0.01, 5);
INSERT INTO public.planet VALUES (11, 'Magrathea', true, 500, 15, 1.37, 7);
INSERT INTO public.planet VALUES (12, 'Arrakis', true, 1500, 1, 1.10, 8);
INSERT INTO public.planet VALUES (13, 'Hoth', true, 50, 0, 1.50, 9);
INSERT INTO public.planet VALUES (14, 'Tatooine', true, 200, 0, 0.83, 10);
INSERT INTO public.planet VALUES (15, 'Coruscant', true, 1000000, 2, 1.01, 1);
INSERT INTO public.planet VALUES (16, 'Dagobah', true, 1, 50, 0.93, 2);
INSERT INTO public.planet VALUES (17, 'Mustafar', false, 10, 0, 1.13, 3);
INSERT INTO public.planet VALUES (18, 'Kamino', true, 5000, 1, 1.27, 4);
INSERT INTO public.planet VALUES (19, 'Endor', true, 800, 20, 1.10, 5);
INSERT INTO public.planet VALUES (20, 'Bespin', false, 6, 0, 14.00, 6);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sirius', 1, 9940, true, 1);
INSERT INTO public.star VALUES (2, 'Canopus', 71, 7350, false, 1);
INSERT INTO public.star VALUES (3, 'Rigil Kentaurus', 1, 5790, true, 1);
INSERT INTO public.star VALUES (4, 'Arcturus', 25, 4286, true, 1);
INSERT INTO public.star VALUES (5, 'Vega', 2, 9602, true, 1);
INSERT INTO public.star VALUES (6, 'Capella', 12, 4970, true, 1);
INSERT INTO public.star VALUES (7, 'Rigel', 78, 12100, false, 1);
INSERT INTO public.star VALUES (8, 'Procyon', 2, 6530, true, 1);
INSERT INTO public.star VALUES (9, 'Achernar', 7, 15000, false, 1);
INSERT INTO public.star VALUES (10, 'Betelgeuse', 887, 3500, true, 1);
INSERT INTO public.star VALUES (11, 'Hadar', 9, 23200, false, 1);
INSERT INTO public.star VALUES (12, 'Altair', 1, 7550, true, 1);
INSERT INTO public.star VALUES (13, 'Acrux', 8, 24000, false, 1);
INSERT INTO public.star VALUES (14, 'Aldebaran', 44, 3910, true, 1);
INSERT INTO public.star VALUES (15, 'Antares', 680, 3400, false, 1);
INSERT INTO public.star VALUES (16, 'Spica', 7, 22400, true, 1);
INSERT INTO public.star VALUES (17, 'Pollux', 9, 4660, true, 1);
INSERT INTO public.star VALUES (18, 'Fomalhaut', 2, 8590, true, 1);
INSERT INTO public.star VALUES (19, 'Deneb', 203, 8525, true, 1);
INSERT INTO public.star VALUES (20, 'Mimosa', 8, 27000, false, 1);
INSERT INTO public.star VALUES (21, 'Regulus', 3, 12460, true, 1);
INSERT INTO public.star VALUES (22, 'Adhara', 14, 22200, false, 1);
INSERT INTO public.star VALUES (23, 'Castor', 2, 9300, true, 1);
INSERT INTO public.star VALUES (24, 'Gacrux', 84, 3400, false, 1);
INSERT INTO public.star VALUES (25, 'Shaula', 9, 25000, false, 1);
INSERT INTO public.star VALUES (26, 'Alnilam', 42, 27500, true, 1);
INSERT INTO public.star VALUES (27, 'Elnath', 4, 13600, true, 1);
INSERT INTO public.star VALUES (28, 'Alnair', 3, 13900, false, 1);
INSERT INTO public.star VALUES (29, 'Alnitak', 20, 29500, true, 1);
INSERT INTO public.star VALUES (30, 'Alioth', 4, 9020, true, 1);


--
-- Name: constallation_constallation_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.constallation_constallation_id_seq', 5, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 1, false);


--
-- Name: moon_monn_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_monn_id_seq', 50, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 20, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 30, true);


--
-- Name: constallation constallation_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.constallation
    ADD CONSTRAINT constallation_name_key UNIQUE (name);


--
-- Name: constallation constallation_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.constallation
    ADD CONSTRAINT constallation_pkey PRIMARY KEY (constallation_id);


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

