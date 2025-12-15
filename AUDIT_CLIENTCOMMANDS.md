## SECTION 1: COMMANDES IMPLÉMENTÉES (18)

### 1.1 Protocole & Session (2)
| Code | Nom complet | Ligne server.py | Description |
|------|-------------|-----------------|-------------|
| `pin` | Ping | 494, 1034 | Keepalive heartbeat |
| `vck` | Version Check | 503, 1042 | Vérification version client |

### 1.2 Authentification & Compte (5)
| Code | Nom complet | Ligne server.py | Description |
|------|-------------|-----------------|-------------|
| `lre` | Register | 514, 1052 | Enregistrement/Connexion utilisateur |
| `lli` | Login | 558, 1094 | Connexion simple |
| `lpn` | Set Player Name | 594, 1126 | Définir nom joueur |
| `lps` | Set Player Station Name | 609, 1139 | Définir nom station |
| `lpf` | Set Player Faction | 624, 1152 | Définir faction joueur |

### 1.3 Données Utilisateur (4)
| Code | Nom complet | Ligne server.py | Description |
|------|-------------|-----------------|-------------|
| `lsd` | Force Startup Data | 568, 1103 | Charger données initiales (trigger gbd) |
| `gpi` | Get Player Identity | 641, 1167 | Récupérer identité joueur |
| `gtm` | Get Time to Midnight | 664, 1188 | Secondes jusqu'à minuit UTC |
| `gsl` | Get Station List | 758, 1276 | Liste des stations du joueur |

### 1.4 Gestion de Station (2)
| Code | Nom complet | Ligne server.py | Description |
|------|-------------|-----------------|-------------|
| `jaa` | Join Station | 808, 1323 | Entrer dans une station |
| `grc` | Get Station Resources | 790, 1306 | Récupérer ressources station |

### 1.5 Édition d'Objets (2)
| Code | Nom complet | Ligne server.py | Description |
|------|-------------|-----------------|-------------|
| `emo` | Editor Move Object | 677, 1200 | Déplacer un objet dans la station |
| `ebu` | Buy Object | 706, 1228 | Acheter un objet/bâtiment |

### 1.6 Construction & Recherche (2)
| Code | Nom complet | Ligne server.py | Description |
|------|-------------|-----------------|-------------|
| `scl` | Show Construction List | 716, 1237 | Liste des constructions en cours |
| `sri` | Show Researched Items | 731, 1251 | Liste des recherches complétées |

### 1.7 Unités (1)
| Code | Nom complet | Ligne server.py | Description |
|------|-------------|-----------------|-------------|
| `sau` | Show All Units | 745, 1264 | Liste de toutes les unités |

---

## SECTION 2: COMMANDES MANQUANTES (139)

### 2.1 CRITIQUE - Gestion d'Objets & Station (13)
**Impact:** BLOQUANT pour gameplay de base

| Code | Nom complet | Constante AS3 (ligne) | Fonctionnalité |
|------|-------------|----------------------|----------------|
| `eup` | Upgrade Object | 90-92 | Améliorer un bâtiment |
| `edo` | Disassemble Object | 94-96 | Démolir un bâtiment |
| `fco` | Fast Complete Object | 98-100 | Complétion instantanée avec premium |
| `cop` | Cancel Object Progress | 102-104 | Annuler construction/upgrade |
| `reo` | Repair Object | 106-108 | Réparer un bâtiment endommagé |
| `ira` | Repair All | 110-112 | Réparer tous les bâtiments |
| `ebe` | Buy Expansion | 122-124 | Acheter expansion terrain |
| `gst` | Get Station | 74-76 | Récupérer données complètes station |
| `gpa` | Get Production Data | 82-84 | Récupérer données production |
| `laa` | Leave Station | 160-162 | Quitter une station |
| `gaa` | Get Stations | 168-170 | Liste stations zone galactique |
| `ssl` | Get Sector Station List | 172-174 | Liste stations d'un secteur |
| `sps` | Search Player Station | 176-178 | Rechercher station d'un joueur |

### 2.2 CRITIQUE - Construction (3)
**Impact:** BLOQUANT pour progression

| Code | Nom complet | Constante AS3 (ligne) | Fonctionnalité |
|------|-------------|----------------------|----------------|
| `ucs` | Unlock Construction Slot | 132-134 | Débloquer slot construction |
| `mci` | Move Construction Item | 136-138 | Réorganiser file construction |
| `goi` | Get Owner Info | 180-182 | Info propriétaire station |

### 2.3 CRITIQUE - Unités (4)
**Impact:** BLOQUANT pour combat

| Code | Nom complet | Constante AS3 (ligne) | Fonctionnalité |
|------|-------------|----------------------|----------------|
| `ucl` | Show Unit Construction List | 144-146 | Liste unités en construction |
| `suc` | Start Unit Construction | 148-150 | Démarrer construction unité |
| `fcu` | Fast Complete Unit | 152-154 | Complétion instantanée unité |
| `cuc` | Cancel Unit Construction | 156-158 | Annuler construction unité |

### 2.4 CRITIQUE - Recherche (4)
**Impact:** BLOQUANT pour progression technologique

| Code | Nom complet | Constante AS3 (ligne) | Fonctionnalité |
|------|-------------|----------------------|----------------|
| `srs` | Start Research | 188-190 | Démarrer une recherche |
| `fcr` | Fast Complete Research | 192-194 | Complétion instantanée recherche |
| `crs` | Cancel Research | 196-198 | Annuler recherche en cours |
| `srp` | Show Research Progress | 200-202 | Progression recherche actuelle |

### 2.5 CRITIQUE - Système de Combat (21)
**Impact:** BLOQUANT pour PvE/PvP

| Code | Nom complet | Constante AS3 (ligne) | Fonctionnalité |
|------|-------------|----------------------|----------------|
| `bst` | Battle Start | 264-266 | Démarrer une bataille |
| `plu` | Place Units | 230-232 | Placer unités avant combat |
| `buw` | Battle Use Weapon | 234-236 | Utiliser arme défensive |
| `ubu` | Update Battle Unit | 238-240 | Mettre à jour unité en combat |
| `bca` | Battle Cancel | 268-270 | Annuler attaque |
| `bsc` | Battle Continue | 276-278 | Continuer bataille (vague suivante) |

**Commandes S2C (Server to Client uniquement):**
| Code | Nom complet | Constante AS3 (ligne) | Fonctionnalité |
|------|-------------|----------------------|----------------|
| `bud` | Battle Unit Destination | 242 | Destination unité |
| `bus` | Battle Unit Speed | 244 | Vitesse unité |
| `bfi` | Battle Fire | 246 | Tir projectile |
| `bhp` | Battle HP | 248 | Points de vie |
| `bxp` | Battle XP | 250 | XP gagné |
| `brs` | Battle Resource | 252 | Ressources gagnées |
| `brh` | Battle Honor | 254 | Honneur gagné |
| `bsd` | Battle Splash Damage | 256 | Dégâts de zone |
| `bbu` | Battle Buff | 258 | Buff appliqué |
| `bdi` | Battle Drop Item | 260 | Item lâché |
| `bac` | Battle Actions | 262 | Actions combat |
| `blo` | Battle Log | 272 | Log de bataille |
| `bsu` | Battle Speedup | 274 | Accélération combat |
| `ben` | Battle End | 280 | Fin de bataille |
| `bwe` | Battle Wave End | 282 | Fin de vague |

### 2.6 HAUTE PRIORITÉ - Modules & Équipement (7)
**Impact:** Limitation gameplay avancé

| Code | Nom complet | Constante AS3 (ligne) | Fonctionnalité |
|------|-------------|----------------------|----------------|
| `sbm` | Show Bought Modules | 206-208 | Liste modules achetés |
| `bmo` | Buy Module | 210-212 | Acheter module vaisseau |
| `bdw` | Buy Defense Weapon | 214-216 | Acheter arme défensive |
| `bpb` | Buy Player Booster | 218-220 | Acheter booster joueur |
| `bii` | Buy Inventory Item | 222-224 | Acheter item inventaire |
| `spb` | Show Player Booster | 226-228 | Afficher boosters actifs |
| `ams` | Ammo Show | 642-644 | Afficher munitions |

### 2.7 HAUTE PRIORITÉ - Munitions (4)
**Impact:** Limitation système de combat

| Code | Nom complet | Constante AS3 (ligne) | Fonctionnalité |
|------|-------------|----------------------|----------------|
| `amb` | Ammo Buy | 646-648 | Acheter munitions |
| `amr` | Ammo Auto Reload | 650-652 | Rechargement auto |
| `amt` | Ammo Select | 654-656 | Sélectionner munitions |

### 2.8 HAUTE PRIORITÉ - Quêtes (10)
**Impact:** Pas de système de progression guidée

| Code | Nom complet | Constante AS3 (ligne) | Fonctionnalité |
|------|-------------|----------------------|----------------|
| `qus` | Show Quests | 320-322 | Afficher quêtes disponibles |
| `qac` | Quest Accomplished | 316-318 | Marquer quête accomplie |
| `qsp` | Quest Spend | 312-314 | Dépenser récompense quête |
| `qss` | Show Startup Quests | 324-326 | Quêtes de démarrage |
| `qrc` | Quest Reward Confirmed | 336-338 | Confirmer récompense |
| `qa` | Quest Activate | 340-342 | Activer une quête |

**Commandes S2C uniquement:**
| Code | Nom complet | Constante AS3 (ligne) | Fonctionnalité |
|------|-------------|----------------------|----------------|
| `qup` | Quest Progress | 328 | Progression quête |
| `qun` | Quest Running New | 330 | Nouvelle quête active |
| `qan` | Quest To Activate New | 332 | Nouvelle quête à activer |
| `qud` | Quest Done | 334 | Quête terminée |

### 2.9 HAUTE PRIORITÉ - Messages (6)
**Impact:** Pas de communication entre joueurs

| Code | Nom complet | Constante AS3 (ligne) | Fonctionnalité |
|------|-------------|----------------------|----------------|
| `sne` | Show Messages | 284-286 | Afficher boîte de réception |
| `smg` | Send Message | 288-290 | Envoyer message |
| `rms` | Read Message | 292-294 | Lire message |
| `dms` | Delete Message | 298-300 | Supprimer message |
| `ipl` | Ignore Player | 302-304 | Ignorer un joueur |
| `ili` | Ignore List | 306-308 | Liste joueurs ignorés |

**Commandes S2C uniquement:**
| Code | Nom complet | Constante AS3 (ligne) | Fonctionnalité |
|------|-------------|----------------------|----------------|
| `rams` | Read Alliance Message | 296 | Lire message alliance |
| `nmn` | New Message Notification | 310 | Notification nouveau message |

### 2.10 MOYENNE PRIORITÉ - Alliance (47)
**Impact:** Pas de système social/guildes

#### Gestion Alliance de Base (9)
| Code | Nom complet | Constante AS3 (ligne) | Fonctionnalité |
|------|-------------|----------------------|----------------|
| `alf` | Alliance Found | 346-348 | Créer une alliance |
| `acn` | Alliance Change Name | 354-356 | Changer nom alliance |
| `acd` | Alliance Change Description | 358-360 | Changer description |
| `aca` | Alliance Change Announcement | 350-352 | Changer annonce |
| `aoi` | Alliance Own Info | 430-432 | Info propre alliance |
| `aei` | Alliance External Info | 402-404 | Info alliance externe |
| `acr` | Alliance Change Accept Request | 450-452 | Changer politique recrutement |

#### Membres Alliance (12)
| Code | Nom complet | Constante AS3 (ligne) | Fonctionnalité |
|------|-------------|----------------------|----------------|
| `aim` | Alliance Invite Member | 362-364 | Inviter membre |
| `alm` | Alliance Leave Member | 366-368 | Quitter alliance |
| `akm` | Alliance Kick Member | 370-372 | Expulser membre |
| `aps` | Alliance Membership Request Sent | 374-376 | Envoyer candidature |
| `apd` | Alliance Membership Request Declined | 378-380 | Refuser candidature |
| `apa` | Alliance Membership Request Accepted | 382-384 | Accepter candidature |
| `aml` | Alliance List Members | 386-388 | Liste membres |
| `aia` | Alliance Invitation Accepted | 434-436 | Accepter invitation |
| `aid` | Alliance Invitation Declined | 458-460 | Refuser invitation |
| `amc` | Alliance Member Status Change | 444-446 | Changer statut membre |

#### Ressources & Économie Alliance (2)
| Code | Nom complet | Constante AS3 (ligne) | Fonctionnalité |
|------|-------------|----------------------|----------------|
| `ard` | Alliance Resource Donation | 390-392 | Faire don ressources |
| `afi` | Alliance Effect Increase | 394-396 | Augmenter effet alliance |

#### Communication Alliance (4)
| Code | Nom complet | Constante AS3 (ligne) | Fonctionnalité |
|------|-------------|----------------------|----------------|
| `amm` | Alliance Mass Mailing | 398-400 | Envoi message masse |
| `acx` | Alliance List Chat History | 420-422 | Historique chat |
| `asc` | Alliance Send Chat Message | 424-426 | Envoyer message chat |

#### Diplomatie Alliance (2)
| Code | Nom complet | Constante AS3 (ligne) | Fonctionnalité |
|------|-------------|----------------------|----------------|
| `asd` | Alliance Status Diplomacy | 406-408 | Statut diplomatique |
| `ada` | Alliance Diplomacy Accept | 410-412 | Accepter relation diplo |

#### Historique Alliance (1)
| Code | Nom complet | Constante AS3 (ligne) | Fonctionnalité |
|------|-------------|----------------------|----------------|
| `alc` | Alliance List Chronic | 414-416 | Historique alliance |

**Commandes S2C uniquement Alliance (17):**
| Code | Nom complet | Constante AS3 (ligne) | Fonctionnalité |
|------|-------------|----------------------|----------------|
| `ari` | Alliance Resource Info | 438 | Info ressources alliance |
| `amba` | Alliance Member Added | 440 | Membre ajouté |
| `ambr` | Alliance Member Removed | 442 | Membre retiré |
| `amp` | Alliance Member Position Changed | 448 | Position membre changée |
| `arc` | Alliance Accept Request Changed | 454 | Politique recrutement changée |
| `ami` | Alliance Member Info Update | 456 | Mise à jour info membre |
| `ahc` | Alliance Honor Changed | 462 | Honneur alliance changé |
| `ama` | Alliance Medal Count Alteration | 464 | Médailles alliance modifiées |
| `axc` | Alliance XP Changed | 466 | XP alliance modifiée |
| `alcn` | Alliance Chronic Entry | 418 | Entrée historique |
| `agc` | Alliance Get Chat Message | 428 | Recevoir message chat |

### 2.11 MOYENNE PRIORITÉ - Classements (6)
**Impact:** Pas de compétition/leaderboards

| Code | Nom complet | Constante AS3 (ligne) | Fonctionnalité |
|------|-------------|----------------------|----------------|
| `rxp` | Ranking Player | 468-470 | Classement joueurs |
| `ral` | Ranking Alliance | 472-474 | Classement alliances |
| `hrp` | Honor Cycle Player Ranking | 476-478 | Classement honneur joueur |
| `hra` | Honor Cycle Alliance Ranking | 480-482 | Classement honneur alliance |
| `hop` | Honor Own Player Info | 610-612 | Info honneur propre joueur |
| `hcr` | Honor Cycle Rest Time | 614-616 | Temps restant cycle honneur |

### 2.12 MOYENNE PRIORITÉ - Système Honneur (4)
**Impact:** Limitation système de récompenses

| Code | Nom complet | Constante AS3 (ligne) | Fonctionnalité |
|------|-------------|----------------------|----------------|
| `hcf` | Honor Cycle Finished | 618-620 | Cycle honneur terminé |
| `pal` | Honor Player Alltime Leaderboard | 622-624 | Classement joueur all-time |
| `pol` | Honor Player Oneweek Leaderboard | 626-628 | Classement joueur semaine |
| `aal` | Honor Alliance Alltime Leaderboard | 630-632 | Classement alliance all-time |

### 2.13 BASSE PRIORITÉ - Compte & Paramètres (5)
**Impact:** Fonctionnalités secondaires

| Code | Nom complet | Constante AS3 (ligne) | Fonctionnalité |
|------|-------------|----------------------|----------------|
| `lca` | Create Avatar | 6-8 | Créer avatar |
| `lgs` | Login Social | 28 | Connexion sociale (FB, etc.) |
| `lcp` | Change Password | 32-34 | Changer mot de passe |
| `clg` | Change Language | 36 | Changer langue |
| `cfn` | Change Faction | 504-506 | Changer faction |

### 2.14 BASSE PRIORITÉ - Tutorial (2)
**Impact:** Limitation onboarding nouveaux joueurs

| Code | Nom complet | Constante AS3 (ligne) | Fonctionnalité |
|------|-------------|----------------------|----------------|
| `tsd` | Tutorial Step Done | 484 | Marquer étape tutorial complétée |

**Commandes S2C uniquement:**
| Code | Nom complet | Constante AS3 (ligne) | Fonctionnalité |
|------|-------------|----------------------|----------------|
| `tcs` | Tutorial Current Step | 486 | Étape tutorial actuelle |
| `tgw` | Tutorial Get Reward | 488 | Récupérer récompense tutorial |

### 2.15 BASSE PRIORITÉ - Portails & Warps (2)
**Impact:** Fonctionnalité spéciale

| Code | Nom complet | Constante AS3 (ligne) | Fonctionnalité |
|------|-------------|----------------------|----------------|
| `pwd` | Portal Warp Data | 496-498 | Données portail |
| `pwl` | Portal Warp Loading | 500-502 | Chargement portail |

### 2.16 BASSE PRIORITÉ - Station Name & Autres (2)
**Impact:** Fonctionnalités cosmétiques

| Code | Nom complet | Constante AS3 (ligne) | Fonctionnalité |
|------|-------------|----------------------|----------------|
| `cbn` | Change Base Name | 508-510 | Changer nom base |
| `csr` | Get Player Station Repair Times | 512-514 | Temps réparation station |

### 2.17 BASSE PRIORITÉ - Envoi Ressources (2)
**Impact:** Fonctionnalité commerce joueurs

| Code | Nom complet | Constante AS3 (ligne) | Fonctionnalité |
|------|-------------|----------------------|----------------|
| `spr` | Send Resources | 516-518 | Envoyer ressources |

**Commandes S2C uniquement:**
| Code | Nom complet | Constante AS3 (ligne) | Fonctionnalité |
|------|-------------|----------------------|----------------|
| `rrms` | Read Resource Message | 520 | Lire message ressources |

### 2.18 BASSE PRIORITÉ - Spaceport (3)
**Impact:** Fonctionnalité transport

| Code | Nom complet | Constante AS3 (ligne) | Fonctionnalité |
|------|-------------|----------------------|----------------|
| `spc` | Spaceport Instant Cooldown | 522-524 | Cooldown instantané spaceport |
| `spp` | List Spaceports | 526-528 | Liste spaceports |
| `spt` | Get Stations For Player | 530-532 | Stations d'un joueur |

### 2.19 BASSE PRIORITÉ - Events In-Game (5)
**Impact:** Événements spéciaux

| Code | Nom complet | Constante AS3 (ligne) | Fonctionnalité |
|------|-------------|----------------------|----------------|
| `iep` | In-Game Event Progress | 538-540 | Progression événement |
| `iewc` | In-Game Event Wrecked Carrier Confirm | 544-546 | Confirmer carrier détruit |

**Commandes S2C uniquement:**
| Code | Nom complet | Constante AS3 (ligne) | Fonctionnalité |
|------|-------------|----------------------|----------------|
| `ief` | In-Game Event Finished | 534 | Événement terminé |
| `ies` | In-Game Event Started | 536 | Événement démarré |
| `iew` | In-Game Event Wrecked Carrier | 542 | Carrier détruit |

### 2.20 BASSE PRIORITÉ - Récompenses Temps en Ligne (3)
**Impact:** Système de rétention

| Code | Nom complet | Constante AS3 (ligne) | Fonctionnalité |
|------|-------------|----------------------|----------------|
| `ord` | Online Time Reward Data | 550-552 | Données récompenses temps ligne |
| `orp` | Online Time Reward Pickup | 556-558 | Récupérer récompense |

**Commandes S2C uniquement:**
| Code | Nom complet | Constante AS3 (ligne) | Fonctionnalité |
|------|-------------|----------------------|----------------|
| `orr` | Online Time Reward Ready | 554 | Récompense prête |

### 2.21 BASSE PRIORITÉ - Inventaire Global (6)
**Impact:** Gestion inventaire multi-station

| Code | Nom complet | Constante AS3 (ligne) | Fonctionnalité |
|------|-------------|----------------------|----------------|
| `gig` | Global Inventory Get | 560-562 | Récupérer inventaire global |
| `gib` | Global Inventory Buy Slot | 564-566 | Acheter slot inventaire |
| `giu` | Global Inventory Use Item | 568-570 | Utiliser item |
| `gid` | Global Inventory Delete Item | 572-574 | Supprimer item |
| `gip` | Global Inventory Place Deco | 576-578 | Placer décoration |
| `gis` | Global Inventory Store Building | 580-582 | Stocker bâtiment |

### 2.22 BASSE PRIORITÉ - Configuration & Features (3)
**Impact:** Gestion features A/B testing

| Code | Nom complet | Constante AS3 (ligne) | Fonctionnalité |
|------|-------------|----------------------|----------------|
| `cfl` | Get Config Features / Config Features List | 584-586 | Liste features config |
| `fsh` | Feature Show | 588-590 | Afficher feature |

**Commandes S2C uniquement:**
| Code | Nom complet | Constante AS3 (ligne) | Fonctionnalité |
|------|-------------|----------------------|----------------|
| `fhi` | Feature Hide | 592 | Cacher feature |

### 2.23 BASSE PRIORITÉ - Packs & Check-In (5)
**Impact:** Monétisation

| Code | Nom complet | Constante AS3 (ligne) | Fonctionnalité |
|------|-------------|----------------------|----------------|
| `stb` | Starter Packet Buy | 594-596 | Acheter pack démarrage |
| `cis` | Check-In Show | 598-600 | Afficher système check-in |
| `cih` | Check-In Check-In | 602-604 | Effectuer check-in |
| `cic` | Check-In Collect | 606-608 | Collecter récompense check-in |

### 2.24 BASSE PRIORITÉ - Honor Leaderboards (2)
**Impact:** Classements honneur

| Code | Nom complet | Constante AS3 (ligne) | Fonctionnalité |
|------|-------------|----------------------|----------------|
| `aol` | Honor Alliance Oneweek Leaderboard | 634-636 | Classement alliance semaine |
| `hpc` | Honor Past Cycles | 638-640 | Cycles honneur passés |

### 2.25 BASSE PRIORITÉ - Debug & Maintenance (2)
**Impact:** Outils développement

| Code | Nom complet | Constante AS3 (ligne) | Fonctionnalité |
|------|-------------|----------------------|----------------|
| `che` | Cheat | 490 | Commandes triche |
| `brp` | Bug Report | 492-494 | Rapport bug |

### 2.26 Commandes S2C Uniquement (12)
**Pas d'implémentation requise côté serveur (envoi automatique)**

| Code | Nom complet | Constante AS3 (ligne) | Fonctionnalité |
|------|-------------|----------------------|----------------|
| `ssd` | Server Shutdown | 38 | Notification arrêt serveur |
| `ggc` | Get Game Constants | 40 | Constantes jeu |
| `ach` | Cash Hash | 46 | Hash premium currency |
| `rcl` | Reload Clients | 48 | Recharger clients |
| `lec` | Email Confirmed | 50 | Email confirmé |
| `lib` | Login Bonus | 52 | Bonus connexion |
| `gcu` | Get Currency | 54 | Devise joueur (envoyé via gbd) |
| `gxp` | Get XP | 56 | XP joueur (envoyé via gbd) |
| `glu` | Level Up | 58 | Montée niveau |
| `gbd` | Get Basic Data | 60 | Données de base (envoyé après lsd) |
| `ego` | Get Object | 114 | Récupérer objet |
| `fwo` | Finish Waiting Object | 116 | Finir objet en attente |