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

## Points à savoir / à finir plus tard

- **Steam** : l'intégration est visuelle uniquement (pas de vraie connexion à l'API
  Steam). L'emblème est un placeholder générique, à remplacer par le logo officiel
  pour la prod.
- **Deux héros** : la landing propose 2 variantes (bouton en haut à droite). À terme,
  choisir laquelle garder et supprimer l'autre.
- **Pas de backend** : les données (playlists, temps, classements) sont du contenu
  de démonstration en dur. Comptes, persistance et API viendront avec une vraie
  app (probablement React + backend) dans un second temps.

---

Maquettes source et brief de design : voir `../maquettes/`.
