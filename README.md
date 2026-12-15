# Tenyear

Le Tinder des maisons pour le week-end des 10 ans : pré-tri, swipe, duels et classement du groupe.

## Mise en route

1. **Supabase** : crée un projet gratuit sur supabase.com, ouvre *SQL Editor*, colle `supabase.sql` en remplaçant `CHANGE-MOI` par le code du groupe, puis *Run*.
2. **config.js** : renseigne l'URL du projet et la clé `anon` (*Project Settings > API*). Cette clé peut être publique : les votes ne sont lisibles et modifiables qu'avec le code du groupe.
3. **GitHub Pages** : *Settings > Pages*, source *Deploy from a branch*, branche `main`, dossier `/ (root)`. Le site est en ligne quelques minutes plus tard.
4. Partage le lien du site et le code du groupe sur Messenger.

## Bon à savoir

- Chacun se connecte avec son prénom et le code du groupe. Le même prénom retrouve les mêmes votes, sur n'importe quel appareil.
- Pour changer le code : `update app_config set v = 'NOUVEAU-CODE' where k = 'group_code';` dans le SQL Editor.
- Pour effacer les votes de quelqu'un : `delete from votes where id = 'prenom';`
- Les photos sont affichées depuis Airbnb et Abritel : si une annonce change, sa photo peut disparaître.
