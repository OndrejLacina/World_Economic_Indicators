-- 1. Hlavní tabulka World Bank (Indikátory)
CREATE TABLE public.world_bank (
    country_name TEXT,
    country_code CHAR(3),
    region TEXT,
    income_group TEXT,
    year INT,
    birth_rate NUMERIC,
    death_rate NUMERIC,
    electric_consumption NUMERIC,
    gdp_usd NUMERIC,
    gdp_per_capita NUMERIC,
    internet_users_pct NUMERIC,
    infant_mortality NUMERIC,
    life_expectancy NUMERIC,
    population_density NUMERIC,
    unemployment_pct NUMERIC
);

-- 2. Vyčištěná tabulka HDI (z 1008 sloupců na 5!)
CREATE TABLE public.hdi (
    iso3 CHAR(3),
    country TEXT,
    indicator TEXT,
    year INT,
    value NUMERIC
);

--3. tabulka s indikátory
CREATE TABLE public.indicators_dictionary (
    source_table TEXT,
    field_code TEXT,
    description TEXT
);

-- 4. Tvorba Indexů (Rejstříků pro extrémně rychlé vyhledávání a spojování)
CREATE INDEX idx_world_bank_country ON public.world_bank (country_code);
CREATE INDEX idx_world_bank_year ON public.world_bank (year);

CREATE INDEX idx_hdi_country ON public.hdi (iso3);
CREATE INDEX idx_hdi_indicator ON public.hdi (indicator);
CREATE INDEX idx_hdi_year ON public.hdi (year);

CREATE INDEX idx_dict_code ON public.indicators_dictionary (field_code);

-- oprava VARCHAR(3) z první tabulky, country code tam bude delší
ALTER TABLE public.hdi ALTER COLUMN iso3 TYPE TEXT;