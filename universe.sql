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
    name character varying(60) NOT NULL,
    galaxy_id integer NOT NULL,
    galaxy_type character varying(60) NOT NULL,
    approximate_number_of_stars_it_holds_in_millions numeric(9,3),
    size character varying(30)
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_stars; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy_stars (
    name character varying(60) NOT NULL,
    galaxy_stars_id integer NOT NULL,
    is_this_a_row text NOT NULL,
    int_placeholder integer
);


ALTER TABLE public.galaxy_stars OWNER TO freecodecamp;

--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    name character varying(60) NOT NULL,
    moon_id integer NOT NULL,
    is_it_pretty text NOT NULL,
    planet_id integer,
    is_it_round text
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    name character varying(60) NOT NULL,
    planet_id integer NOT NULL,
    local_in_our_galaxy boolean,
    distance_between_nearest_planet text NOT NULL,
    star_id integer
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    name character varying(60) NOT NULL,
    star_id integer NOT NULL,
    local_in_our_galaxy boolean,
    galaxy_id integer,
    aproximate_number_of_earths_that_fit_within integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES ('Andromeris', 1, 'Spiral', 900000.000, 'Big');
INSERT INTO public.galaxy VALUES ('Valoria', 2, 'Elliptical', 700000.000, 'Big');
INSERT INTO public.galaxy VALUES ('Cygnara', 3, 'Barred Spiral', 810000.000, 'Big');
INSERT INTO public.galaxy VALUES ('Helion Drift', 4, 'Irregular', 87000.000, 'Big');
INSERT INTO public.galaxy VALUES ('Oris Prime', 5, 'Lenticular', 815000.000, 'Big');
INSERT INTO public.galaxy VALUES ('Galacticus', 6, 'Absurd', 99999.000, 'Big');


--
-- Data for Name: galaxy_stars; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy_stars VALUES ('FillerRowOne', 1, 'Yes', NULL);
INSERT INTO public.galaxy_stars VALUES ('FillerRowTwo', 2, 'No', NULL);
INSERT INTO public.galaxy_stars VALUES ('FillerRowTHREE', 3, 'Maybe', NULL);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES ('Lunara', 1, 'yes', 1, 'no');
INSERT INTO public.moon VALUES ('Crestfall', 2, 'yes', 1, 'yes');
INSERT INTO public.moon VALUES ('Veros', 3, 'yes', 1, 'yes');
INSERT INTO public.moon VALUES ('Taldrin', 4, 'yes', 1, 'yes');
INSERT INTO public.moon VALUES ('Gravik', 5, 'yes', 1, 'yes');
INSERT INTO public.moon VALUES ('Sornis', 6, 'yes', 1, 'yes');
INSERT INTO public.moon VALUES ('Pallax', 7, 'yes', 1, 'yes');
INSERT INTO public.moon VALUES ('Rendra', 8, 'yes', 2, 'yes');
INSERT INTO public.moon VALUES ('Cyrren', 9, 'yes', 3, 'yes');
INSERT INTO public.moon VALUES ('Ostrel', 10, 'yes', 4, 'yes');
INSERT INTO public.moon VALUES ('Vornax', 11, 'yes', 5, 'yes');
INSERT INTO public.moon VALUES ('Keltri', 12, 'yes', 6, 'yes');
INSERT INTO public.moon VALUES ('Sylendria', 13, 'yes', 7, 'yes');
INSERT INTO public.moon VALUES ('Frodo', 14, 'yes', 8, 'yes');
INSERT INTO public.moon VALUES ('Xoris', 15, 'yes', 9, 'yes');
INSERT INTO public.moon VALUES ('Tysis', 16, 'yes', 10, 'yes');
INSERT INTO public.moon VALUES ('Dracovich', 17, 'yes', 11, 'yes');
INSERT INTO public.moon VALUES ('Spoon', 18, 'yes', 12, 'yes');
INSERT INTO public.moon VALUES ('Door', 19, 'yes', 12, 'yes');
INSERT INTO public.moon VALUES ('Sure', 20, 'yes', 12, 'yes');


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES ('Aurelia', 1, true, 'Far', 1);
INSERT INTO public.planet VALUES ('Vernyx', 2, true, 'Far', 1);
INSERT INTO public.planet VALUES ('Dravion', 3, false, 'Far', 2);
INSERT INTO public.planet VALUES ('Helionis', 4, false, 'Far', 2);
INSERT INTO public.planet VALUES ('Cygria', 5, true, 'Far', 3);
INSERT INTO public.planet VALUES ('Orynth', 6, true, 'Far', 3);
INSERT INTO public.planet VALUES ('Selantis', 7, false, 'Far', 4);
INSERT INTO public.planet VALUES ('Torvax', 8, true, 'Far', 4);
INSERT INTO public.planet VALUES ('Valion', 9, true, 'Far', 5);
INSERT INTO public.planet VALUES ('Hadrin', 10, true, 'Far', 5);
INSERT INTO public.planet VALUES ('Mirastra', 11, true, 'Far', 6);
INSERT INTO public.planet VALUES ('Quelmar', 12, false, 'Far', 6);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES ('Solara', 1, true, 1, 1300000);
INSERT INTO public.star VALUES ('Vastor', 2, false, 2, 1430000);
INSERT INTO public.star VALUES ('Redenfall', 3, false, 3, 1120000);
INSERT INTO public.star VALUES ('Elyndar', 4, false, 4, 870000);
INSERT INTO public.star VALUES ('Kavoris Blue', 5, false, 5, 980000);
INSERT INTO public.star VALUES ('Tarnix', 6, false, 6, 50000);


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
-- Name: galaxy_stars galaxy_stars_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_stars
    ADD CONSTRAINT galaxy_stars_name_key UNIQUE (name);


--
-- Name: galaxy_stars galaxy_stars_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_stars
    ADD CONSTRAINT galaxy_stars_pkey PRIMARY KEY (galaxy_stars_id);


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

