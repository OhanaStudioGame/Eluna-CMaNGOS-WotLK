--[[
    wotlk_decouverte.lua - Script de teleportation Eluna sur CMaNGOS WotLK

    1) A la connexion : message de bienvenue avec les infos du core.
    2) Commande .wotlk         : liste des destinations du Norfendre.
       Commande .wotlk <numero>: teleportation vers la destination choisie.
       Commande .wotlk menu    : meme liste en menu gossip ouvert sur le joueur.

    Coordonnees reprises de la table game_tele de wotlk-db.
]]

local DESTINATIONS = {
    { nom = "Dalaran",                     map = 571, x = 5804.15, y = 624.771,  z = 647.767, o = 1.64     },
    { nom = "Toundra Boréenne",            map = 571, x = 3256.57, y = 5278.23,  z = 40.8046, o = 0.246367 },
    { nom = "Fjord Hurlant",               map = 571, x = 1902.15, y = -4883.91, z = 171.363, o = 3.11537  },
    { nom = "Désolation des dragons",      map = 571, x = 4103.36, y = 264.478,  z = 50.5019, o = 3.09349  },
    { nom = "Les Grisonnes",               map = 571, x = 4391.73, y = -3587.92, z = 238.531, o = 3.57526  },
    { nom = "Bassin de Sholazar",          map = 571, x = 5323,    y = 4942,     z = -133.5,  o = 2.17     },
    { nom = "Les pics Foudroyés",          map = 571, x = 7527.14, y = -1260.89, z = 919.049, o = 2.0696   },
    { nom = "Joug-d'hiver",                map = 571, x = 4760.7,  y = 2143.7,   z = 423,     o = 1.13     },
    { nom = "La Couronne de glace",        map = 571, x = 7253.64, y = 1644.78,  z = 433.68,  o = 4.83412  },
    { nom = "Tournoi d'argent",            map = 571, x = 8374.07, y = 794.042,  z = 547.921, o = 6.22349  },
    { nom = "Hurlevent",                   map = 0,   x = -8833.38, y = 628.628, z = 94.0066, o = 1.06535  },
    { nom = "Orgrimmar",                   map = 1,   x = 1629.36, y = -4373.39, z = 31.2564, o = 3.54839  },
}

local PREFIX   = "|cff00ccff[Eluna WotLK]|r "
local MENU_ID  = 90003  -- identifiant libre pour notre menu gossip joueur
local NPC_TEXT = 1      -- texte par defaut du core ("Bonjour $N")

local function OnLogin(event, player)
    player:SendBroadcastMessage(PREFIX .. "Bienvenue |cffffff00" .. player:GetName() .. "|r !")
    player:SendBroadcastMessage(PREFIX .. "Core : " .. GetCoreName() .. " " .. GetCoreVersion()
        .. " (extension " .. GetCoreExpansion() .. ")")
    player:SendBroadcastMessage(PREFIX .. "Tape |cffffff00.wotlk|r pour voyager en Norfendre.")
end

local function ListDestinations(player)
    player:SendBroadcastMessage(PREFIX .. "Destinations disponibles :")
    for i, d in ipairs(DESTINATIONS) do
        player:SendBroadcastMessage("   |cffffff00" .. i .. "|r - " .. d.nom)
    end
    player:SendBroadcastMessage(PREFIX .. "Exemple : |cffffff00.wotlk 1|r pour Dalaran, ou |cffffff00.wotlk menu|r pour le menu.")
end

local function TeleportTo(player, d)
    if player:IsInCombat() then
        player:SendBroadcastMessage(PREFIX .. "|cffff4040Impossible en combat.|r")
        return
    end
    player:SendBroadcastMessage(PREFIX .. "Direction |cffffff00" .. d.nom .. "|r !")
    player:Teleport(d.map, d.x, d.y, d.z, d.o)
end

local function ShowMenu(player)
    player:GossipClearMenu()
    for i, d in ipairs(DESTINATIONS) do
        player:GossipMenuAddItem(2, d.nom, 0, i)   -- icone 2 = taxi, intid = index de la destination
    end
    player:GossipMenuAddItem(0, "Fermer", 0, 0)
    player:GossipSendMenu(NPC_TEXT, player, MENU_ID) -- sender = le joueur lui-meme
end

local function OnGossipSelect(event, player, object, sender, intid, code)
    player:GossipComplete()
    local d = DESTINATIONS[intid]
    if d then TeleportTo(player, d) end
end

local function OnCommand(event, player, command)
    if not player then return end                 -- commande tapee dans la console : on ignore

    local cmd, arg = command:lower():match("^(%S+)%s*(.-)%s*$")
    if cmd ~= "wotlk" then return end               -- pas notre commande : on laisse le core la gerer

    if arg == "" then
        ListDestinations(player)
        return false                              -- false = commande traitee, le core ne l'affiche pas comme inconnue
    end

    if arg == "menu" then
        ShowMenu(player)
        return false
    end

    local d = DESTINATIONS[tonumber(arg)]
    if not d then
        player:SendBroadcastMessage(PREFIX .. "|cffff4040Numéro invalide.|r Tape .wotlk pour la liste.")
        return false
    end

    TeleportTo(player, d)
    return false
end

RegisterPlayerEvent(3,  OnLogin)    -- PLAYER_EVENT_ON_LOGIN
RegisterPlayerEvent(42, OnCommand)  -- PLAYER_EVENT_ON_COMMAND
RegisterPlayerGossipEvent(MENU_ID, 2, OnGossipSelect)  -- GOSSIP_EVENT_ON_SELECT (corrige dans NPCHandler.cpp)
