// ============================================================
//  GAUNTLET — garde d'authentification (helpers partagés)
// ============================================================
//
//  Petites fonctions réutilisées par les pages pour gérer la session.
//  NOTE : à ce stade (M0), aucune page ne les appelle encore.
//  Le câblage réel de l'auth se fait au milestone M1b.

import { supabase } from './supabase.js'

// Renvoie la session Supabase courante, ou null si personne n'est connecté.
export async function getSession() {
  const { data: { session } } = await supabase.auth.getSession()
  return session
}

// À appeler en haut d'une page privée : si pas de session, redirige vers login.html.
// Renvoie la session si l'utilisateur est bien connecté.
export async function requireAuth() {
  const session = await getSession()
  if (!session) {
    window.location.href = 'login.html'
    return null
  }
  return session
}
