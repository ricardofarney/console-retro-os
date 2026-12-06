# Traduções de jogos (PT-BR)

Patches de tradução feitos por fãs brasileiros, baixados do acervo do romhackers.org
e aplicados no PC sobre as ROMs do cartão original. **O jogo original continua no
console**; a versão traduzida aparece ao lado, com "[PT-BR]" no nome.

Aprovado pelo dono do aparelho em 06/12/2026: só traduções cujo CRC da ROM bate
exatamente com o jogo que temos, sem o Tekken 2. As ROMs não vão para o GitHub.

## Como foi feito

1. `ferramentas/jogos/extrair-traducoes.py` extrai os pacotes com o `tar` do Windows (zip, 7z e rar).
2. `ferramentas/jogos/aplicar-traducoes.py` aplica IPS, UPS e BPS. IPS não traz CRC, então o script
   decide sozinho se o patch espera cabeçalho (512 bytes no SNES, 16 no NES) pelo alinhamento dos registros
   e confirma, quando o pacote traz mais de um arquivo, que os dois dão o mesmo resultado.
3. Pacotes com várias versões (bônus, paleta, nomes americanos/japoneses) usam a escolha da tabela
   `PREFERIDO` do script; o Lunar (Game Gear) aplica dois patches em sequência, como manda o LEIA-ME.

Resultado: **510 jogos traduzidos** (109 confirmados por dois patches ou por CRC, 33 escolhidos à mão, 367 com um patch só e alinhamento claro, 1 em sequência).

## Jogos traduzidos

### Super Nintendo (147)

| Jogo | Tradução (autores) |
|---|---|
| 3 Ninjas Kick Back (USA) | 3 Ninjas Kick Back (Dimble e Deda22) |
| 7th Saga, The (USA) | The 7th Saga (Bocafig Translations) |
| ActRaiser (USA) | ActRaiser (BlackThorne) |
| Addams Family, The - Pugsley's Scavenger Hunt (USA) | The Addams Family - Pugsley's Scavenger Hunt (JCN Traduções) |
| Aero Fighters (USA) | Aero Fighters (ripman) |
| Aladdin (USA) | Aladdin (FTR Gamer and Tutors) |
| Alien vs Predator (USA) | Alien vs. Predator (GTP) |
| Animaniacs (USA) | Animaniacs (Emuroms Translations) |
| Arcana (USA) | Arcana (Hexagon) |
| Battle Master - Kyuukyoku no Senshi-tachi (Japan) | Battle Master - Kyuukyoku no Senshitachi (FTR Gamer and Tutors) |
| Battle Soccer - Field no Hasha (Japan) | Battle Soccer - Field no Hasha (Trans-Center) |
| Battletoads in Battlemaniacs (USA) | Battletoads in Battlemaniacs (CBT) |
| Battletoads-Double Dragon (USA) | Battletoads & Double Dragon - The Ultimate Team (BR Games) |
| Biker Mice from Mars (USA) | Biker Mice From Mars (Tradu-Roms e Central Games) |
| Blackthorne (USA) | Blackthorne (IPS-HP) |
| Blues Brothers, The (USA) | The Blues Brothers (ripman) |
| Bobby's World (USA) (Proto) | Bobby's World (Emunow) |
| Bonkers (USA) | Bonkers (ripman) |
| Brain Lord (USA) | Brain Lord (CBT) |
| Brainies, The (USA) | The Brainies (ripman) |
| Brandish (USA) | Brandish (Hexagon) |
| Breath of Fire (USA) | Breath of Fire (Hexagon) |
| Breath of Fire II (USA) | Breath of Fire II (Hexagon e Trans-Center) |
| Bubsy II (USA) | Bubsy II (ripman) |
| Bubsy in - Claws Encounters of the Furred Kind (USA) | Bubsy in - Claws Encounters of the Furred Kind (ripman) |
| Bugs Bunny - Rabbit Rampage (USA) | Bugs Bunny - Rabbit Rampage (ripman) |
| Captain America and the Avengers (USA) | Captain America and The Avengers (Tradu Games BR) |
| Captain Commando (USA) | Captain Commando (BR Games) |
| Captain Tsubasa V - Hasha no Shougou Campione (Japan) | Captain Tsubasa V - Hasha no Shougou Campione (OJ_Abreu) |
| Castlevania - Dracula X (USA) | Castlevania - Dracula X (FTR Gamer and Tutors) |
| Choplifter III (Europe) | Choplifter III (Fábio Pavan) |
| Chrono Trigger (USA) | Chrono Trigger (IPS Center) |
| Cliffhanger (USA) | Cliffhanger (ripman) |
| Clock Tower (Japan) | Clock Tower (Denver) |
| Combatribes, The (USA) | The Combatribes (ripman) |
| Contra III - The Alien Wars (USA) | Contra III - The Alien Wars (ripman) |
| Cool Spot (USA) | Cool Spot (Rangel Oblivion) |
| Cybernator (USA) | Cybernator (Fábio Pavan) |
| Daffy Duck - The Marvin Missions (USA) | Daffy Duck - The Marvin Missions (Emuroms Translations) |
| Daze Before Christmas (Europe) | Daze Before Christmas (Masters Games) |
| Death and Return of Superman, The (USA) (Rev 1) | The Death and Return of Superman (ripman) |
| Demolition Man (USA) | Demolition Man (Makinadomal94) |
| Demon's Crest (USA) | Demon's Crest (Hexagon) |
| Donald Duck no Mahou no Boushi (Japan) | Donald Duck no Mahou no Boushi (FTR Gamer and Tutors) |
| Donkey Kong Country 2 - Diddy's Kong Quest (USA) (En,Fr) (Rev 1) | Donkey Kong Country 2 - Diddy's Kong Quest (FURT) |
| Dragon - The Bruce Lee Story (USA) | Dragon - The Bruce Lee Story (Gilvan666) |
| Dragon Ball Z - Super Saiya Densetsu (Japan) (Rev 1) | Dragon Ball Z - Super Saiya Densetsu (Bocafig Translations) |
| Dragon Ball Z - Ultime Menace (France) | Dragon Ball Z - Ultime Menace (Sonic_Spin Translations) |
| Dragon Quest I & II (Japan) | Dragon Quest I & II (Evilteam Traduções e RPGOne) |
| E.V.O. - Search for Eden (USA) | E.V.O. - Search for Eden (PO.B.R.E.) |
| EarthBound (USA) | Earthbound (Earthbound Brasil) |
| Earthworm Jim 2 (USA) | Earthworm Jim 2 (ripman) |
| Final Fantasy II (USA) (Rev 1) | Final Fantasy II (Hexagon) |
| Final Fantasy III (USA) (Rev 1) | Final Fantasy III (GTP) |
| Final Fantasy V (Japan) | Final Fantasy V (CBT) |
| Final Fight (USA) | Final Fight (IPS-HP) |
| Final Fight 2 (USA) | Final Fight 2 (Tradu-GameX) |
| Final Fight 3 (USA) | Final Fight 3 (ripman) |
| Final Fight Guy (USA) | Final Fight Guy (IPS Point) |
| Firepower 2000 (USA) | Firepower 2000 (ripman) |
| Ganpuru - Gunman's Proof (Japan) | Gunman's Proof (E2P Traduções) |
| Goof Troop (USA) | Goof Troop (Tradu-Roms) |
| GP-1 - Part II (USA) | GP-1 Part II (Jamis) |
| Gradius III (USA) | Gradius III (smartcelo3) |
| Great Circus Mystery Starring Mickey & Minnie, The (USA) | The Great Circus Mystery Starring Mickey & Minnie (Fox Roms) |
| Hameln no Violin Hiki (Japan) | Hamelin no Violin Hiki (Hexagon) |
| Harley's Humongous Adventure (USA) | Harley's Humongous Adventure (ripman) |
| Harvest Moon (USA) | Harvest Moon (Hexagon) |
| Hyper V-Ball (USA) | Hyper V-Ball (Falsa CBT) |
| Illusion of Gaia (USA) | Illusion of Gaia (Hyllian) |
| Inazuma Serve da! Super Beach Volley (Japan) (En) | Inazuma Serve da!! Super Beach Volley (Thirteen Traduções) |
| Inindo - Way of the Ninja (USA) | Inindo - Way of the Ninja (Elveskz) |
| J.R.R. Tolkien's The Lord of the Rings - Volume One (Europe) | The Lord of the Rings - Volume 1 (HexaBrasil) |
| Jetsons, The - Invasion of the Planet Pirates (USA) | The Jetsons - Invasion of the Planet Pirates (ripman) |
| Joe & Mac 2 - Lost in the Tropics (USA) | Joe & Mac 2 - Lost in the Tropics (DarkLink e denim) |
| Kendo Rage (USA) | Kendo Rage (Tradu-GameX) |
| King of Dragons (USA) | The King of Dragons (ripman) |
| Knights of the Round (USA) | Knights of the Round (Monkey's Traduções) |
| Lamborghini American Challenge (USA) | Lamborghini - American Challenge (Cater) |
| Legend (USA) | Legend (ripman) |
| Legend of Zelda, The - A Link to the Past (USA) | The Legend of Zelda - A Link to the Past (Hyrule Legends, Trans-Center e Monkey's Traduções) |
| Lion King, The (USA) | The Lion King (Tradu-Roms) |
| Looney Tunes B-Ball (USA) | Looney Tunes B-Ball (ripman) |
| Lost Vikings 2 (USA) | The Lost Vikings II (Fox Roms) |
| Lost Vikings, The (USA) | The Lost Vikings (Fox Roms) |
| Lufia & the Fortress of Doom (USA) | Lufia & The Fortress of Doom (FUT) |
| Marvel Super Heroes in War of the Gems (USA) | Marvel Super Heroes - War of the Gems (Emuroms) |
| Mask, The (USA) | The Mask (ripman) |
| Mega Man 7 (USA) | Mega Man VII (Trans-Center e Monkey's Traduções) |
| Mega Man X (USA) (Rev 1) | Mega Man X (Brazillian Warriors) |
| Mega Man X2 (USA) | Mega Man X 2 (E2P Traduções) |
| Mega Man X3 (USA) | Mega Man X 3 (Tradu-Roms) |
| Mickey Mania - The Timeless Adventures of Mickey Mouse (USA) | Mickey Mania - The Timeless Adventures of Mickey Mouse (Alessandro) |
| Mickey to Donald - Magical Adventure 3 (Japan) | Mickey to Donald - Magical Adventure 3 (Games Live) |
| Monstania (Japan) | Monstania (Hexagon) |
| Mortal Kombat 3 (USA) | Mortal Kombat 3 (Rangel Oblivion) |
| Mortal Kombat II (USA) (Rev 1) | Mortal Kombat II (ripman) |
| Ninja Gaiden Trilogy (USA) | Ninja Gaiden Trilogy (BR Games) |
| Ogre Battle - The March of the Black Queen (USA) | Ogre Battle - The March of the Black Queen (Astato) |
| Panic in Nakayoshi World (Japan) | Panic in Nakayoshi World (Bocafig Translations) |
| Paperboy 2 (USA) | Paperboy 2 (ripman) |
| Parodius (Europe) | Parodius - Non-Sense Fantasy (FTR Gamer and Tutors) |
| Popeye - Ijiwaru Majo Sea Hag no Maki (Japan) | Popeye - Ijiwaru Majo Sea Hag no Maki (ripman) |
| Prince of Persia (USA) | Prince of Persia (Mattos) |
| Ranma 1-2 - Akanekodan Teki Hihou (Japan) | Ranma Nibunnoichi - Aka Neko Dan Teki Hihou (Hexagon) |
| Rock N' Roll Racing (USA) | Rock N' Roll Racing (Brazilian Warriors) |
| Rockman & Forte (Japan) | Rockman & Forte (Trans-Center e Monkey's Traduções) |
| Rushing Beat (Japan) | Rushing Beat (ripman) |
| Seiken Densetsu 3 (Japan) | Seiken Densetsu 3 (Hexagon) |
| Shadowrun (USA) | Shadowrun (DougRPG) |
| Shin Kidou Senki Gundam W - Endless Duel (Japan) | Shin Kidou Senki Gundam Wing - Endless Duel (E2P Traduções) |
| Sid Meier's Civilization (USA) | Civilization (BlackThorne) |
| Side Pocket (USA) | Side Pocket (ripman) |
| SimCity (USA) | Sim City (Brazilian Warriors) |
| Skyblazer (USA) | Skyblazer (Chicoso) |
| Soldiers of Fortune (USA) | Soldiers of Fortune (Tradu-GameX) |
| Sparkster (USA) | Sparkster (ripman) |
| Spider-Man - X-Men - Arcade's Revenge (USA) | Arcade's Revenge (Falsa CBT) |
| Street Fighter II (USA) | Street Fighter II - The World Warrior (Guto Traduções) |
| Street Racer (USA) | Street Racer (ripman) |
| Super Castlevania IV (USA) | Super Castlevania IV (GTP) |
| Super Mario Kart (USA) | Super Mario Kart (FTR Gamer and Tutors) |
| Super Mario World (USA) | Super Mario World (BR Traduções) |
| Super Metroid (Japan, USA) (En,Ja) | Super Metroid (denim e spyblack) |
| Super Soccer (USA) | Super Soccer (Bruno B. Furlan) |
| Tales of Phantasia (Japan) | Tales of Phantasia (Emuroms) |
| Tecmo Secret of the Stars (USA) | Secret of the Stars (Bocafig Translations) |
| Teenage Mutant Ninja Turtles - Tournament Fighters (USA) | Teenage Mutant Ninja Turtles - Tournament Fighters (ripman) |
| Teenage Mutant Ninja Turtles IV - Turtles in Time (USA) | Teenage Mutant Ninja Turtles IV - Turtles in Time (ripman) |
| Timecop (USA) | Time Cop (ripman) |
| Timeslip (USA) | Time Slip (ripman) |
| Todd McFarlane's Spawn - The Video Game (USA) | Spawn (Trans-Center) |
| Tom and Jerry (USA) | Tom & Jerry (ripman) |
| Top Gear (USA) | Top Gear (TraduWorld) |
| Top Gear 2 (USA) | Top Gear 2 (versão americana) (Medieval) |
| Top Gear 3000 (USA) | Top Gear 3000 (ripman) |
| Top Racer (Japan) (En) | Top Racer (Tradu-Roms) |
| True Lies (USA) | True Lies (IPS Point) |
| U.N. Squadron (USA) | U.N. Squadron (MIB) |
| Ultimate Mortal Kombat 3 (USA) | Ultimate Mortal Kombat 3 (ripman) |
| Venom - Spider-Man - Separation Anxiety (USA) | Separation Anxiety (Thirteen Traduções) |
| Warlock (USA) | Warlock (Eder Pezão) |
| Wolfchild (USA) | Wolfchild (ripman) |
| X-Men - Mutant Apocalypse (USA) | X-Men - Mutant Apocalypse (BR Games) |
| Romancing SaGa 3 (J) (V1.0) [T+Eng.35_Dragonsoft] | Romancing SaGa 3 (hakerdaniel) |
| Sailor Moon R (J) [T+Eng1.00_FuSoYa] | Bishoujo Senshi Sailor Moon R (Central MIB) |
| Wonder Project J - Kikai no Shounen Pino (J) [T+Eng1.04_WakdHacks] | Wonder Project J - Kikai no Shounen Pino (Trans-Center) |

### NES / Famicom (118)

| Jogo | Tradução (autores) |
|---|---|
| 8 Eyes (USA) | 8 Eye's (Andyriddler) |
| Adventures of Lolo 3 (USA) | Adventures of Lolo 3 (Games Live) |
| Akumajou Densetsu (Japan) | Akumajou Densetsu (PO.B.R.E.) |
| Armadillo (Japan) | Armadillo (Mr.Magoo) |
| Batman - Return of the Joker (USA) | Batman - Return of the Joker (PO.B.R.E.) |
| Batman - The Video Game (USA) | Batman - The Video Game (PO.B.R.E.) |
| Battletoads (USA) | Battletoads (PO.B.R.E.) |
| Bionic Commando (USA) | Bionic Commando '99 by Chris Covell (Mr.Magoo) |
| Bomberman (USA) | Bomberman (Monkey's Traduções) |
| Bomberman II (USA) | Bomberman II (Fenix BR) |
| Bram Stoker's Dracula (USA) | Bram Stoker's Dracula (Monkey's Traduções) |
| Bucky O'Hare (USA) | Bucky O'Hare (Monkey's Traduções) |
| Captain America and the Avengers (USA) | Captain America and the Avengers (PO.B.R.E.) |
| Castlevania (USA) (Rev A) | Castlevania (PO.B.R.E.) |
| Challenger (Japan) | Challenger (Monkey's Traduções) |
| Circus Charlie (Japan) | Circus Charlie (Luansilva12) |
| Clash at Demonhead (USA) | Clash at Demonhead (JM-Traduções) |
| Contra Force (USA) | Contra Force (Mr.Magoo) |
| Crisis Force (Japan) | Crisis Force (Monkey's Traduções) |
| Cross Fire (Japan) | Cross Fire (Monkey's Traduções) |
| Double Dragon III - The Sacred Stones (USA) | Double Dragon III - The Sacred Stones (PO.B.R.E.) |
| Gradius (USA) | Gradius (versão americana) |
| Hokuto no Ken 2 (Japan) | Hokuto no Ken 2 - Seikimatsu Kyuuseishu Densetsu (Trans-Center) |
| Hudson Hawk (USA) | Hudson Hawk (Balboa) |
| Immortal, The (USA) | The Immortal (Trans-Center) |
| Lode Runner (USA) | Lode Runner (versão americana) (Monkey's Traduções) |
| Magic John (Japan) | Magic John (PO.B.R.E.) |
| Mappy-Land (USA) | Mappy-Land (Mr.Magoo) |
| Metal Gear (USA) | Metal Gear (Balboa) |
| Metroid (USA) | Metroid (JM-Traduções) |
| Mitsume ga Tooru (Japan) | Mitsume Gatooru (Monkey's Traduções) |
| Monster in My Pocket (USA) | Monster in my Pocket (Monkey's Traduções) |
| Ninja Crusaders (USA) | Ninja Crusaders (Costa Torres Traduções) |
| Ninja Gaiden (USA) | Ninja Gaiden (PO.B.R.E.) |
| Pooyan (Japan) | Pooyan (JM-Traduções) |
| Power Blade 2 (USA) | Power Blade 2 (Mr.Magoo) |
| Power Blazer (Japan) | Power Blazer (Mr.Magoo) |
| Predator (USA) | Predator (Monkey's Traduções) |
| Q-bert (USA) | Q-bert (Renix Traduções) |
| River City Ransom (USA) | River City Ransom (Monkey's Traduções) |
| Rolling Thunder (USA) (Unl) | Rolling Thunder (versão não licenciada) (PO.B.R.E.) |
| Rygar (USA) (Rev A) | Rygar (PO.B.R.E.) |
| SD Hero Soukessen - Taose! Aku no Gundan (Japan) | SD Hero Soukessen - Taose! Aku no Gundan (Corvo) |
| Shadowgate (USA) | Shadowgate (Zafarion) |
| Silver Surfer (USA) | Silver Surfer (Dandy-Br) |
| Soccer (World) | Soccer (Monkey's Traduções) |
| Sou Setsu Ryuu III - The Rosetta Stone (Japan) | Double Dragon III - The Rosetta Stone (PO.B.R.E.) |
| Spelunker (USA) | Spelunker (JM-Traduções) |
| Strider (USA) | Strider (Monkey's Traduções) |
| Super Pitfall (USA) | Super Pitfall (nesrocks) |
| Teenage Mutant Ninja Turtles (USA) | Teenage Mutant Ninja Turtles (Macbee's NES ROM Hacks) |
| Terminator 2 - Judgment Day (USA) | Terminator 2 - Judgment Day (PO.B.R.E.) |
| Tetris (USA) | Tetris (Monkey's Traduções) |
| Toki (USA) | Toki (Monkey's Traduções) |
| Totally Rad (USA) | Totally Rad (PO.B.R.E.) |
| Werewolf - The Last Warrior (USA) | Werewolf - The Last Warrior (Monkey's Traduções) |
| Pipe Dream (U) (PT-BR) | Pipe Dream (Mr.Magoo) |
| 1943 - The Battle of Midway (USA) | 1943 - The Battle of Midway (Andyriddler) |
| 3-D WorldRunner (USA) | The 3-D Battles of World Runner (Andyriddler) |
| Abadox - The Deadly Inner War (USA) | Abadox - The Deadly Inner War (Monkey's Traduções) |
| Advanced Dungeons & Dragons - DragonStrike (USA) | Advanced Dungeons & Dragons - Dragon Strike (Monkey's Traduções) |
| Adventure Island II (USA) | Hudson's Adventure Island II (Pitoko) |
| Adventures of Bayou Billy, The (USA) | The Adventures of Bayou Billy (Andyriddler e Natália) |
| Archon (USA) | Archon (Redarts) |
| Batman Returns (USA) | Batman Returns (Tradu-GameX) |
| Blues Brothers, The (USA) | The Blues Brothers (Andyriddler e Natália) |
| Captain Comic - The Adventure (USA) (Unl) | The Adventures of Captain Comic (Monkey's Traduções) |
| Crash 'n' the Boys - Street Challenge (USA) | Crash 'n' the Boys - Street Challenge (Andyriddler e Natália) |
| Destiny of an Emperor (USA) | Destiny of an Emperor (Luiz Felipe F. Lima e Gilberto Aparecido) |
| Double Dragon II - The Revenge (USA) (Rev A) | Double Dragon II - The Revenge (PO.B.R.E.) |
| Flintstones, The - The Rescue of Dino & Hoppy (USA) | The Flintstones - The Rescue of Dino & Hoppy (PO.B.R.E.) |
| Flintstones, The - The Surprise at Dinosaur Peak! (USA) | The Flintstones - The Surprise at Dinosaur Peak! (PO.B.R.E.) |
| G.I. Joe - A Real American Hero (USA) | G.I. Joe - A Real American Hero (Monkey's Traduções) |
| Ice Climber (USA, Europe) | Ice Climber (Luansilva12) |
| James Bond Jr (USA) | James Bond Jr. (PO.B.R.E.) |
| Jetsons, The - Cogswell's Caper (USA) | The Jetsons - Cogswell's Caper! (Monkey's Traduções) |
| Mega Man (USA) | Mega Man (Trans-Center) |
| Mega Man 2 (USA) | Mega Man II (Trans-Center) |
| Mega Man 5 (USA) | Mega Man V (Trans-Center) |
| Mega Man 6 (USA) | Mega Man VI (Trans-Center) |
| Shinobi (USA) (Unl) | Shinobi (PO.B.R.E.) |
| Snow Brothers (USA) | Snow Brothers (Jakecoll) |
| Super C (USA) | Super C (Monkey's Traduções) |
| Super Mario Bros. (World) | Super Mario Bros. (JM-Traduções) |
| 1942(JU) | 1942 (Andyriddler) |
| Akumajou.Dracula(J) | Akumajou Dracula (PO.B.R.E.) |
| Argos_No_Senshi(J) | Argos no Senshi - Hachamecha Daishingeki (PO.B.R.E.) |
| ASTYANAX | Astyanax (Tradu-GameX) |
| Battle.City(J) | Battle City (JM-Traduções) |
| Blaster.Master | Blaster Master (versão americana) (PO.B.R.E.) |
| Championship.Lode.Runner(J) | Championship Lode Runner Kai (Monkey's Traduções) |
| Chouwakusei.Senki-Metafight(J) | Chou-Wakusei Senki - MetaFight (PO.B.R.E.) |
| Dig.Dug(J) | Dig Dug (Luiz Felipe) |
| Final.Mission(J) | Final Mission (Monkey's Traduções) |
| Fire.Emblem(J) | Fire Emblem - Ankoku Ryu to Hikari no Tsurugi (Redarts) |
| Frankenstein | Frankenstein - The Monster Returns (PO.B.R.E.) |
| Ghosts'n Goblins (USA) | Ghosts 'N Goblins (Jvitor Belchior) |
| Gradius.2(J) | Gradius II (PO.B.R.E.) |
| GUNSMOKE | Gun.Smoke (diegaozims) |
| Gyruss | Gyruss (Monkey's Traduções) |
| Hudson.s.Adventure.Island(U) | Hudson's Adventure Island (Pitoko) |
| Krion.Conquest.The(U) | The Krion Conquest (vince_vng) |
| Mappy(J) | Mappy (Mr.Magoo) |
| MEGAMAN3 | Mega Man III (Trans-Center) |
| Megaman4 | Mega Man IV (Trans-Center) |
| Ninjaga3 | Ninja Gaiden III - The Ancient Ship of Doom (PO.B.R.E.) |
| Nuts.Milk(J) | Nuts & Milk (JM-Traduções) |
| Rolling.Thunder(J) | Rolling Thunder (versão japonesa) (PO.B.R.E.) |
| Saint.Seiya-Ougon.Densetsu.Kanketsu.Hen(J) | Saint Seiya - Ougon Densetsu Kanketsu Hen (L_Victor) |
| SHADNINJ | Shadow of the Ninja (PO.B.R.E.) |
| Solstice | Solstice - The Quest for the Staff of Demnos (Junkatana) |
| Star.Gate(J) | Star Gate (Luiz Felipe) |
| Time.Lord(U) | Time Lord (Costa Torres Traduções) |
| Tower.of.Druaga.The(J) | The Tower of Druaga (JM-Traduções) |
| Transformers-Convoy.No.Nazo(J) | Tatakae! Chou Robotto Seimeitai Transformers - Convoy no Nazo (Monkey's Traduções) |
| Trojan(U) | Trojan (vince_vng) |
| Wolverine(U) | Wolverine (PO.B.R.E.) |
| ZELDA | The Legend of Zelda (Hyrule Legends) |

### Mega Drive (101)

| Jogo | Tradução (autores) |
|---|---|
| Alien Soldier (Europe) | Alien Soldier (ripman) |
| Ayrton Senna's Super Monaco GP II (USA) (En,Ja) | Ayrton Senna's Super Monaco GP II (Renix Traduções) |
| Baby's Day Out (USA) (Proto) | Baby's Day Out (Tecno Tradu BR) |
| Golden Axe (World) (v1.1) | Golden Axe (Trans-Center) |
| Goofy's Hysterical History Tour (USA) | Goofy's Hysterical History Tour (ripman) |
| McDonald's Treasure Land Adventure (USA) | McDonald's Treasure Land Adventure (Renix Traduções) |
| Mega Man - The Wily Wars (Europe) | Mega Man - The Wily Wars (Monkey's Traduções) |
| Road Rash II (USA, Europe) (v1.2) | Road Rash II (ripman) |
| Sonic 3D Blast ~ Sonic 3D Flickies' Island (USA, Europe) | Sonic 3D Blast (Grupo Tradução) |
| Michael Jackson's Moonwalker (Japan) (En) | Moonwalker (Son Car) |
| Monster World IV (Japan) | Monster World IV (BR Games) |
| Aero the Acro-Bat (USA) | Aero the Acro-Bat (ripman) |
| Aero the Acro-Bat 2 (USA) | Aero the Acro-Bat 2 (ripman) |
| After Burner II (USA, Europe) | After Burner II (Renix Traduções) |
| Alex Kidd in the Enchanted Castle (USA) | Alex Kidd in the Enchanted Castle (ripman) |
| Alien Storm (World) | Alien Storm (ripman) |
| Altered Beast (USA, Europe) | Altered Beast (Hideway 2000) |
| Bare Knuckle - Ikari no Tekken ~ Streets of Rage (World) (Rev A) | Streets of Rage (Evil Darkness) |
| Bio Hazard Battle (USA, Europe) | Bio-Hazard Battle (Yoz) |
| California Games (USA, Europe) | California Games (Tradu-Roms) |
| Castle of Illusion Starring Mickey Mouse (USA, Europe) | Castle of Illusion (Renix Traduções) |
| Chakan (USA, Europe) | Chakan - The Forever Man (Volstag e Pança Loca) |
| Chuck Rock (USA) | Chuck Rock (Kratos-AM) |
| Chuck Rock II - Son of Chuck (USA) | Chuck Rock II - Son of Chuck (ripman) |
| Comix Zone (USA) | Comix Zone (joanad) |
| Contra - Hard Corps (USA, Korea) | Contra - Hard Corps (BR Games) |
| Crusader of Centy (USA) | Crusader of Centy (Tradu-Roms) |
| Desert Strike - Return to the Gulf (USA, Europe) | Desert Strike - Return to the Gulf (ripman) |
| Dragon - The Bruce Lee Story (USA) | Dragon - The Bruce Lee Story (Central MIB) |
| Duke Nukem 3D (Brazil) | Duke Nukem 3D (ripman) |
| Dynamite Duke (World) (Rev A) | Dynamite Duke (ripman) |
| Earnest Evans (USA) | Earnest Evans (ripman) |
| Ecco the Dolphin (USA, Europe, Korea) | Ecco - The Dolphin (Tradu-Roms) |
| El.Viento (USA) | El Viento (IPS Center) |
| ESWAT - City under Siege (USA, Europe) (Rev A) | ESWAT - City Under Siege (ripman) |
| Fighting Masters (USA) | Fighting Masters (ripman) |
| Flintstones, The (USA) (Taito) | The Flintstones (Masters Games) |
| Gaiares (Japan, USA) | Gaiares (Tradu Games) |
| Gargoyles (USA) | Gargoyles (ripman) |
| Golden Axe II (World) | Golden Axe II (ripman) |
| Greendog - The Beached Surfer Dude! (USA, Europe) | Greendog - The Beached Surfer Dude! (Lithium) |
| Insector X (USA) | Insector X (Antígeno) |
| Joe & Mac (USA) | Joe & Mac (Trans-Center) |
| JuJu Densetsu (Japan) (En) | JuJu Densetsu (Central MIB) |
| Justice League Task Force (World) | Justice League Task Force (ripman) |
| Kid Chameleon (USA, Europe) | Kid Chameleon (ripman) |
| Marsupilami (USA) (En,Fr,De,Es,It) | Marsupilami (ripman) |
| Midnight Resistance (USA) | Midnight Resistance (ripman) |
| Mortal Kombat (World) | Mortal Kombat (Trans-Center) |
| MUSHA - Metallic Uniframe Super Hybrid Armor (USA) | M.U.S.H.A. (Monkey's Traduções) |
| OutRun (USA, Europe) | OutRun (ripman) |
| OutRun 2019 (USA) | OutRun 2019 (ripman) |
| OutRunners (USA) | OutRunners (ripman) |
| Pac-Mania (USA, Europe) | Pac-Mania (Tradu-Roms) |
| Paperboy (USA, Europe) | Paperboy (Renix Traduções) |
| Phelios (USA) | Phelios (Son Car) |
| Pirates of Dark Water, The (USA) | The Pirates of Dark Water (Central de Traduções) |
| Pocahontas (USA) | Pocahontas (IPS Point) |
| Pulseman (Japan) | Pulseman (Renix Traduções) |
| Raiden Densetsu ~ Raiden Trad (Japan, USA) | Raiden Trad (ripman) |
| Rambo III (World) (Rev A) | Rambo III (ripman) |
| Ranger X (USA) | Ranger X (ripman) |
| Road Rash (USA, Europe) | Road Rash (Monkey's Traduções) |
| RoboCop versus The Terminator (USA) | Robocop Versus The Terminator (Trans-Center) |
| Rocket Knight Adventures (USA) | Rocket Knight Adventures (ripman) |
| Rolling Thunder 2 (USA) | Rolling Thunder 2 (ripman) |
| Rolling Thunder 3 (USA) | Rolling Thunder 3 (ripman) |
| Scooby-Doo Mystery (USA) | Scooby Doo Mystery (IPS Point) |
| Second Samurai (Europe) | The Second Samurai (Monkey's Traduções) |
| Senjou no Ookami II ~ Mercs (World) | Mercs (ripman) |
| Shadow Dancer - The Secret of Shinobi (World) | Shadow Dancer - The Secret of Shinobi (Emuroms) |
| Shining Force (USA) | Shining Force (Lobo-FF) |
| Shining Force II (USA) | Shining Force II (Daniel V. Dias e outros) |
| Shinobi III - Return of the Ninja Master (USA) | Shinobi III - Return of the Ninja Master (IPS Center) |
| Shove It! ...The Warehouse Game (USA) | Shove It! - The Warehouse Game (Snowman Traduções) |
| Shui Hu - Feng Yun Zhuan (Taiwan) (Unl) | Shui Hu - Feng Yun Zhuan (Hélder) |
| Sonic The Hedgehog (USA, Europe) | Sonic The Hedgehog (BR Games) |
| Spider-Man . Venom - Maximum Carnage (World) | Maximum Carnage (Tradumix) |
| Splatterhouse Part 3 (Japan, Korea) | Splatterhouse Part 3 (Evil Darkness) |
| Story of Thor, The (Spain) | The Story of Thor - a Successor of The Light (CBT) |
| Streets of Rage 2 (USA) | Streets of Rage 2 (BR Games) |
| Streets of Rage 3 (USA) | Streets of Rage 3 (SpkLeader) |
| Strider (USA, Europe) | Strider (Monkey's Traduções) |
| Super Street Fighter II (USA) | Super Street Fighter II - The New Challengers (Renix Traduções) |
| Syd of Valis (USA) | Syd of Valis (IPS Center) |
| Taz in Escape from Mars (USA) | Taz in Escape From Mars (ripman) |
| Taz-Mania (World) | Taz-Mania (Lithium) |
| Thunder Force II (USA, Europe) | Thunder Force II (FUT) |
| Thunder Force III (Japan, USA) | Thunder Force III (Odin Games) |
| Thunder Force IV (Europe) | Thunder Force IV (ripman) |
| Thunder Fox (USA) | Thunder Fox (Fridilipi e Flutrd) |
| Tintin in Tibet (Europe) (En,Fr,De,Es,Nl,Sv) | Tintin in Tibet (Brazilian Warriors) |
| ToeJam & Earl (USA, Europe, Korea) | ToeJam & Earl (Tradu-Roms) |
| Toki - Going Ape Spit (USA, Europe) | Toki - Going Ape Spit (Hélder) |
| Turbo OutRun (Japan, Europe) | Turbo Outrun (ripman) |
| Turma da Monica na Terra dos Monstros (Brazil) | Turma da Mônica na Terra dos Monstros (Anime_World) |
| Valis (USA) | Valis - The Fantasm Soldier (IPS Center) |
| Valis III (USA) | Valis III (IPS Center) |
| Warsong (USA) | Warsong (GTP) |
| World of Illusion Starring Mickey Mouse and Donald Duck (USA, Korea) | World of Illusion Starring Mickey Mouse and Donald Duck (ripman) |
| Yu Yu Hakusho - Makyou Toitsusen (Japan) | Yuu Yuu Hakusho - Makyou Toitsusen (Tec Toy) |

### Game Boy Advance (80)

| Jogo | Tradução (autores) |
|---|---|
| Aggressive Inline (USA) | Agressive Inline (Xandinho) |
| Army Men Advance (USA, Europe) (En,Fr,De,Es,It) | Army Men Advance (Evil Darkness) |
| Avatar - The Last Airbender (USA) | Avatar - The Last Airbender (Tony Paixão) |
| Avatar - The Legend of Aang (Europe) (En,Fr,De,Nl) | Avatar - The Legend of Aang (Disco Voador Romhack) |
| Banjo-Kazooie - Grunty's Revenge (USA, Europe) | Banjo-Kazooie - Grunty's Revenge (FL Loko) |
| Batman - Rise of Sin Tzu (USA) (En,Fr,Es) | Batman - Rise of Sin Tzu (TransFac) |
| Blackthorne (USA) | Blackthorne (Mr.Magoo) |
| Boktai - The Sun Is in Your Hand (USA) | Boktai - The Sun is in Your Hand (TransFac) |
| Bomberman Tournament (USA, Europe) | Bomberman Tournament (Hexagon) |
| Castlevania - Aria of Sorrow (USA) | Castlevania - Aria of Sorrow (Castlevania Men) |
| Contra Advance - The Alien Wars EX (USA) | Contra Advance - The Alien Wars EX (Dandy-BR) |
| Crash Bandicoot 2 - N-Tranced (USA) | Crash Bandicoot 2 - N-Tranced (DarkPro) |
| Crazy Frog Racer (Europe) (En,Fr,De,Nl) | Crazy Frog Racer (Central MIB) |
| Crazy Taxi - Catch a Ride (USA) | Crazy Taxi - Catch a Ride (Fox-Roms) |
| Donkey Kong Country (USA) | Donkey Kong Country (Kratos-AM) |
| Dragon Ball Z - The Legacy of Goku (USA) | Dragon Ball Z - The Legacy of Goku (Evil Darkness) |
| F-Zero - Maximum Velocity (USA, Europe) | F-Zero - Maximum Velocity (Evil Darkness) |
| Fairly OddParents!, The - Enter the Cleft (USA) | The Fairly Odd Parents! Enter the Cleft (Masters Games) |
| FIFA Soccer 2004 (USA, Europe) (En,Fr,De,Es,It) | FIFA 2004 (Darkfire Dragon) |
| Final Fantasy VI Advance (USA) | Final Fantasy VI Advance (Po.B.R.E.) |
| Gekido Advance - Kintaro's Revenge (USA) | Gekido Advance - Kintaro's Revenge (Central de Traduções) |
| Ghost Rider (USA, Europe) (En,Fr,De,Es,It,Nl) | Ghost Rider (Vyktor Gaiden) |
| Golden Sun (USA, Europe) | Golden Sun (Kyle The Runner) |
| Grim Adventures of Billy & Mandy, The (USA) | The Grim Adventures of Billy & Mandy (Tradu-GameX) |
| Gunstar Super Heroes (USA) | Gunstar Super Heroes (Trans-Center) |
| Harry Potter and the Order of the Phoenix (Europe) (En,Fr,De,Es,It,Nl,Da) | Harry Potter and the Order of the Phoenix (Makinadomal94) |
| Harvest Moon - Friends of Mineral Town (USA) | Harvest Moon - Friends of Mineral Town (Pinguimbozo) |
| Hobbit, The (USA) | The Hobbit (Central MIB) |
| Incredibles, The (USA, Europe) | The Incredibles (Tradu-GameX) |
| Iridion II (USA) | Iridion II (vince_vng) |
| Justice League - Injustice for All (Europe) (En,Fr,De,Es,It) | Justice League - Injustice For All (MIB) |
| Lady Sia (USA) (En,Fr,De,Es,It,Nl) | Lady Sia (IPS Center) |
| Lara Croft Tomb Raider - The Prophecy (USA) (En,Fr,De,Es,It) | Tomb Raider - The Prophecy (Tradu Games BR) |
| Legend of Zelda, The - The Minish Cap (USA) | The Legend of Zelda - The Minish Cap (Trans-Center, PO.B.R.E. e Projeto BR) |
| Lord of the Rings, The - The Fellowship of the Ring (USA) | The Lord of The Rings - The Fellowship of The Ring (Evil Darkness) |
| Marvel - Ultimate Alliance (USA) | Marvel - Ultimate Alliance (eskhotline) |
| Mega Man & Bass (USA) | Megaman & Bass (Laura Lanford) |
| Mega Man Battle Network (USA) | Megaman Battle Network (TransFac) |
| Mega Man Zero (USA, Europe) | Megaman Zero (Trans-Center) |
| Mega Man Zero 2 (USA) | Megaman Zero 2 (TransFac) |
| Mega Man Zero 3 (USA) | Megaman Zero 3 (Trans-Center) |
| Mega Man Zero 4 (USA) | Megaman Zero 4 (Trans-Center) |
| Metal Slug Advance (USA) | Metal Slug Advance (Central de Traduções) |
| Mortal Kombat - Deadly Alliance (USA) (En,Fr,De,Es,It) | Mortal Kombat - Deadly Alliance (Central MIB) |
| Naruto - Ninja Council 2 (USA) | Naruto - Ninja Council 2 (Tradu-GameX) |
| Nicktoons Unite! (USA) | Nicktoons Unite! (Central de Traduções) |
| Ninja Five-0 (USA) | Ninja Five-O (vince_vng) |
| One Piece (USA) | One Piece (Tradu-GameX) |
| Open Season (USA) (En,Fr,Es) | Open Season (Tradu-GameX) |
| Planet of the Apes (USA) (En,Fr,De,Es,It,Nl) | Planet of the Apes (BR Translations) |
| Pokemon - Emerald Version (USA, Europe) | Pokémon - Emerald Version (TransFac) |
| Pokemon - FireRed Version (USA) | Pokémon - Fire Red Version (1.0) (Codinome V e Zambrakas) |
| Pokemon - LeafGreen Version (USA) | Pokémon - Leaf Green Version (1.0) (Pokémon Club) |
| Pokemon - Ruby Version (USA) | Pokémon - Ruby Version (1.0) (BrClic, E2P e OJ Abreu) |
| Pokemon - Sapphire Version (USA) | Pokémon - Sapphire Version (Pokémon Saves) |
| Pokemon Mystery Dungeon - Red Rescue Team (USA, Australia) | Pokémon Mystery Dungeon - Red Rescue Team (TransFac) |
| Powerpuff Girls, The - Mojo Jojo A-Go-Go (USA) (En,Fr,De,Es,It,Nl) | The Powerpuff Girls - Mojo Jojo-A-Go-Go (Tradu-Roms) |
| Prince of Persia - The Sands of Time (USA) (En,Fr,Es) | Prince of Persia - The Sands of Time (Central MIB) |
| Robotech - The Macross Saga (USA, Europe) (En,Fr,De,Es,It,Nl) | Robotech - The Macross Saga (Evil Darkness) |
| Rocket Power - Dream Scheme (USA, Europe) | Rocket Power - Dream Scheme (Evil Darkness) |
| Samurai Jack - The Amulet of Time (USA, Europe) | Samurai Jack - The Amulet of Time (BR Games) |
| Shining Soul (USA) | Shining Soul (Mr.Magoo) |
| Spider-Man - Mysterio's Menace (USA, Europe) | Spider-Man - Mysterio's Menace (Tradu-Roms) |
| Spider-Man 2 (USA, Europe) | Spider-Man 2 (Trans-Center) |
| SpongeBob and Friends - Attack of the Toybots (Europe) (En,De) | Nicktoons - Attack of the Toybots (Monkey's Traduções) |
| SpongeBob SquarePants - SuperSponge (USA, Europe) | SpongeBob SquarePants - SuperSponge (IPS-HP) |
| Star Wars - Episode II - Attack of the Clones (USA) | Star Wars - Episode II - Attack of the Clones (Trans-Center) |
| Super Ghouls'n Ghosts (USA, Europe) | Super Ghouls 'N Ghosts (Monkey's Traduções) |
| Super Mario Advance 2 - Super Mario World (USA, Australia) | Super Mario Advance 2 - Super Mario World (Iago Ariel) |
| Super Robot Taisen - Original Generation 2 (USA) | Super Robot Taisen - Original Generation 2 (Pinguimbozo) |
| Teenage Mutant Ninja Turtles (USA) | Teenage Mutant Ninja Turtles (Central MIB) |
| Teenage Mutant Ninja Turtles 2 - Battle Nexus (USA) | Teenage Mutant Ninja Turtles 2 - Battle Nexus (Central MIB) |
| Tom Clancy's Splinter Cell (USA) (En,Fr,Es) | Splinter Cell (TransFac) |
| Van Helsing (USA) | Van Helsing (Trans-Center) |
| X-Men - Reign of Apocalypse (USA, Europe) | X-Men - Reign of Apocalypse (MIB) |
| X-Men - The Official Game (USA) | X-Men - The Official Game (Central de Traduções) |
| X2 - Wolverine's Revenge (USA, Europe) | X2 - Wolverine's Revenge (Trans-Center) |
| Yu-Gi-Oh! - The Eternal Duelist Soul (USA) | Yu-Gi-Oh! The Eternal Duelist Soul (PO.B.R.E. e Trans-Center) |
| Yu-Gi-Oh! - The Sacred Cards (USA) | Yu-Gi-Oh! - The Sacred Cards (Laura Lanford) |
| Zatchbell! - Electric Arena (USA) | Zatch Bell! Electric Arena (Tradu-GameX) |

### Master System (43)

| Jogo | Tradução (autores) |
|---|---|
| Action Fighter (USA, Europe) (Rev 2) | Action Fighter (Patryck) |
| Air Rescue (Europe) | Air Rescue (Emuroms Translations) |
| Aladdin (Europe) | Disney's Aladdin (Guto Traduções) |
| Alex Kidd - High-Tech World (USA, Europe) | Alex Kidd in High Tech World (Games BR) |
| Alex Kidd in Miracle World (USA, Europe) (Rev 1) | Alex Kidd in Miracle World (PO.B.R.E.) |
| Alex Kidd in Shinobi World (USA, Europe) | Alex Kidd in Shinobi World (PO.B.R.E.) |
| Altered Beast (USA, Europe) | Altered Beast (Patryck) |
| Argos no Juujiken (Japan) | Argos no Juujiken (Patryck) |
| Black Belt (USA, Europe) | Black Belt (PO.B.R.E.) |
| Blade Eagle (World) | Blade Eagle 3D (TMT) |
| Bomber Raid (World) | Bomber Raid (TMT) |
| Bram Stoker's Dracula (Europe) | Bram Stoker's Dracula (Trans-Center) |
| California Games (USA, Europe) | California Games (TMT) |
| Choplifter (USA, Europe) | Choplifter (Renix Traduções) |
| Cloud Master (USA, Europe) | Cloud Master (Renix Traduções) |
| Columns (USA, Europe) | Columns (BR Games) |
| Cyborg Hunter (USA, Europe) | Cyborg Hunter (Emuroms Translations) |
| Daffy Duck in Hollywood (Europe) (En,Fr,De,Es,It) | Daffy Duck in Hollywood (Mega Romhacking) |
| Dragon - The Bruce Lee Story (Europe) | Dragon - The Bruce Lee Story (Guto Traduções) |
| E-SWAT (USA, Europe) (Easy Version) | E-SWAT - City Under Siege (PO.B.R.E.) |
| Enduro Racer (USA, Europe) | Enduro Racer (Emuroms Translations) |
| Gain Ground (Europe) | Gain Ground (Renix Traduções) |
| Ghost House (USA, Europe) | Ghost House (Emuroms Translations) |
| Golden Axe Warrior (USA, Europe) | Golden Axe Warrior (CBT) |
| Golvellius (USA, Europe) | Golvellius - Valley of Doom (Emuroms Translations) |
| Hook (Europe) (Proto) | Hook (versão protótipo) (Emuroms Translations) |
| Kenseiden (USA, Europe) | Kenseiden (PO.B.R.E.) |
| Lucky Dime Caper Starring Donald Duck, The (Europe) | The Lucky Dime Caper (Emuway) |
| Master of Darkness (Europe) | Master of Darkness (PO.B.R.E.) |
| Mortal Kombat (Europe) | Mortal Kombat (Central de Traduções) |
| Ninja Gaiden (Europe) | Ninja Gaiden (versão final do jogo) (PO.B.R.E.) |
| Out Run Europa (Europe) | OutRun Europa (Evil Darkness) |
| Psychic World (Europe) | Psychic World (PO.B.R.E.) |
| R-Type (World) | R-Type (EmuNow) |
| R.C. Grand Prix (USA, Europe) | R.C. Grand Prix (TMT) |
| Renegade (Europe) | Renegade (CBT) |
| Sega Chess (Europe) | Sega Chess (Altieres) |
| Streets of Rage II (Europe) | Streets of Rage 2 (Fridilipi) |
| Superman - The Man of Steel (Europe) | Superman - The Man of Steel (Guto Traduções) |
| Tom and Jerry - The Movie (Europe) | Tom and Jerry - The Movie (Kratos-AM) |
| Vampire (Europe) (Beta) | Vampire (Renix Traduções) |
| Zillion (USA) (Rev 1) | Zillion (PO.B.R.E.) |
| Zillion II - The Tri Formation (World) | Zillion II - The Tri Formation (PO.B.R.E.) |

### Game Gear (8)

| Jogo | Tradução (autores) |
|---|---|
| Aladdin (USA, Europe) | Aladdin (Emuroms Translations) |
| Lunar - Sanposuru Gakuen (Japan) | Lunar - Sanposuru Gakuen (Made in Brasil) |
| Mortal Kombat - Shinken Kourin Densetsu (Japan) | Mortal Kombat (Fridilipi) |
| Ninja Gaiden (USA, Europe) | Ninja Gaiden (PO.B.R.E.) |
| Phantasy Star Gaiden (Japan) | Phantasy Star Gaiden (CBT) |
| Sylvan Tale (Japan) | Sylvan Tale (Monkey's Traduções) |
| Tails no Skypatrol (Japan) | Tails' Sky Patrol (Yuski) |
| Tempo Jr. (World) | Tempo Jr. (ripman) |

### MSX (7)

| Jogo | Tradução (autores) |
|---|---|
| Knightmare II - The Maze of Galious (Japan) | Knightmare II - The Maze of Galious (Romhack BR) |
| Knightmare III - Shalom (Japan) | Knightmare III - Shalom (Mundo Bizarro) |
| Nemesis 2 (Japan, Europe) | Nemesis 2 (Romhack BR) |
| Pico Pico (Japan) | Pico Pico (Daniel) |
| Young Sherlock - The Legacy of Doyle (Japan) | Young Sherlock - The Legacy of Doyle (A&L Software) |
| Aleste (Japan) | Aleste (Luiz Henrique Lugato) |
| Metal Gear 2 - Solid Snake (Japan) | Metal Gear 2 - Solid Snake (MSX Land) |

### PC Engine (4)

| Jogo | Tradução (autores) |
|---|---|
| Die Hard (Japan) | Die Hard (Patryck) |
| Neutopia (USA) | Neutopia (Falsa CBT) |
| Shockman (USA) | Shockman (Maverick Blue Warrior) |
| Timeball (USA) | Timeball (Altieres) |

### Nintendo 64 (1)

| Jogo | Tradução (autores) |
|---|---|
| Donald Duck - Goin' Quackers (USA) | Disney's Donald Duck - Goin' Quackers (Rangel Oblivion) |

### WonderSwan Color (1)

| Jogo | Tradução (autores) |
|---|---|
| Rockman EXE WS (Japan) | Rockman EXE WS (Maverick Blue Warrior) |

## Não aplicadas

**arquivo indisponível no site (erro 499 ou sem link)** (65):

- famicom/Captain Planet and the Planeteers (USA).zip — Captain Planet and the Planeteers (Carlson)
- famicom/Double Dragon (USA).zip — Double Dragon (PO.B.R.E.)
- famicom/Hokuto no Ken (Japan).zip — Hokuto no Ken (Trans-Center)
- famicom/Rollergames (USA).zip — Rollergames (PO.B.R.E.)
- famicom/Tokkyuu Shirei Solbrain (Japan).zip — Tokkyuu Shirei - Solbrain (PO.B.R.E.)
- gamegear/Yu Yu Hakusho 2 - Gekitou! Nanakyou no Tatakai (Japan).zip — Yuu Yuu Hakusho II - Gekitou! Nanakyou no Tatakai (Monkey's Traduções)
- gba/Advance Wars (USA).zip — Advance Wars (Monkey's Traduções)
- gba/Breath of Fire II (USA).zip — Breath of Fire II (Nintendo BR)
- gba/Castlevania - Circle of the Moon (USA).zip — Castlevania - Circle of the Moon (Trans-Center e PO.B.R.E.)
- gba/Castlevania - Harmony of Dissonance (USA).zip — Castlevania - Harmony of Dissonance (Trans-Center)
- gba/Grand Theft Auto Advance (USA).zip — Grand Theft Auto Advance (TLube)
- gba/Legend of Zelda, The - A Link to the Past & Four Swords (USA, Australia).zip — The Legend of Zelda: A Link to the Past & Four Swords (Hyrule Legends, Monkey's Traduções e Trans-Center)
- gba/Metroid - Zero Mission (USA).zip — Metroid - Zero Mission (Trans-Center)
- gba/Metroid Fusion (USA, Australia).zip — Metroid Fusion (Tradu-Roms, Trans-Center e PO.B.R.E.)
- gba/Princess Natasha - Student, Secret Agent, Princess (USA).zip — Princess Natasha (Monkey's Traduções)
- gba/Rayman 3 (USA) (En,Fr,Es).zip — Rayman 3 (Nintendo BR)
- gba/Scorpion King, The - Sword of Osiris (USA).zip — The Scorpion King - Sword of Osiris (RDebossens)
- gba/Shaman King - Master of Spirits (USA).zip — Shaman King - Master of Spirits (Trans-Center)
- gba/Shaman King - Master of Spirits 2 (USA).zip — Shaman King - Master of Spirits 2 (Trans-Center)
- gba/Tom Clancy's Rainbow Six - Rogue Spear (USA) (En,Fr,De,Es,It).zip — Rainbow Six - Rogue Spear (Evil Darkness)
- gba/Yu Yu Hakusho - Ghostfiles - Spirit Detective (USA).zip — Yu Yu Hakusho - Spirit Detective (TransFac)
- gba/Yu Yu Hakusho - Ghostfiles - Tournament Tactics (USA, Europe).zip — Yu Yu Hakusho - Tournament Tactics (Monkey's Traduções)
- genesis/Golden Axe III (Japan).zip — Golden Axe III (BlankMind)
- mastersystem/Andre Agassi Tennis (Europe).zip — Andre Agassi Tennis (EmuBrazil)
- mastersystem/Jungle Book, The (Europe).zip — Disney's The Jungle Book (EmuBrazil)
- mastersystem/Lord of the Sword (USA, Europe).zip — Lord of the Sword (darkbelmonte)
- mastersystem/World Cup Italia '90 (Europe).zip — World Cup Italia '90 (EmuBrazil)
- megadrive-japan/Super Shinobi, The (Japan).zip — The Revenge of Shinobi (Keitaro)
- megadrive/Aladdin (USA).zip — Disney's Aladdin (Monkey's Traduções)
- megadrive/Battletoads (World).zip — Battletoads (Odin Games)
- megadrive/Beyond Oasis (USA).zip — Beyond Oasis (Tradu-Roms)
- megadrive/Captain Planet and the Planeteers (Europe).zip — Captain Planet and the Planeteers (Carlson)
- megadrive/DEcapAttack (USA, Europe, Korea).zip — Decap Attack (Odin Games)
- megadrive/Light Crusader (USA).zip — Light Crusader (Monkey's Traduções)
- megadrive/Phantasy Star IV (USA).zip — Phantasy Star IV - The End of the Millenium (Phantasy Star 4 BR)
- megadrive/Ristar (USA, Europe).zip — Ristar (Odin Games)
- megadrive/Sagaia (USA).zip — Sagaia (CNT)
- megadrive/Spider-Man (World) (Sega).zip — Spider-Man vs The Kingpin (Masters Games)
- megadrive/Tatsujin ~ Truxton (World).zip — Truxton (EmuBrazil)
- megadrive/Terminator, The (USA).zip — The Terminator (Monkey's Traduções)
- megadrive/Two Crude Dudes (USA).zip — Two Crude Dudes (Monkey's Traduções)
- megadrive/Vectorman 2 (USA).zip — Vectorman 2 (Sonic_Spin Translations)
- megadrive/Wonder Boy in Monster World (USA, Europe).zip — Wonder Boy in Monster World (Leandro Tavares de Melo)
- megadrive/X-Men 2 - Clone Wars (USA, Europe).zip — X-Men 2 - Clone Wars (Central de Traduções)
- n64/Doom 64 (USA).zip — Doom 64 (erth)
- n64/South Park (USA).zip — South Park (Nintendo BR)
- nes/Teenage Mutant Ninja Turtles III - The Manhattan Project (USA).zip — Teenage Mutant Ninja Turtles III - The Manhattan Project (Nintendo BR)
- nesh/Rockman(J).zip — Rockman (Carlson)
- nesh/Teenage.Mutant.Ninja.Turtles.Tournament.Fighters(U).zip — Teenage Mutant Ninja Turtles - Tournament Fighters (Nintendo BR)
- pcengine/Dead Moon - Getsu Sekai no Akumu (Japan).zip — Dead Moon (Romhack BR)
- snes/Alcahest (Japan).zip — Alcahest (Made In Brasil)
- snes/Choplifter III - Rescue-Survive (USA).zip — Choplifter III (Monkey's Traduções)
- snes/Cutthroat Island (USA).zip — Cutthroat Island (Monkey's Traduções)
- snes/Dragon Ball Z - Super Butouden (France).zip — Dragon Ball Z - Super Butouden (Sonic_Spin Translations)
- snes/Go Go Ackman (Japan).zip — Go Go Ackman (E2P Traduções)
- snes/Ignition Factor, The (USA).zip — The Ignition Factor (MIB)
- snes/Iron Commando (Europe) (Proto) [b].zip — Iron Commando (Carlson)
- snes/Magic Knight Rayearth (Japan).zip — Magic Knight Rayearth (Monkey's Traduções)
- snes/Metal Warriors (USA).zip — Metal Warriors (Romhack BR)
- snes/NBA Hang Time (USA).zip — NBA Hang Time (Nintendo BR)
- snes/Scooby-Doo Mystery (USA).zip — Scooby-Doo Mystery (Romhack BR)
- snes/Space Ace (USA).zip — Space Ace (EmuBrazil)
- snes/Sunset Riders (USA).zip — Sunset Riders (FTR Gamer and Tutors)
- snes/Super Mario RPG - Legend of the Seven Stars (USA).zip — Super Mario RPG - Legend of the Seven Stars (BR Games)
- snes/Super R-Type (USA).zip — Super R-Type (versão americana) (Nintendo BR)

**RAR "sólido": o tar do Windows não abre (precisaria do 7-Zip)** (4):

- gba/Crazy Chase (USA).zip — Crazy Chase (PO.B.R.E.)
- snes/Inspector Gadget (USA).zip — Inspector Gadget (PO.B.R.E.)
- snes/Snoopy Concert (Japan).zip — Snoopy Concert (PO.B.R.E.)
- snes/Tenchi Muyou! - Game Hen (Japan).zip — Tenchi Muyou! Game-Hen (PO.B.R.E.)

**pacote traz um .exe em vez de patch** (1):

- megadrive/Landstalker (USA).zip — Landstalker - The Treasures of King Nole (Monkey's Traduções)

**formato RUP (NINJA) não suportado** (1):

- gba/Star Wars - Episode III - Revenge of the Sith (USA) (En,Fr,Es).zip — Star Wars - Episode III - Revenge of the Sith (BR Traduções)

**formato xdelta não suportado** (1):

- nds/Pokemon Diamond.zip — Pokémon Diamond (ApolloPT)
