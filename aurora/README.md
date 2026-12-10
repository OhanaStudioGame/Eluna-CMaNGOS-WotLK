# Serveur WotLK — fichiers personnalisés (branche `aurora`)

## Mise à jour en une commande (Git Bash)

```
cd /c/Servers/Sources/CoreWowOhana/Eluna-CMaNGOS-WotLK
./aurora/update.sh            # récupère core + Eluna + wotlk-db, vérifie les révisions, pousse sur le fork
./aurora/update.sh --build    # idem + compile + installe dans C:\Servers\WotLK + recopie aurora/lua_scripts
```

Fermer `mangosd` et `realmd` avant `--build`.

## Contenu

- `update.sh` : script de mise à jour.
- `lua_scripts/extensions/ObjectVariables.ext` : version corrigée (ignore les objets déjà invalidés par CMaNGOS). Recopiée automatiquement par `--build`.
- `lua_scripts/wotlk_decouverte.lua` : script de découverte (`.wotlk`, `.wotlk <n>`, `.wotlk menu`).
- `sql/fix_db_revision_14106.sql` : réaligne `wotlkmangos` sur la révision du core quand wotlk-db est en avance (colonne `ImmunityFlags`).

## Mettre à jour la base monde

1. `./aurora/update.sh` et lire l'avertissement de révision.
2. Dans `wotlk-db` : `./InstallFullDB.sh`, option **2** (réinstalle uniquement `wotlkmangos`, comptes et personnages conservés).
3. Si `update.sh` indique que la base est en avance sur le core, appliquer le correctif adapté (le mot de passe est demandé) :
   ```
   "C:\Program Files\MariaDB 10.5\bin\mysql.exe" -u root -p -P 3309 wotlkmangos < aurora\sql\fix_db_revision_14106.sql
   ```
   À adapter si la révision en avance n'est plus la même.

Aucun mot de passe ni fichier `.conf` ne doit être commité dans ce dépôt.
