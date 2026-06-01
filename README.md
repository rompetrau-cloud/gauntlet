# Gauntlet — Site (V1 statique)

Première version du site web Gauntlet, implémentée à partir des maquettes Claude Design.
Site statique pur (HTML / CSS / JavaScript), sans build ni installation.

## Lancer le site

Double-clique simplement sur `index.html` (il s'ouvre dans ton navigateur).

Astuce : pour un rendu plus proche d'un vrai serveur (utile plus tard), tu peux
servir le dossier avec une extension comme « Live Server » dans VS Code, ou
n'importe quel petit serveur statique. Mais ce n'est pas nécessaire pour cette V1.

## Structure

```
site/
├── index.html         # Landing (accueil) — point d'entrée
├── dashboard.html     # Mes playlists
├── create.html        # Création de playlist (drag & drop)
├── run.html           # Vue Run (chrono + Victoire / Défaite)
├── leaderboard.html   # Classement / comparaison des temps
├── profile.html       # Profil + intégration Steam
└── assets/
    ├── gauntlet.css   # Design system partagé (couleurs, nav, boutons, cartes…)
    └── covers.css     # Pochettes de jeux abstraites en CSS (aucune image copyright)
```

Toutes les pages partagent les deux feuilles de style dans `assets/`. Le reste
(styles spécifiques à une page + interactions JS) est en ligne dans chaque fichier
HTML, pour rester simple à lire.

## Les 6 écrans

| Page | Contenu |
|------|---------|
| **index** (Landing) | Hero plein écran avec bascule **Hero A / Hero B** (deux directions), règle en 3 étapes, aperçu leaderboard |
| **dashboard** | Grille de playlists avec statut (en run / terminé / brouillon), meilleur temps |
| **create** | Titre, bibliothèque de jeux, liste réordonnable en **drag & drop**, aperçu de la montée verticale |
| **run** | Chrono qui tourne, échelle verticale, boutons **Victoire / Défaite** fonctionnels |
| **leaderboard** | Podium top 3 + table classée |
| **profile** | Stats perso + bouton **Connecter mon compte Steam** et état connecté |

## Direction artistique

- Dark mode profond, néon **cyan** primaire / **violet-magenta** secondaire
- Logo en police pixel-arcade (Press Start 2P), titres Space Grotesk, texte Manrope,
  chronos en JetBrains Mono
- Pochettes de jeux générées en CSS pur (formes géométriques), donc aucune image
  sous copyright

## Ce qui marche déjà (interactif)

- Bascule Hero A / Hero B sur la landing (mémorisée via localStorage)
- Vue Run : chronomètre, Victoire / Défaite qui font monter / descendre dans l'échelle,
  journal des événements, pause
- Création : réorganisation des jeux en drag & drop

## Backend Supabase (en cours de branchement)

Le site passe progressivement de statique à vraie application via **Supabase** (base de données + auth).
Voir le plan complet dans `../PLAN-MVP.md`.

- `assets/supabase.js` : client Supabase partagé. **Renseigne-y ton `SUPABASE_URL` et ta clé
  `anon public`** (Supabase → Project Settings → API). La clé anon est publique par design, ce sont
  les règles **RLS** côté base qui protègent les données. Ne jamais mettre la clé `service_role` ici.
- `assets/auth-guard.js` : helpers `getSession()` et `requireAuth()` (pas encore appelés, câblage au M1b).
- `supabase/schema.sql` : le schéma de la base (tables + RLS + jeux de départ), à coller dans le
  SQL Editor de Supabase.

**Important :** avec Supabase et les modules JavaScript, il faut servir le site via un serveur local
(**Live Server** dans VS Code, ou `npx serve`). En ouvrant les fichiers en `file://`, ça ne marchera pas.

## Points à savoir / à finir plus tard

- **Steam** : l'intégration est visuelle uniquement (pas de vraie connexion à l'API
  Steam). L'emblème est un placeholder générique, à remplacer par le logo officiel
  pour la prod.
- **Deux héros** : la landing propose 2 variantes (bouton en haut à droite). À terme,
  choisir laquelle garder et supprimer l'autre.
- **Données en dur (en cours de migration)** : playlists, temps et classements affichés sont encore
  du contenu de démonstration codé dans le HTML. Ils basculent vers Supabase au fil des milestones
  (comptes + playlists d'abord, run et leaderboard ensuite). Choix de stack : on garde le site
  statique + Supabase, pas de framework ni de build.

---

Maquettes source et brief de design : voir `../maquettes/`.
