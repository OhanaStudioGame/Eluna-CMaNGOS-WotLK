#!/usr/bin/env bash
# =============================================================================
#  update.sh - Mise a jour d'un serveur Eluna CMaNGOS (TBC ou Vanilla)
#
#  Usage (Git Bash, depuis n'importe ou) :
#     ./aurora/update.sh            -> recupere les mises a jour (core + base)
#     ./aurora/update.sh --build    -> idem + compile + installe + recopie
#                                      les scripts Lua personnalises
#
#  Le script :
#    1. verifie qu'il n'y a pas de modifications non commitees
#    2. fusionne upstream/master (Eluna-Ports) dans la branche aurora
#    3. met a jour le sous-module Eluna
#    4. met a jour la base (tbc-db ou classic-db)
#    5. compare la revision attendue par le core avec celle de la base
#    6. pousse la branche aurora sur ton fork
#    7. (--build) compile, installe, recopie aurora/lua_scripts
# =============================================================================

set -u

CMAKE="/c/Program Files/Microsoft Visual Studio/2022/Community/Common7/IDE/CommonExtensions/Microsoft/CMake/CMake/bin/cmake.exe"
BRANCH="aurora"
BUILD=0
[ "${1:-}" = "--build" ] && BUILD=1

# --- couleurs ----------------------------------------------------------------
R=$'\e[31m'; G=$'\e[32m'; Y=$'\e[33m'; C=$'\e[36m'; N=$'\e[0m'
step() { echo; echo "${C}==> $*${N}"; }
ok()   { echo "${G}    OK : $*${N}"; }
warn() { echo "${Y}    ATTENTION : $*${N}"; }
die()  { echo "${R}    ERREUR : $*${N}"; exit 1; }

# --- se placer a la racine de la source --------------------------------------
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT" || die "impossible d'aller dans $ROOT"

if   [ -d tbc-db ];     then DB=tbc-db;     NAME="TBC"
elif [ -d classic-db ]; then DB=classic-db; NAME="Vanilla"
elif [ -d wotlk-db ];   then DB=wotlk-db;   NAME="WotLK"
else die "ni tbc-db, ni classic-db, ni wotlk-db trouve dans $ROOT"; fi

echo "${C}Mise a jour du serveur ${NAME} (${ROOT})${N}"

# --- 1. etat du depot --------------------------------------------------------
step "Verification du depot"
git rev-parse --is-inside-work-tree >/dev/null 2>&1 || die "$ROOT n'est pas un depot git"
git remote get-url upstream >/dev/null 2>&1 || die "remote 'upstream' absent"
git remote get-url origin   >/dev/null 2>&1 || die "remote 'origin' absent"

if [ -n "$(git status --porcelain --untracked-files=no)" ]; then
    git status --short --untracked-files=no
    die "modifications non commitees : commite-les ou annule-les avant la mise a jour"
fi

CUR="$(git rev-parse --abbrev-ref HEAD)"
if [ "$CUR" != "$BRANCH" ]; then
    git checkout "$BRANCH" || die "impossible de passer sur la branche $BRANCH"
fi
ok "branche $BRANCH, aucune modification en cours"

# --- 2. fusion upstream ------------------------------------------------------
step "Recuperation des mises a jour d'Eluna-Ports"
git fetch upstream || die "git fetch upstream a echoue"
NEW=$(git rev-list --count "HEAD..upstream/master")
if [ "$NEW" -eq 0 ]; then
    ok "deja a jour"
else
    echo "    $NEW nouveau(x) commit(s) :"
    git log --oneline --no-decorate "HEAD..upstream/master" | head -20 | sed 's/^/      /'
    if ! git merge --no-edit upstream/master; then
        echo
        echo "${R}    Conflit pendant la fusion. Fichiers concernes :${N}"
        git diff --name-only --diff-filter=U | sed 's/^/      /'
        git merge --abort
        die "fusion annulee, rien n'a ete modifie. Resous ces conflits a la main (git merge upstream/master)."
    fi
    ok "fusion terminee"
fi

# --- 3. sous-module Eluna ----------------------------------------------------
step "Mise a jour du sous-module Eluna"
git submodule update --init --recursive || die "mise a jour du sous-module echouee"
ok "Eluna a jour ($(git -C src/game/LuaEngine rev-parse --short HEAD))"

# --- 4. base de donnees ------------------------------------------------------
step "Mise a jour de $DB"
if git -C "$DB" pull --ff-only; then
    ok "$DB a jour"
else
    warn "$DB n'a pas pu etre mis a jour (modifications locales ?)"
fi

# --- 5. comparaison des revisions --------------------------------------------
step "Comparaison des revisions de la base monde"
CORE_REV=$(grep REVISION_DB_MANGOS src/shared/revision_sql.h | grep -oE 'required_[sz]?[0-9]+' | head -1)
CORE_NUM=$(echo "$CORE_REV" | grep -oE '[0-9]+')
DB_REV=$( { grep -rhoE 'required_[sz]?[0-9]+' "$DB/Updates" 2>/dev/null
            grep -hoE 'required_[sz]?[0-9]+' "$DB"/Full_DB/*.sql 2>/dev/null; } \
          | grep -oE '[0-9]+' | sort -n | tail -1)
echo "    Core attend : ${CORE_REV:-?}"
echo "    Base fournit jusqu'a : ${DB_REV:-?}"
if [ -z "$CORE_NUM" ] || [ -z "$DB_REV" ]; then
    warn "impossible de determiner les revisions, verifie a la main"
elif [ "$DB_REV" -gt "$CORE_NUM" ]; then
    warn "la base est EN AVANCE sur le core ($DB_REV > $CORE_NUM)."
    warn "Avant d'appliquer les mises a jour de la base, verifie les fichiers de $DB/Updates"
    warn "qui contiennent une revision > $CORE_NUM (meme cas que ImmunityFlags)."
elif [ "$DB_REV" -lt "$CORE_NUM" ]; then
    warn "le core est EN AVANCE sur la base ($CORE_NUM > $DB_REV) : attends la mise a jour de $DB."
else
    ok "core et base alignes"
fi

# --- 6. push -----------------------------------------------------------------
step "Envoi sur ton fork"
if git push origin "$BRANCH"; then ok "branche $BRANCH poussee"; else warn "push echoue (a refaire plus tard)"; fi

# --- 7. compilation optionnelle ----------------------------------------------
if [ "$BUILD" -eq 1 ]; then
    [ -x "$CMAKE" ] || die "CMake introuvable : $CMAKE"
    [ -f build/CMakeCache.txt ] || die "dossier build non configure"
    PREFIX=$(grep '^CMAKE_INSTALL_PREFIX:' build/CMakeCache.txt | cut -d= -f2-)
    PREFIX_UNIX=$(cygpath -u "$PREFIX" 2>/dev/null || echo "$PREFIX")

    if tasklist 2>/dev/null | grep -qiE '^(mangosd|realmd)\.exe'; then
        die "mangosd ou realmd tourne encore : ferme-les avant de compiler"
    fi

    step "Compilation (Release)"
    "$CMAKE" --build build --config Release -j || die "compilation echouee"
    ok "compilation terminee"

    step "Installation dans $PREFIX"
    "$CMAKE" --install build --config Release >/dev/null || die "installation echouee"
    ok "installation terminee"

    if [ -d aurora/lua_scripts ]; then
        step "Recopie des scripts Lua personnalises"
        cp -r aurora/lua_scripts/. "$PREFIX_UNIX/lua_scripts/" || die "copie des scripts echouee"
        ( cd aurora/lua_scripts && find . -type f | sed 's|^\./|      |' )
        ok "scripts recopies"
    fi
fi

echo
echo "${G}Termine.${N}"
[ "$BUILD" -eq 0 ] && echo "Pour compiler et installer : ./aurora/update.sh --build"
echo "Base de donnees : voir aurora/README.md (reinstallation de la base monde + correctifs)."
