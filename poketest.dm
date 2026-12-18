#define	NORMAL		1
#define	FIGHTING	2
#define	FLYING		3
#define	POISON		4
#define	GROUND		5
#define	ROCK		6
#define	BUG			7
#define	GHOST		8
#define	STEEL		9
#define	FIRE		10
#define	WATER		11
#define	GRASS		12
#define	ELECTRIC	13
#define	PSYCHIC		14
#define	ICE			15
#define	DRAGON		16
#define	DARK		17
#define	UNKNOWN		18

world
	view = "15x10"

	mob = /mob/player
	name = "Pokemon Bayshue Updated by Ss4gogeta0"
	hub = "Gogeta00.PokemonBayshue"
	New()
		..()
		set_type_matchups()

var/type_matchup[17][17]
var/global/list/hms = list("CUT","SURF","FLY","FLASH","STRENGTH","WATERFALL","WHIRLPOOL")

var/list/stat_mod = list("-6"=1/4,"-5"=2/7,"-4"=1/3,"-3"=2/5,"-2"=1/2,"-1"=2/3,"0"=1,\
							"1"=3/2,"2"=2,"3"=5/2,"4"=3,"5"=7/2,"6"=4)
var/list/acc_mod = list("-6"=1/3,"-5"=3/8,"-4"=3/7,"-3"=1/2,"-2"=3/5,"-1"=3/4,"0"=1,\
							"1"=4/3,"2"=5/3,"3"=2,"4"=7/3,"5"=8/3,"6"=3)

var/list/evd_mod = list("0"=1,"1"=3/4,"2"=3/5,"3"=1/2,"4"=3/7,"5"=3/8,"6"=1/3,"7"=1/5)
//Hrm...





//Stat calculation

// Actual Stat = Level * (Base + DV + Bonus) / 50 + 5
// Actual HP = Level * (Base + DV + Bonus + 50) / 50 + 10

//Where Bonus = (1+sqrt(stat_exp-1))/8

/*
WILD STATS FORMULA

+----------------------------------------+
| f(stat) = (level x(base stat+DV):50)+5 |
+----------------------------------------+


WILD HP FORMULA

+----------------------------------------+
| f(HP) = (level x(base HP+DV+50):50)+10 |
+----------------------------------------+

*/
/*
Catch rate

+-------------------------------+
| N = ((1-A/B/2)*C+D+1)/256 (%) |
+-------------------------------+

A = current HP; if A > 255, A = int(int(A/2)/2)
B = max HP; if B > 255, B = int(int(B/2)/2)
C = Catch Rate (see below)
D = if the Pokémon is:
    -Asleep, D = 10
    -Frozen, D = 10
    -Paralyzed, D = 5
    -Poisoned, D = 5
    -Burned, D = 5
    Otherwise, D = 0


CATCH RATE

The Catch Rate depends on the Ball you're using and on the Pokémon
you're trying to catch.

Each Pokémon has a Rareness, as follows:

3    Articuno, Zapdos, Moltres, Mewtwo, Raikou, Entei, Suicune,
     Lugia, Ho-Oh
25   Clefable, Snorlax, Steelix, Scizor, Mantine, Skarmory
30   Chansey, Murkrow, Blissey
35   Ditto
45   Bulbasaur, Ivysaur, Venusaur, Charmander, Charmeleon, Charizard,
     Squirtle, Wartortle, Blastoise, Butterfree, Beedrill, Pidgeot,
     Nidoqueen, Nidoking, Vileplume, Poliwrath, Machamp, Victreebel,
     Golem, Farfetch'd, Dodrio, Gengar, Onix, Exeggutor, Hitmonlee,
     Hitmonchan, Lickitung, Tangela, Kangaskhan, Mr. Mime, Scyther,
     Pinsir, Tauros, Gyarados, Lapras, Eevee, Vaporeon, Jolteon,
     Flareon, Porygon, Omanyte, Omastar, Kabuto, Kabutops,
     Aerodactyl, Dratini, Dragonair, Dragonite, Mew, Chikorita,
     Bayleef, Meganium, Cyndaquil, Quilava, Typhlosion, Totodile,
     Croconaw, Feraligatr, Ampharos, Bellossom, Politoed, Jumpluff,
     Aipom, Espeon, Umbreon, Misdreavus, Wobbuffet, Qwilfish,
     Heracross, Delibird, Houndoom, Kingdra, Porygon2, Stantler,
     Smeargle, Hitmontop, Smoochum, Elekid, Magby, Miltank, Larvitar,
     Pupitar, Tyranitar, Celebi
50   Wigglytuff, Dugtrio, Alakazam
60   Tentacruel, Rapidash, Magneton, Cloyster, Kingler, Electrode,
     Weezing, Rhydon, Seaking, Starmie, Girafarig, Gligar, Sneasel,
     Ursaring, Corsola, Donphan
65   Sudowoodo
70   Slowking
75   Raichu, Ninetales, Parasect, Venomoth, Golduck, Primeape,
     Arcanine, Slowbro, Dewgong, Muk, Hypno, Marowak, Seadra,
     Lanturn, Togetic, Xatu, Azumarill, Yanma, Forretress, Granbull,
     Magcargo, Piloswine, Octillery, Tyrogue
90   Raticate, Fearow, Arbok, Sandslash, Golbat, Persian, Machoke,
     Haunter, Exeggcute, Furret, Noctowl, Ledian, Ariados, Crobat,
     Quagsire
100  Kadabra
120  Metapod, Kakuna, Pidgeotto, Nidorina, Nidorino, Gloom,
     Poliwhirl, Weepinbell, Graveler, Rhyhorn, Flaaffy, Skiploom,
     Sunflora, Teddiursa, Houndour, Phanpy
150  Clefairy, Cleffa
170  Jigglypuff, Igglybuff
180  Machop
190  Pikachu, Vulpix, Paras, Venonat, Psyduck, Mankey, Growlithe,
     Tentacool, Ponyta, Slowpoke, Magnemite, Doduo, Seel, Grimer,
     Shellder, Gastly, Drowzee, Voltorb, Cubone, Koffing, Chinchou,
     Pichu, Togepi, Natu, Marill, Pineco, Dunsparce, Snubbull,
     Shuckle, Slugma, Remoraid
200  Abra
215  Krabby, Horsea, Goldeen, Staryu, Unown, Swinub
235  Nidoran F, Nidoran M, Mareep, Sunkern
255  Caterpie, Weedle, Pidgey, Rattata, Spearow, Ekans, Sandshrew,
     Zubat, Oddish, Diglett, Meowth, Poliwag, Bellsprout, Geodude,
     Magikarp, Sentret, Hoothoot, Ledyba, Spinarak, Hoppip, Wooper


Now that you know the Rareness of the Pokémon, you can determine the
Catch Rate using the following info about the Balls.

Poké Ball          Rate = Rareness

Great Ball         Rate = Rareness x 1.5

Ultra Ball         Rate = Rareness x 2

Master Ball        Rate = 255

Weight Ball        Rate = Rareness + Weight Bonus

                   -Weight Bonus-
                   +30   Snorlax, Steelix
                   +20   Golem, Onix, Gyarados, Lapras, Dragonite,
                         Mantine, Lugia
                    0    Arcanine, Machamp, Graveler, Dewgong,
                         Cloyster, Exeggutor, Rhyhorn, Rhydon,
                         Mewtwo, Forretress, Scizor, Ursaring,
                         Kingdra, Donphan, Raikou, Entei, Suicune,
                         Pupitar, Tyranitar, Ho-Oh
                   -20   Anyone not listed

Level Ball         Pokémon Lv   > enemy Lv:  Rate = Rareness x 2
                   Pokémon Lv:2 > enemy Lv:  Rate = Rareness x 4
                   Pokémon Lv:4 > enemy Lv:  Rate = Rareness x 8

Lure Ball          If you're fishing with a Rod: Rate = Rareness x 3
                   Otherwise, Rate = Rareness

Friend Ball        Rate = Rareness

Fast Ball          If wild Pokémon is Magnemite, Grimer, Tangela,
                   Mr. Mime, Eevee, Porygon, Dratini, Dragonair,
                   Togetic, Umbreon, Unown, Snubbull, or Heracross,
                   Rate = Rareness x 4

Moon Ball          If wild Pokémon evolves with a Moon Stone,
                   Rate = Rareness x 4
                   NOTE: actually, Moon Ball acts as a Poké Ball.
                   This is due to a bug.

Love Ball          If Pokémon are of the same gender, or one is
                   genderless, Rate = Rareness
                   If Pokémon are of the same species and opposite
                   gender, Rate = Rareness x 8

Park Ball          Rate = Rareness x 1.5
*/
/*
Exp growth rates
+-------------------------------------------------------------------+
|            L 15   L 50    L 100    FORMULA                        |
|                                                                   |
|Fast        2700  100000   800000   0.8x(lv^3)                     |
|                                                                   |
|Medium      3375  125000  1000000   lv^3                           |
|                                                                   |
|Slow        4218  156250  1250000   1.25x(lv^3)                    |
|                                                                   |
|Parabolic   2035  117360  1059860   1.2x(lv^3)-15x(lv^2)+100xlv-140|
+-------------------------------------------------------------------+
*/
/*
Use this formula to calculate the amount of Exp you can get by
defeating a Pokémon:

+------------------------------------+
| Exp = (((Base Exp x L)x B x T): 7) |
+------------------------------------+

L = enemy Pokémon's level

B = 1 if enemy is a wild Pokémon; 1.5 if enemy is a trainer's Pokémon

T = 1 if your Pokémon has the same ID number as your character; 1.5
    if your Pokémon was obtained through a trade

Base Exp varies with the Pokémon species. Base Exp is listed below,
from max to min.

255: Chansey, Blissey
220: Mewtwo, Lugia, Ho-Oh
219: Lapras
218: Dragonite, Tyranitar
217: Moltres, Entei
216: Zapdos, Raikou
215: Articuno, Suicune
214: Gyarados
213: Arcanine
212: Exeggutor
211: Tauros
210: Blastoise, Feraligatr
209: Charizard, Typhlosion
208: Venusaur, Meganium
207: Starmie, Kingdra
206: Kingler
205: Tentacruel
204: Rhydon, Crobat, Houndoom
203: Cloyster
202: Aerodactyl
201: Kabutops
200: Pinsir, Scizor, Heracross, Miltank
199: Omastar
198: Flareon
197: Jolteon, Espeon, Umbreon
196: Vaporeon, Steelix
195: Nidoking
194: Nidoqueen, Ampharos
193: Machamp
192: Rapidash
191: Victreebel
190: Gengar
189: Ursaring, Donphan
187: Scyther
186: Alakazam
185: Poliwrath, Politoed
184: Vileplume, Bellossom
183: Delibird
180: Porygon2
178: Ninetales, Granbull
177: Golem, Wobbuffet
176: Dewgong, Jumpluff
175: Kangaskhan
174: Golduck
173: Weezing
172: Pidgeot
171: Golbat, Xatu
170: Seaking
168: Mantine, Skarmory
167: Magmar
166: Tangela
165: Hypno, Stantler
164: Slowbro, Slowking, Octillery
163: Sandslash
162: Fearow, Noctowl
161: Magneton
160: Butterfree
159: Beedrill
158: Dodrio
157: Muk
156: Electabuzz, Lanturn
155: Seadra
154: Snorlax, Magcargo
153: Dugtrio, Azumarill
152: Ponyta
151: Weepinbell
150: Electrode
149: Primeape, Girafarig
148: Persian
147: Arbok, Yanma, Misdreavus
146: Machoke, Sunflora
145: Kadabra
144: Dragonair, Pupitar
143: Wartortle, Croconaw
142: Charmeleon, Quilava
141: Ivysaur, Bayleef
140: Hitmonchan
139: Hitmonlee
138: Venomoth, Hitmontop
137: Jynx, Quagsire
136: Mr. Mime, Skiploom
135: Rhyhorn, Sudowoodo
134: Graveler, Ledian, Ariados
132: Gloom, Sneasel
131: Poliwhirl
130: Porygon
129: Clefable
128: Parasect
127: Lickitung
126: Haunter
124: Marowak, Teddiursa, Phanpy
122: Raichu
120: Omanyte
119: Kabuto
118: Nidorino, Forretress
117: Nidorina, Flaaffy, Magby
116: Raticate, Furret
115: Krabby
114: Koffing, Houndour
113: Pidgeotto, Corsola
111: Goldeen
109: Wigglytuff
108: Onix, Gligar
107: Murkrow
106: Staryu, Smeargle, Elekid
105: Tentacruel
103: Voltorb
102: Drowzee
100: Seel, Qwilfish
99:  Slowpoke
98:  Exeggcute
97:  Shellder
96:  Doduo
95:  Gastly
94:  Farfetch'd, Aipom
93:  Sandshrew
92:  Eevee
91:  Growlithe, Tyrogue
90:  Grimer, Chinchou
89:  Magnemite
88:  Machop
87:  Cubone, Smoochum
86:  Geodude
84:  Bellsprout
83:  Horsea
82:  Pikachu
81:  Diglett
80:  Psyduck, Shuckle
78:  Oddish, Slugma, Swinub, Remoraid
77:  Poliwag
76:  Jigglypuff
75:  Venonat, Dunsparce
74:  Mankey, Togepi, Hoppip
73:  Abra, Natu
72:  Metapod
71:  Kakuna
70:  Paras
69:  Meowth
68:  Clefairy
67:  Dratini, Larvitar
66:  Squirtle, Totodile
65:  Charmander, Cyndaquil
64:  Bulbasaur, Mew, Chikorita, Celebi
63:  Vulpix, Snubbull
62:  Ekans
61:  Ditto, Unown
60:  Nidoran M, Pineco
59:  Nidoran F, Mareep
58:  Spearow, Hoothoot, Marill
57:  Rattata, Sentret
55:  Pidgey
54:  Zubat, Ledyba, Spinarak
53:  Caterpie
52:  Weedle, Sunkern, Wooper
42:  Pichu
39:  Igglybuff
37:  Cleffa
20:  Magikarp
*/

/*Another way to gain Stat Exp is to use 5 items that I use to call
*vitamins*. These are HP UP, Protein (Attack), Iron (Defense), Carbos
(Speed), and Calcium (Special). Each one of them is worth 2550 points
of Stat Exp for a stat. However, their use is limited by some rules.
First of all, a Pokémon can be fed a maximum of 10 vitamins of each
type, for a max of 25500 points of Stat Exp for each stat. */

/*There are some attacks, such as Wrap and Bind, that will hit the
victim more than once, in consecutive turns (no less than 2). The
victim will lose 1/16 of its max HP every turn. Also, these attacks do
not allow the victim to be switched until their effect has worn off,
which will happen after no more than 5 turns. Rapid Spin allows a
Pokémon to free itself from such attacks. */

/*There are three attacks called *instant KO attacks*: they are Fissure,
Guillotine, and Horn Drill. If one of these attacks connects, the
victim will be KO'd regardless of its HP. If the attacker's level is
greater than the defender's, the accuracy of these attacks is
increased by

([attacker's level-defender's level]:256)%

However, if the attacker's level is lower than the defender's, these
attacks will always miss.*/

/*An attack will sometimes score a *critical hit*. Such a hit inflicts
double damage (the attacker's level is doubled in the Damage Formula),
regardless of previous use of stats modifiers. This means that attacks
such as Swords' Dance or Reflect will not affect the damage inflicted
by a critical hit.

The chance of a critical hit to happen is based on an n value and on a
random number between 0 and 255. n can assume 5 values, from 0 to 4,
each one corresponding to a number. If the random number is lower than
n, the attack will score a critical hit. Four variables determine the
value of n:

-If the attacker is a Chansey holding a Lucky Punch, or a Farfetch'd
 holding a Stick, n=2
-If Focus Energy has been used, add 1 to n
-If the attack is Karate Chop, Razor Leaf, Slash, Aeroblast, Cross
 Chop, or Crabhammer, add 2 to n; add 0 for any other attack
-If the attacker is holding the Scope Lens, add 1 to n

See the chart below to determine the critical hit rate:

+---+--------+------------------------+
| n | Number |   Critical hit rate    |
|---|--------|------------------------|
| 0 |   17   |          6.6%          |
|---|--------|------------------------|
| 1 |   32   |         12.5%          |
|---|--------|------------------------|
| 2 |   64   |          25%           |
|---|--------|------------------------|
| 3 |   85   |         33.2%          |
|---|--------|------------------------|
| 4 |  128   |          50%           |
+---+--------+------------------------+*/