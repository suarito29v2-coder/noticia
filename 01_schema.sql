-- UTEQ Noticias | Esquema para un proyecto nuevo de Supabase.
BEGIN;

CREATE TABLE public.noticias (
    id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    categoria text NOT NULL,
    titular text NOT NULL,
    imagen_url text NOT NULL,
    fecha_publicacion date NOT NULL,
    enlace text NOT NULL UNIQUE
);

CREATE TABLE public.videos_youtube (
    id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    titulo text NOT NULL,
    imagen_url text NOT NULL,
    fecha_publicacion date NOT NULL,
    enlace text NOT NULL UNIQUE
);

CREATE TABLE public.revistas (
    id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    titulo text NOT NULL,
    imagen_url text NOT NULL,
    anio integer NOT NULL,
    mes integer NOT NULL,
    enlace text NOT NULL UNIQUE,
    CONSTRAINT revistas_mes_valido CHECK (mes BETWEEN 1 AND 12)
);

CREATE INDEX noticias_fecha_id_idx
    ON public.noticias (fecha_publicacion DESC, id DESC);

CREATE INDEX videos_youtube_fecha_id_idx
    ON public.videos_youtube (fecha_publicacion DESC, id DESC);

CREATE INDEX revistas_anio_mes_id_idx
    ON public.revistas (anio DESC, mes DESC, id DESC);

-- El segundo script concede la lectura pública una vez definidas las políticas.
ALTER TABLE public.noticias ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.videos_youtube ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.revistas ENABLE ROW LEVEL SECURITY;

COMMIT;
