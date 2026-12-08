-- UTEQ Noticias | Acceso de solo lectura para los roles de la aplicación.
BEGIN;

ALTER TABLE public.noticias ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.videos_youtube ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.revistas ENABLE ROW LEVEL SECURITY;

REVOKE ALL PRIVILEGES ON TABLE
    public.noticias, public.videos_youtube, public.revistas
FROM PUBLIC, anon, authenticated;

REVOKE ALL PRIVILEGES ON SEQUENCE
    public.noticias_id_seq, public.videos_youtube_id_seq, public.revistas_id_seq
FROM PUBLIC, anon, authenticated;

GRANT USAGE ON SCHEMA public TO anon, authenticated;
GRANT SELECT ON TABLE public.noticias, public.videos_youtube, public.revistas
TO anon, authenticated;

DROP POLICY IF EXISTS lectura_publica ON public.noticias;
CREATE POLICY lectura_publica ON public.noticias
    FOR SELECT TO anon, authenticated USING (true);

DROP POLICY IF EXISTS lectura_publica ON public.videos_youtube;
CREATE POLICY lectura_publica ON public.videos_youtube
    FOR SELECT TO anon, authenticated USING (true);

DROP POLICY IF EXISTS lectura_publica ON public.revistas;
CREATE POLICY lectura_publica ON public.revistas
    FOR SELECT TO anon, authenticated USING (true);

COMMIT;
