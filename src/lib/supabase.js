import { createClient } from "@supabase/supabase-js";

// Projeto Supabase "pais-de-prematuro" (separado dos outros projetos).
// A chave anon/publishable é pública por design: quem protege os dados são
// as políticas de Row Level Security em supabase/schema.sql.
const SUPABASE_URL = "https://ihzaiavoggicinrbipph.supabase.co";
const SUPABASE_ANON_KEY = "sb_publishable_dL9vJmiuij1qZMDiX7DoQg_CvDthgij";

export const ADMIN_EMAIL = "rlgomes92@gmail.com";

export const supabase =
  SUPABASE_URL && SUPABASE_ANON_KEY
    ? createClient(SUPABASE_URL, SUPABASE_ANON_KEY)
    : null;
