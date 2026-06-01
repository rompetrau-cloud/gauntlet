// ============================================================
//  GAUNTLET — client Supabase partagé
//  Importé par toutes les pages qui parlent à la base de données.
// ============================================================
//
//  La clé "anon" est PUBLIQUE par design : elle vit côté navigateur et c'est normal.
//  Ce qui protège les données, ce n'est PAS le secret de la clé, c'est le RLS
//  (Row Level Security) défini côté base. Voir supabase/schema.sql.
//
//  ⚠️  Ne JAMAIS mettre ici la clé "service_role" (toute-puissante, à garder secrète).
//
//  Aucun build : on charge supabase-js directement depuis un CDN en module ES.

import { createClient } from 'https://esm.sh/@supabase/supabase-js@2'

// 👉 Remplace ces deux valeurs par celles de TON projet :
//    Supabase → Project Settings → API → "Project URL" et "anon public".
const SUPABASE_URL = 'https://REMPLACE-MOI.supabase.co'
const SUPABASE_ANON_KEY = 'REMPLACE-MOI'

export const supabase = createClient(SUPABASE_URL, SUPABASE_ANON_KEY)
