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

/*mob/player/verb/save()
	var/savefile/F = new("[client.ckey]player.sav")
	//var/savefile/H = new("[client.ckey]hashes.sav")
	F << src
	for(var/obj/items/O in (client.pack.items+client.pack.TMs+client.pack.pokeballs+client.pack.key_items))
		O.overlays.Cut()
		/*if(O.s_half)
			O.s_half.overlays.Cut()
			del O.s_half
		if(O.n_half)
			O.n_half.overlays.Cut()
			del O.n_half

		if(O.lnum)del O.lnum
		if(O.rnum)del O.rnum*/
	//var/hash = md5(file("[client.ckey]player.sav"))
	//F["hash"] <<
	//H["player"] << hash
	/*hash = md5(file("[client.ckey]items.sav"))
	H["items"] << hash
	hash = md5(file("[client.ckey]quests.sav"))
	H["quests"] << hash*/
	var/savefile/F2 = new("[client.ckey]items.sav")
	var/savefile/F3 = new("[client.ckey]quests.sav")
	F2 << client.pack
	F3 << client.quests
	for(var/obj/items/O in (client.pack.items+client.pack.TMs+client.pack.pokeballs+client.pack.key_items))
		O.s_half.overlays.Cut()
		del O.s_half
		var/_name = (istype(O,/obj/items/tms))?(O:move_name):(O.name)
		O.draw_name(_name)
		if(!istype(O,/obj/items/tms/hm) && !istype(O,/obj/items/keyitems) && !istype(O,/obj/items/cancel))
			O.draw_amt()

mob/verb/load()
	var/savefile/F = new("[client.ckey].sav")
	F >> src*/


/*mob/verb/objcount()
	var/count
	for(var/obj/O in world)
		count++

	world << "obj count = [count]"*/
var/const
	ATK = 0
	SATK = 1

	SING = 1
	DOUB = 2

var/global/list/outofbattlemoves = list("CUT","FLY","FLASH","STRENGTH","WATERFALL","WHIRLPOOL","HEADBUTT","ROCK SMASH","SWEET SCENT","TELEPORT","DIG","MILK DRINK","SOFTBOILED")
obj
	attack  //Just listed down by type category
		name = "TACKLE"
		New()
			..()
			initPP = max_PP
			initpow = power
		proc
			mult_hits(client/C,mob/pokemon/A,mob/pokemon/D,llim,hlim,att_type)
				//***********IMPORTANT*******/
				//Each hit triggers touch effect...
				var/M = C.battle.type_matchup(src,D,A)
				if(!M)return
				if(!C.battle.accuracy_check(src,A,D))return
				//dmg mod checks for STAB and crit
				var/list/mods = C.battle.dmg_mod(src,A,D)
				var/times = rand(llim,hlim)
				var/stimes = times
				while(times)
					var/dmg = C.battle.damage(src,A,D,M,mods[1],mods[2],att_type)
					C.battle.do_damage(A,D,dmg,SING,att_type,mods[2],M,1)
				//Do damage

					if(D.HP <= 0)
						break
					sleep(10)
					mods.Cut()
					mods = C.battle.dmg_mod(src,A,D)
					times--


				sleep(10)
				if(!times)
					//The move executed fully
					C.pack.draw_give_text(C,"Hit [stimes] time(s)!")
					C.battle.PVP_draw_text("Hit [stimes] time(s)!")
				return times

			safe(client/C,mob/pokemon/P)
				return (P == C.battle.E)?(C.battle.esafe):(C.battle.psafe)
			never_miss(client/C,mob/pokemon/A,mob/pokemon/D,att_type,charged)
				//Swift, Faint Attack etc.
				//_type is attack or special attack
				var/M = C.battle.type_matchup(src,D,A)
				if(!M)return
				var/acc = 100
				if(D.detected)
					acc = 0
					if(D == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [D.name]'*PROTECTING itself!")
						C.battle.PVP_draw_text("[D.name]'*PROTECTING itself!")
					else
						C.pack.draw_give_text(C,"[D.name]'*PROTECTING itself!")
						C.battle.PVP_draw_text("Enemy [D.name]'*PROTECTING itself!")
					sleep(5)



				D.detected = 0
				A.lockedon = 0
				if(D.digging || D.flying)
					acc = 0
				if(!prob(acc))
					if(A == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [A.name]' attack missed!")
						C.battle.PVP_draw_text("[A.name]' attack missed!")
					else
						C.pack.draw_give_text(C,"[A.name]' attack missed!")
						C.battle.PVP_draw_text("Enemy [A.name]' attack missed!")
					sleep(20)
					C.screen -= C.pack.text_window_text
					C.pack.text_window_text.Cut()
					return
				if(charged)power *= 2
				var/list/mods = C.battle.dmg_mod(src,A,D)
				var/dmg = C.battle.damage(src,A,D,M,mods[1],mods[2],att_type)
				C.battle.do_damage(A,D,dmg,SING,att_type,mods[2],M,1)


			type_val(mob/pokemon/P)
				var/val = 0
				var/num = P.HP_DV%4
				if(num == 2 || num == 3)val+=1
				num = P.attack_DV%4
				if(num == 2 || num == 3)val+=2
				num = P.defense_DV%4
				if(num == 2 || num == 3)val+=4
				num = P.speed_DV%4
				if(num == 2 || num == 3)val+=8
				num = P.special_att_DV%4
				if(num == 2 || num == 3)val+=16
				num = P.special_def_DV%4
				if(num == 2 || num == 3)val+=32
				return val
			do_effect(client/C,mob/pokemon/P,effect)
				//Synchronize
				var/mob/pokemon/D = (P == C.battle.P)?(C.battle.E):(C.battle.P)
				switch(effect)
					if(PARA)
						P.status = PARA
						C.battle.draw_level(P)
						C.battle.PVP_draw_level(P)
						if(P == C.battle.E)
							C.pack.draw_give_text(C,"Enemy [P.name]' paralyzed.*Maybe it can# attack.")
							C.battle.PVP_draw_text("[P.name]' paralyzed.*Maybe it can# attack.")
						else
							C.pack.draw_give_text(C,"[P.name]' paralyzed.*Maybe it can# attack.")
							C.battle.PVP_draw_text("Enemy [P.name]' paralyzed.*Maybe it can# attack.")
						sleep(10)

						if(P.ability == "Synchronize")
							if(!(D.status&31) && !(D.sub || D.subbroken) && !safe(C,D) && D.ability != "Limber")
								sleep(10)
								do_effect(C,D,effect)

					if(POIS)
						P.status = POIS
						C.battle.draw_level(P)
						C.battle.PVP_draw_level(P)

						if(P == C.battle.E)
							C.pack.draw_give_text(C,"Enemy [P.name]' poisoned.")
							C.battle.PVP_draw_text("[P.name]' poisoned.")
						else
							C.pack.draw_give_text(C,"[P.name]' poisoned.")
							C.battle.PVP_draw_text("Enemy [P.name]' poisoned.")

						if(P.ability == "Synchronize")
							if(D.type1 == POISON || D.type2 == POISON || D.type1 == STEEL || D.type2 == STEEL)return
							if(D.ability == "Immunity")return
							if(!(D.status&31) && !(D.sub || D.subbroken) && !safe(C,D))
								sleep(10)
								do_effect(C,D,effect)

					if(BURN)
						P.status = BURN
						C.battle.draw_level(P)
						C.battle.PVP_draw_level(P)
						if(P == C.battle.E)
							C.pack.draw_give_text(C,"Enemy [P.name]' burned.")
							C.battle.PVP_draw_text("[P.name]' burned.")
						else
							C.pack.draw_give_text(C,"[P.name]' burned.")
							C.battle.PVP_draw_text("Enemy [P.name]' burned.")

						if(P.ability == "Synchronize")
							if(!(D.status&31) && !safe(C,D) && D.ability != "Water Veil")
								sleep(10)
								do_effect(C,D,effect)
					if(FROZE)
						P.status = FROZE
						C.battle.draw_level(P)
						C.battle.PVP_draw_level(P)
						if(P == C.battle.E)
							C.pack.draw_give_text(C,"Enemy [P.name]' frozen.")
							C.battle.PVP_draw_text("[P.name]' frozen.")
						else
							C.pack.draw_give_text(C,"[P.name]' frozen.")
							C.battle.PVP_draw_text("Enemy [P.name]' frozen.")

						if(P.ability == "Synchronize")
							if(!(D.status&31) && !(D.sub || D.subbroken) && !safe(C,D) && D.ability != "Magma Armor" && D.ability != "Shield Dust" && !C.battle.sunny)
								sleep(10)
								do_effect(C,D,effect)
					if(SLEEP)
						P.status = SLEEP
						P.slpcount = rand(2,5)
						/*********Not sure how early...*******/
						if(P.ability == "Early Bird")P.slpcount = round(P.slpcount/2)
						/*********Not sure how early...*******/
						C.battle.draw_level(P)
						C.battle.PVP_draw_level(P)
						if(P == C.battle.E)
							C.pack.draw_give_text(C,"Enemy [P.name]' put to sleep.")
							C.battle.PVP_draw_text("[P.name]' put to sleep.")
						else
							C.pack.draw_give_text(C,"[P.name]' put to sleep.")
							C.battle.PVP_draw_text("Enemy [P.name]' put to sleep.")

						if(P.ability == "Synchronize")
							var/uproar = 0
							if(D == C.battle.E)
								if(C.battle.emove.name == "UPROAR" && C.battle.emove.turn_counter)
									uproar = 1
							else
								if(C.battle.pmove.name == "UPROAR" && C.battle.pmove.turn_counter)
									uproar = 1

							if(uproar)return
							if(D.ability == "Insomnia" || D.ability == "Vital Spirit")return
							if(!(D.status&31) && !(D.sub || D.subbroken) && !safe(C,D))
								sleep(10)
								do_effect(C,D,effect)

					if("conf")
						P.sstatus |= CONF
						P.concount = rand(2,5)
						if(P == C.battle.E)
							C.pack.draw_give_text(C,"Enemy [P.name]' confused.")
							C.battle.PVP_draw_text("[P.name]' confused.")

						else
							C.pack.draw_give_text(C,"[P.name]' confused.")
							C.battle.PVP_draw_text("Enemy [P.name]' confused.")
			touch_effect(client/C,mob/pokemon/A,mob/pokemon/D)
				//This handles effects when an attack "touches" a pokemon
				var/safe = (A == C.battle.E)?(C.battle.esafe):(C.battle.psafe)
				switch(D.ability)
					if("Flame Body")
						if(A.ability == "Water Veil")return
						if((A.status&31) || safe)return
						do_effect(C,A,BURN)
						sleep(10)
						if(A.ability == "Synchronize")
							if(!(D.status&31) && !safe(C,D) && D.ability != "Water Veil")
								sleep(10)
								do_effect(C,D,BURN)

					if("Static")
						if(A.ability == "Limber")return
						if((A.status&31) || safe)return
						if(!prob(30))return
						do_effect(C,A,PARA)
						sleep(10)
						if(A.ability == "Synchronize")
							if(!(D.status&31) && !(D.sub || D.subbroken) && !safe(C,D) && D.ability != "Limber")
								sleep(10)
								do_effect(C,D,PARA)
					if("Cute Charm")
						if(A.ability == "Oblivious")return
						if(A.gender == D.gender || (A.gender == NEUTER || D.gender == NEUTER))return
						if(A.sstatus&CHARM)return
						if(!prob(30))return
						A.sstatus|=CHARM
						if(A == C.battle.E)
							C.pack.draw_give_text(C,"Enemy [A.name] is attracted to*[D.name]!")
							C.battle.PVP_draw_text("[A.name] is attracted to*Enemy [D.name]!")
						else
							C.pack.draw_give_text(C,"[A.name] is attracted to*Enemy [D.name]!")
							C.battle.PVP_draw_text("Enemy [A.name] is attracted to*[D.name]!")

						sleep(10)
					if("Poison Point")
						if(A.ability == "Immunity")return
						if((A.status&31) || safe)return
						if(!prob(30))return
						do_effect(C,A,POIS)
						sleep(10)
						if(A.ability == "Synchronize")
							if(D.type1 == POISON || D.type2 == POISON || D.type1 == STEEL || D.type2 == STEEL)return
							if(D.ability == "Immunity")return
							if(!(D.status&31) && !(D.sub || D.subbroken) && !safe(C,D))
								sleep(10)
								do_effect(C,D,POIS)
					if("Rough Skin")
						//Like recoil 1/16 damage, I believe
						//Pnly need to return something here as the other options won't kill
						if(!prob(30))return
						A.HP = max(A.HP-round(1/16*A.MAX_HP),0)
						C.battle.draw_hp(A)
						C.battle.PVP_draw_hp(A)
						C.pack.draw_give_text(C,"Rough Skin damages [A.name]!")
						C.battle.PVP_draw_text("Rough Skin damages Enemy [A.name]!")
						sleep(10)
						return 1

					if("Effect Spore")
						//Poison, Para or sleep
						if((A.status&31) || safe)return
						if(!prob(10))return
						var/effect = pick(PARA,POIS,SLEEP,BURN)
						switch(effect)
							if(PARA)
								if(A.ability == "Limber")return
								do_effect(C,A,PARA)
								sleep(10)
								if(A.ability == "Synchronize")
									if(!(D.status&31) && !(D.sub || D.subbroken) && !safe(C,D) && D.ability != "Limber")
										sleep(10)
										do_effect(C,D,effect)
							if(POIS)
								if(A.ability == "Immunity")return
								do_effect(C,A,POIS)
								sleep(10)
								if(A.ability == "Synchronize")
									if(D.type1 == POISON || D.type2 == POISON || D.type1 == STEEL || D.type2 == STEEL)return
									if(D.ability == "Immunity")return
									if(!(D.status&31) && !(D.sub || D.subbroken) && !safe(C,D))
										sleep(10)
										do_effect(C,D,effect)
							if(SLEEP)
								if(A.ability == "Insomnia" || A.ability == "Vital Spirit")return
								do_effect(C,A,SLEEP)
								sleep(10)
								if(A.ability == "Synchronize")
									var/uproar = 0
									if(D == C.battle.E)
										if(C.battle.emove.name == "UPROAR" && C.battle.emove.turn_counter)
											uproar = 1
									else
										if(C.battle.pmove.name == "UPROAR" && C.battle.pmove.turn_counter)
											uproar = 1

									if(uproar)return
									if(D.ability == "Insomnia" || D.ability == "Vital Spirit")return
									if(!(D.status&31) && !(D.sub || D.subbroken) && !safe(C,D))
										sleep(10)
										do_effect(C,D,effect)
							if(BURN)
								if(A.ability == "Water Veil")return
								do_effect(C,A,BURN)
								sleep(10)
								if(A.ability == "Synchronize")
									if(!(D.status&31) && !safe(C,D) && D.ability != "Water Veil")
										sleep(10)
										do_effect(C,D,effect)
					else
						return
			grace(mob/pokemon/P,chance)
				return (P.ability == "Serene Grace")?(chance*2):(chance)
			recoil(client/C,mob/pokemon/A,dmg)
				if(A.ability == "Rock Head")return
				if(C.battle.active_pokemon())
					A.HP = max(A.HP-round(dmg*0.25),0)
					C.battle.draw_hp(A)
					C.pack.draw_give_text(C,"[A.name]' hit with recoil!")
					C.battle.PVP_draw_hp(A)
					C.battle.PVP_draw_text("[A.name]' hit with recoil!")

					sleep(10)

			flinch(client/C,mob/pokemon/A,mob/pokemon/D,chance)
				if(D.HP > 0 && C.battle.first == A && !(D.sub || D.subbroken) && D.ability != "Inner Focus" && !D.recharge)
					if(prob(chance))
						if(D == C.battle.E)
							C.pack.draw_give_text(C,"Enemy [D.name] flinched!")
							C.battle.PVP_draw_text("[D.name] flinched!")

						else
							C.pack.draw_give_text(C,"[D.name] flinched!")
							C.battle.PVP_draw_text("Enemy [D.name] flinched!")

						sleep(10)
						C.screen -= C.pack.text_window_text
						return 1

			poison(client/C,mob/pokemon/P)
				if(P.type1 == POISON || P.type2 == POISON || P.type1 == STEEL || P.type2 == STEEL)
					C.pack.draw_give_text(C,"It won# have any effect.")
					C.battle.PVP_draw_text("It won# have any effect.")
					return
				if(P.ability == "Immunity")
					C.pack.draw_give_text(C,"Immunity prevents poison!")
					C.battle.PVP_draw_text("Immunity prevents poison!")
					return
				if(!(P.status&31) && !(P.sub || P.subbroken) && !safe(C,P))
					//Turn on confusion bit
					do_effect(C,P,POIS)

				else
					C.pack.draw_give_text(C,"But it failed.")
					C.battle.PVP_draw_text("But it failed.")

			confuse(client/C,mob/pokemon/P)
				if(P.ability == "Own Tempo")
					C.pack.draw_give_text(C,"Own Tempo prevents confusion!")
					C.battle.PVP_draw_text("Own Tempo prevents confusion!")
					return

				if(!(P.sstatus&CONF) && !(P.sub || P.subbroken) && !safe(C,P))
					//Turn on confusion bit
					do_effect(C,P,"conf")

				else
					C.pack.draw_give_text(C,"But it failed.")
					C.battle.PVP_draw_text("But it failed.")

			Sleep(client/C,mob/pokemon/P,uproar)
				if(P.ability == "Insomnia" || P.ability == "Vital Spirit")
					C.pack.draw_give_text(C,"[P.ability] prevents sleep!")
					C.battle.PVP_draw_text("[P.ability] prevents sleep!")
					return
				if(!(P.status&31) && !(P.sub || P.subbroken) && !safe(C,P) && !uproar)
					//Turn on confusion bit
					do_effect(C,P,SLEEP)

				else
					C.pack.draw_give_text(C,"But it failed.")
					C.battle.PVP_draw_text("But it failed.")

			paralyze(client/C,mob/pokemon/P)
				if(P.ability == "Limber")
					C.pack.draw_give_text(C,"Limber prevents paralysis!")
					C.battle.PVP_draw_text("Limber prevents paralysis!")
					return
				if(!(P.status&31) && !(P.sub || P.subbroken) && !safe(C,P))
					do_effect(C,P,PARA)
				else
					C.pack.draw_give_text(C,"But it failed.")
					C.battle.PVP_draw_text("But it failed.")
				sleep(10)

			reset()
				//Call this for all moves after battle is over
				usage = 0
				power = initpow
				disabled = 0
				two_turn_timer = 0
				turn_counter = 0
				uses = 0
				unbide = 0
				damage_taken = 0
				flinch = 0

			type_acc(client/C,mob/pokemon/A,mob/pokemon/D)
				var/M = C.battle.type_matchup(src,D,A)
				if(!M)return
				if(!C.battle.accuracy_check(src,A,D))return

				//Succesful attack
				return M

			dmg(client/C,mob/pokemon/A,mob/pokemon/D,_stat,M)
				//dmg mod checks for STAB and crit
				var/list/mods = C.battle.dmg_mod(src,A,D)
				var/dmg = C.battle.damage(src,A,D,M,mods[1],mods[2],_stat)
				//Do damage
				return list(dmg,mods[2])

			effect(client/C,mob/pokemon/A,mob/pokemon/D,no_output,_layer)
				//Do whatever the skill does
				if(!no_output)
					if(A == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [A.name] used [src.name]!",_layer)
						C.battle.PVP_draw_text("[A.name] used [src.name]!",_layer)
					else
						C.pack.draw_give_text(C,"[A.name] used [src.name]!",_layer)
						C.battle.PVP_draw_text("Enemy [A.name] used [src.name]!",_layer)
				if(disabled)
					sleep(10)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed.")
					sleep(10)
					return 1
				sleep(10)
				return 0

			field_effect(client/C)
		var
			tmnumber = 0
			hmnumber = 0
			disabled = 0
			usedppup = 0
			initPP
			power
			initpow
			accuracy
			PP
			max_PP
			_type
			inc_crit = 0
			usage = 0
			two_turn_timer = 0
			//For moves that span multiple turns
			turn_counter
			uses = 0
			//For counter/mirror coat
			damage_taken
			unbide = 0
			snatchable = 0
			//Only for focus punch
			flinch = 0
			//Non-power attacks
			an_attack = 0
/************************BUG*************************************/
		fury_cutter
			name = "FURY CUTTER"
			power = 10
			accuracy = 95
			PP = 20
			max_PP = 20
			_type = BUG
			desc = "Successive hits*raise power."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())
					power = 10
					turn_counter = 0
					return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(!turn_counter)
					power = 10
					turn_counter = 4

				else
					power *= 2
					turn_counter--

				//world << power
				//world << turn_counter

				var/M = type_acc(C,A,D)
				if(!M)
					power = 10
					turn_counter = 0
					return

				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text






		leech_life
			name = "LEECH LIFE"
			power = 20
			accuracy = 100
			PP = 15
			max_PP = 15
			_type = BUG
			desc = "Steals 1/2 of the*damage inflicted."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return

				var/list/dmg = dmg(C,A,D,ATK,M)
				var/suck = (dmg[1] > D.HP)?(max(round(D.HP/2),1)):(max(round(dmg[1]/2),1))
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)

				sleep(10)

				if(D.ability == "Liquid Ooze")
					A.HP = max(A.HP-suck,0)
				else
					A.HP = min(A.HP+suck,A.MAX_HP)
				C.battle.draw_hp(A)
				C.battle.PVP_draw_hp(A)
				if(D == C.battle.E)
					C.pack.draw_give_text(C,"Sucked health from Enemy [D.name]")
					C.battle.PVP_draw_text("Sucked health from [D.name]")
				else
					C.pack.draw_give_text(C,"Sucked health from [D.name]")
					C.battle.PVP_draw_text("Sucked health from Enemy [D.name]")
				sleep(10)
				if(A.HP > 0)
					if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text
				if(A.HP <= 0)return 2

		signal_beam
			name = "SIGNAL BEAM"
			power = 75
			accuracy = 100
			PP = 15
			max_PP = 15
			_type = BUG
			desc = "An attack that may*cause confusion."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				//If target is alive and can lower, do it
				if(D.HP > 0 && !(D.sstatus&CONF) && !(D.sub || D.subbroken) && D.ability != "Shield Dust" && !safe(C,D))
					//Turn on confusion bit
					if(prob(grace(A,9.8)))
						do_effect(C,D,"conf")

				sleep(10)
				C.screen -= C.pack.text_window_text

		silver_wind
			name = "SILVER WIND"
			power = 60
			accuracy = 100
			PP = 5
			max_PP = 5
			_type = BUG
			desc = "An attack that may*raise all stats."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				if(D.HP > 0)
					if(prob(grace(A,9.8)))
						A.strmod = min(A.strmod+1,6)
						A.defmod = min(A.defmod+1,6)
						A.aglmod = min(A.aglmod+1,6)
						A.satkmod = min(A.satkmod+1,6)
						A.sdefmod = min(A.sdefmod+1,6)
						if(A == C.battle.E)
							C.pack.draw_give_text(C,"Enemy [A.name]' abilities rose!")
							C.battle.PVP_draw_text("[A.name]' abilities rose!")
						else
							C.pack.draw_give_text(C,"[A.name]' abilities rose!")
							C.battle.PVP_draw_text("Enemy [A.name]' abilities rose!")
				sleep(10)
				//Need to check for raised stats, but how much?
				C.screen -= C.pack.text_window_text

		megahorn
			name = "MEGAHORN"
			power = 120
			accuracy = 85
			PP = 10
			max_PP = 10
			_type = BUG
			desc = "A powerful charge*attack."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text



		pin_missile
			name = "PIN MISSILE"
			power = 14
			accuracy = 85
			PP = 20
			max_PP = 20
			_type = BUG
			desc = "Fires pins that*strike 2-5 times."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				mult_hits(C,A,D,2,5,ATK)
				sleep(10)
				C.screen -= C.pack.text_window_text

		twineedle
			name = "TWINEEDLE"
			power = 25
			accuracy = 100
			PP = 20
			max_PP = 20
			_type = BUG
			desc = "Jabs the foe twice*with stingers."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/times = mult_hits(C,A,D,2,2,ATK)

				sleep(10)
				if(!times)
					if(D.type1 != POISON && D.type2 != POISON && D.type1 != STEEL && D.type2 != STEEL)
						if(D.HP > 0 && !(D.status&31) && !(D.sub || D.subbroken) && !safe(C,D) && D.ability != "Immunity")
							if(prob(grace(A,19.9)))
								do_effect(C,D,POIS)


				sleep(10)
				C.screen -= C.pack.text_window_text

/*************************END BUG********************************/

/************************DARK***********************************/
		bite
			name = "BITE"
			power = 60
			accuracy = 100
			PP = 25
			max_PP = 25
			_type = DARK
			desc = "An attack that may*cause flinching."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,SATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,SATK,dmg[2],M,1)
				//Check for flinching
				sleep(10)
				if(flinch(C,A,D,grace(A,29.7)))return 1

				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text


		crunch
			name = "CRUNCH"
			power = 80
			accuracy = 100
			PP = 15
			max_PP = 15
			_type = DARK
			desc = "An attack that may*lower SPCL. DEF."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,SATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,SATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				if(D.HP > 0 && D.sdefmod > -6 && !D.mist && !(D.sub || D.subbroken) && !(D.ability == "Clear Body" || D.ability == "White Smoke"))
					if(prob(grace(A,29.7)))
						D.sdefmod--
						if(D == C.battle.E)
							C.pack.draw_give_text(C,"Enemy [D.name]'*SPECIAL DEFENSE fell.")
							C.battle.PVP_draw_text("[D.name]'*SPECIAL DEFENSE fell.")
						else
							C.pack.draw_give_text(C,"[D.name]'*SPECIAL DEFENSE fell.")
							C.battle.PVP_draw_text("Enemy [D.name]'*SPECIAL DEFENSE fell.")

						sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text

		faint_attack  //Never misses
			name = "FAINT ATTACK"
			power = 60
			accuracy = 100
			PP = 20
			max_PP = 20
			_type = DARK
			desc = "An attack that*never misses."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				never_miss(C,A,D,SATK)
				sleep(10)

		pursuit
			name = "PURSUIT"
			power = 40
			accuracy = 100
			PP = 20
			max_PP = 20
			_type = DARK
			desc = "Heavily strikes*switching POK@MON."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				//If opponent switches do damage double
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,SATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,SATK,dmg[2],M,1)
				power = 40
				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text

		thief
			name = "THIEF"
			power = 40
			accuracy = 100
			PP = 10
			max_PP = 10
			_type = DARK
			desc = "An attack that may*steal a held item."
			tmnumber = 46
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,SATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,SATK,dmg[2],M,1)

				sleep(10)
				if(D.held && !A.held && !(D.sub || D.subbroken) && D.ability != "Sticky Hold")
					A.held = D.held
					D.held = null
					if(A == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [A.name] took*[D.name]' [A.held].")
						C.battle.PVP_draw_text("[A.name] took*Enemy [D.name]' [A.held].")
					else
						C.pack.draw_give_text(C,"[A.name] took*Enemy [D.name]' [A.held].")
						C.battle.PVP_draw_text("Enemy [A.name]took*[D.name]' [A.held].")

				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text

		knock_off
			name = "KNOCK OFF"
			power = 20
			accuracy = 100
			PP = 20
			max_PP = 20
			_type = DARK
			desc = "An attack that*removes held item."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,SATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,SATK,dmg[2],M,1)
				sleep(10)
				if(D.held && !A.held && !(D.sub || D.subbroken) && D.ability != "Sticky Hold")
					D.held.knockedoff = 1
					if(A == C.battle.E)
						C.pack.draw_give_text(C,"[D.name]' [D.held]*was knocked away.")
						C.battle.PVP_draw_text("Enemy [D.name]' [D.held]*was knocked away.")
					else
						C.pack.draw_give_text(C,"Enemy [D.name]' [D.held]*was knocked away.")
						C.battle.PVP_draw_text("[D.name]' [D.held]*was knocked away.")


				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text
/****************************END DARK************************/

/***********************DRAGON*******************************/
		dragon_claw
			name = "DRAGON CLAW"
			power = 80
			accuracy = 100
			PP = 15
			max_PP = 15
			_type = DRAGON
			desc = "A dragon claw*attack."
			tmnumber = 2
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,SATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,SATK,dmg[2],M,1)

				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text

		dragonbreath
			name = "DRAGONBREATH"
			power = 60
			accuracy = 100
			PP = 20
			max_PP = 20
			_type = DRAGON
			desc = "A strong breath*attack."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,SATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,SATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				if(D.HP > 0 && !(D.status&31) && !(D.sub || D.subbroken) && !safe(C,D) && D.ability != "Limber" && D.ability != "Shield Dust")
					if(prob(grace(A,29.7)))
						do_effect(C,D,PARA)
				sleep(10)
				C.screen -= C.pack.text_window_text

		outrage
			name = "OUTRAGE"
			power = 90
			accuracy = 100
			PP = 15
			max_PP = 15
			_type = DRAGON
			desc = "Works 2-3 turns*and confuses user."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())
					turn_counter = 0
					return
				if(!turn_counter)
					PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
					turn_counter = rand(2,3)
				else
					turn_counter--

				var/M = type_acc(C,A,D)
				if(!M)
					turn_counter = 0
					if(!(A.sstatus&CONF) && A.ability != "Own Tempo" && !safe(C,A))
						do_effect(C,A,"conf")
					sleep(10)
					return
				//Move finished
				var/list/dmg = dmg(C,A,D,SATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,SATK,dmg[2],M,1)
				if(!turn_counter)
					if(!(A.sstatus&CONF) && A.ability != "Own Tempo" && !safe(C,A))
						sleep(10)
						do_effect(C,A,"conf")

				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text

		twister
			name = "TWISTER"
			power = 40
			accuracy = 100
			PP = 20
			max_PP = 20
			_type = DRAGON
			desc = "Whips up a tornado*to attack."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				power = (D.flying)?(power*2):(power)
				var/list/dmg = dmg(C,A,D,SATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,SATK,dmg[2],M,1)
				power = 40
				//Check for flinching
				sleep(10)
				if(flinch(C,A,D,grace(A,19.9)))return 1

				sleep(10)
				C.screen -= C.pack.text_window_text
/***************************END DRAGON***********************/

/*************************ELECTRIC***************************/

		spark
			name = "SPARK"
			power = 65
			accuracy = 100
			PP = 20
			max_PP = 20
			_type = ELECTRIC
			desc = "An attack that may*cause paralysis."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				if(A.charged)
					power *= 2
					A.charged = 0

				var/list/dmg = dmg(C,A,D,SATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,SATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				power = 65
				sleep(10)
				if(D.HP > 0 && !(D.status&31) && !(D.sub || D.subbroken) && !safe(C,D) && D.ability != "Limber" && D.ability != "Shield Dust")
					if(prob(grace(A,29.7)))
						do_effect(C,D,PARA)
				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text

		thunder
			name = "THUNDER"
			power = 120
			accuracy = 70
			PP = 10
			max_PP = 10
			_type = ELECTRIC
			desc = "An attack that may*cause paralysis."
			tmnumber = 25
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = C.battle.type_matchup(src,D,A)
				if(!M)return
				accuracy = 70
				if(A.ability != "Air Lock" && D.ability != "Air Lock" && A.ability != "Cloud Nine" && D.ability != "Cloud Nine")
					if(C.battle.sunny)
						accuracy = 50
					else if(C.battle.rainy)
						accuracy = 100

				if(!C.battle.accuracy_check(src,A,D))return
				//dmg mod checks for STAB and crit
				power = (D.flying)?(power*2):(power)
				if(A.charged)
					power *= 2
					A.charged = 0
				var/list/mods = C.battle.dmg_mod(src,A,D)
				var/dmg = C.battle.damage(src,A,D,M,mods[1],mods[2],1)
				C.battle.do_damage(A,D,dmg,SING,SATK,mods[2],M,1)
				//Do damage
				power = 120
				sleep(10)
				//If target is alive and can lower, do it
				if(D.HP > 0 && !(D.status&31) && !(D.sub || D.subbroken) && !safe(C,D) && D.ability != "Limber" && D.ability != "Shield Dust")
					if(prob(grace(A,29.7)))
						do_effect(C,D,PARA)
				sleep(10)
				C.screen -= C.pack.text_window_text

		thunderbolt
			name = "THUNDERBOLT"
			power = 95
			accuracy = 100
			PP = 15
			max_PP = 15
			_type = ELECTRIC
			desc = "An attack that may*cause paralysis."
			tmnumber = 24
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				if(A.charged)
					power *= 2
					A.charged = 0
				var/list/dmg = dmg(C,A,D,SATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,SATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				power = 95
				sleep(10)
				if(D.HP > 0 && !(D.status&31) && !(D.sub || D.subbroken) && !safe(C,D) && D.ability != "Limber" && D.ability != "Shield Dust")
					if(prob(grace(A,9.8)))
						do_effect(C,D,PARA)
				sleep(10)
				C.screen -= C.pack.text_window_text

		thunderpunch
			name = "THUNDERPUNCH"
			power = 75
			accuracy = 100
			PP = 15
			max_PP = 15
			_type = ELECTRIC
			desc = "An electric punch.*It may paralyze."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				if(A.charged)
					power *= 2
					A.charged = 0

				var/list/dmg = dmg(C,A,D,SATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,SATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				power = 75
				sleep(10)
				if(D.HP > 0 && !(D.status&31) && !(D.sub || D.subbroken) && !safe(C,D) && D.ability != "Limber" && D.ability != "Shield Dust")
					if(prob(grace(A,9.8)))
						do_effect(C,D,PARA)
				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text

		shock_wave  //Never misses
			name = "SHOCK WAVE"
			power = 60
			accuracy = 100
			PP = 20
			max_PP = 20
			_type = ELECTRIC
			desc = "An attack that*never misses."
			tmnumber = 34
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				never_miss(C,A,D,SATK,A.charged)
				power = 60
				sleep(10)

		thundershock
			name = "THUNDERSHOCK"
			power = 40
			accuracy = 100
			PP = 30
			max_PP = 30
			_type = ELECTRIC
			desc = "An attack that may*cause paralysis."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				if(A.charged)
					power *= 2
					A.charged = 0

				var/list/dmg = dmg(C,A,D,SATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,SATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				power = 40
				sleep(10)
				if(D.HP > 0 && !(D.status&31) && !(D.sub || D.subbroken) && !safe(C,D) && D.ability != "Limber" && D.ability != "Shield Dust")
					if(prob(grace(A,9.8)))
						do_effect(C,D,PARA)
				sleep(10)
				C.screen -= C.pack.text_window_text

		thunder_wave
			name = "THUNDER WAVE"
			power = 0
			accuracy = 100
			PP = 20
			max_PP = 20
			_type = ELECTRIC
			desc = "An attack that may*cause paralysis."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				//Need to check for ground pokemon
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(D.type1 == GROUND || D.type2 == GROUND)
					C.pack.draw_give_text(C,"It won# have any effect.")
					C.battle.PVP_draw_text("It won# have any effect.")
					sleep(10)
					return

				if(!C.battle.accuracy_check(src,A,D))return
				//dmg mod checks for STAB and crit
				var/obj/attack/last = (D == C.battle.E)?(C.battle.lastemove):(C.battle.lastpmove)
				if(D == C.battle.first && istype(last,/obj/attack/magic_coat))
					C.pack.draw_give_text(C,"MAGIC COAT reflects the attack!")
					C.battle.PVP_draw_text("MAGIC COAT reflects the attack!")
					sleep(5)
					if(A.type1 == GROUND || A.type2 == GROUND)
						C.pack.draw_give_text(C,"It won# have any effect.")
						C.battle.PVP_draw_text("It won# have any effect.")
						sleep(10)
						return
					paralyze(C,A)
				else
					paralyze(C,D)


				sleep(10)
				C.screen -= C.pack.text_window_text
		volt_tackle
			name = "VOLT TACKLE"
			power = 120
			accuracy = 100
			PP = 15
			max_PP = 15
			_type = ELECTRIC
			desc = "A tackle that also*hurts the user."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				if(A.charged)
					power *= 2
					A.charged = 0

				var/list/dmg = dmg(C,A,D,SATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,SATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				power = 120
				sleep(10)
				recoil(C,A,dmg[1])
				if(A.HP > 0)
					if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text

				if(A.HP <= 0)return 2

		zap_cannon
			name = "ZAP CANNON"
			power = 100
			accuracy = 50
			PP = 5
			max_PP = 5
			_type = ELECTRIC
			desc = "An attack that*always paralyzes."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				if(A.charged)
					power *= 2
					A.charged = 0
				var/list/dmg = dmg(C,A,D,SATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,SATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				power = 100
				sleep(10)
				if(D.HP > 0 && !(D.status&31) && !(D.sub || D.subbroken) && !safe(C,D) && D.ability != "Limber" && D.ability != "Shield Dust")
					do_effect(C,D,PARA)
				sleep(10)
				C.screen -= C.pack.text_window_text

/******************************END ELECTRIC***********************/

/******************************FIGHTING*************************/
		revenge
			name = "REVENGE"
			power = 60
			accuracy = 100
			PP = 10
			max_PP = 10
			_type = FIGHTING
			desc = "Stronger if user*takes damage."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				power = 60
				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text

		sky_uppercut
			name = "SKY UPPERCUT"
			power = 85
			accuracy = 90
			PP = 15
			max_PP = 15
			_type = FIGHTING
			desc = "Can hit flying*POK@MON."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = C.battle.type_matchup(src,D,A)
				if(!M)return
				var/acc
				if(A.foresight)
					acc = ((accuracy/100) * (A.accuracy/100))*100
				else
					acc = ((accuracy/100) * (A.accuracy*acc_mod["[A.amod]"]/100) * (evd_mod["[D.emod]"]))*100

				if(D.detected)
					acc = 0
					if(D == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [D.name]'*PROTECTING itself!")
						C.battle.PVP_draw_text("[D.name]'*PROTECTING itself!")

					else
						C.pack.draw_give_text(C,"[D.name]'*PROTECTING itself!")
						C.battle.PVP_draw_text("Enemy [D.name]'*PROTECTING itself!")
					sleep(5)

				if(A.lockedon && !D.detected)
					acc = 100

				if(D.digging)
					acc = 0

				D.detected = 0
				A.lockedon = 0
				if(!prob(acc))
					if(A == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [A.name]' attack missed!")
						C.battle.PVP_draw_text("[A.name]' attack missed!")
					else
						C.pack.draw_give_text(C,"[A.name]' attack missed!")
						C.battle.PVP_draw_text("Enemy [A.name]' attack missed!")
					sleep(20)
					C.screen -= C.pack.text_window_text
					C.pack.text_window_text.Cut()
					return

				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text

		brick_break
			name = "BRICK BREAK"
			power = 75
			accuracy = 100
			PP = 15
			max_PP = 15
			_type = FIGHTING

			desc = "Cuts through*REFLECT,L.SCREEN."
			tmnumber = 31
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				if(D == C.battle.E)
					C.battle.ereflect = 0
					C.battle.elscreen = 0
				else
					C.battle.preflect = 0
					C.battle.plscreen = 0

				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)

				sleep(10)
				if(D.HP > 0)
					if(D == C.battle.E && (C.battle.ereflect || C.battle.elscreen))
						C.pack.draw_give_text(C,"[D.name]' barriers are gone!")
						C.battle.PVP_draw_text("[D.name]' barriers are gone!")
					else if(D == C.battle.P && (C.battle.preflect || C.battle.plscreen))
						C.pack.draw_give_text(C,"[D.name]' barriers are gone!")
						C.battle.PVP_draw_text("[D.name]' barriers are gone!")

				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text



		arm_thrust
			name = "ARM THRUST"
			power = 15
			accuracy = 100
			PP = 20
			max_PP = 20
			_type = FIGHTING

			desc = "Arm thrusts that*strike 2-5 times."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				mult_hits(C,A,D,2,5,ATK)
				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text

		cross_chop
			name = "CROSS CHOP"
			power = 100
			accuracy = 80
			PP = 5
			max_PP = 5
			_type = FIGHTING
			desc = "Has a high crit-*cal hit ratio."
			inc_crit = 2
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				//If target is alive and can lower, do it

				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text

		superpower
			name = "SUPERPOWER"
			power = 120
			accuracy = 100
			PP = 5
			max_PP = 5
			_type = FIGHTING
			desc = "Lowers user'*ATTACK,DEFENSE."

			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				if(A.strmod != -6 && A.defmod != -6)
					C.pack.draw_give_text(C,"[A.name]'*ATTACK and DEFENSE fell!")
					C.battle.PVP_draw_text("[A.name]'*ATTACK and DEFENSE fell!")
					if(A.ability != "Hyper Cutter")
						A.strmod = max(A.strmod-1,-6)
					A.defmod = max(A.defmod-1,-6)
				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text

		double_kick
			name = "DOUBLE KICK"
			power = 30
			accuracy = 100
			PP = 30
			max_PP = 30
			_type = FIGHTING
			desc = "A double kicking*attack."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				mult_hits(C,A,D,2,2,ATK)
				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text

		dynamicpunch
			name = "DYNAMICPUNCH"
			power = 100
			accuracy = 50
			PP = 5
			max_PP = 5
			_type = FIGHTING
			desc = "An attack that*always confuses."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				if(D.HP > 0 && !(D.sstatus&CONF) && !(D.sub || D.subbroken) && D.ability != "Shield Dust"  && D.ability != "Own Tempo" && !safe(C,D))
					//Turn on confusion bit
					do_effect(C,D,"conf")

					sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text

		focus_punch
			name = "FOCUS PUNCH"
			power = 150
			accuracy = 100
			PP = 20
			max_PP = 20
			_type = FIGHTING
			desc = "User flinches if*attacks second."
			tmnumber = 1
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				//If target is alive and can lower, do it

				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text

		hi_jump_kick
			name = "HI-JUMP KICK"
			power = 85
			accuracy = 90
			PP = 20
			max_PP = 20
			_type = FIGHTING
			desc = "May miss and hurt*the user."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = C.battle.type_matchup(src,D,A)
				if(!M)return
				var/list/mods = C.battle.dmg_mod(src,A,D)
				var/dmg = C.battle.damage(src,A,D,M,mods[1],mods[2],0)
				var/Acc = C.battle.accuracy_check(src,A,D)
				if(!Acc)
					if(A == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [A.name] crashed down.")
						C.battle.PVP_draw_text("[A.name] crashed down.")
					else
						C.pack.draw_give_text(C,"[A.name] crashed down.")
						C.battle.PVP_draw_text("Enemy [A.name] crashed down.")

					A.HP = max(A.HP - round(0.125*dmg),0)

					//Check for A death
					C.battle.draw_hp(A)
					C.battle.PVP_draw_hp(A)


				else
					C.battle.do_damage(A,D,dmg,SING,ATK,mods[2],M,1)


				sleep(10)
				if(A.HP > 0)
					if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text

				if(A.HP <= 0)return 2

		jump_kick
			name = "JUMP KICK"
			power = 70
			accuracy = 95
			PP = 25
			max_PP = 25
			_type = FIGHTING
			desc = "May miss, damaging*the user."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = C.battle.type_matchup(src,D,A)
				if(!M)return
				var/list/mods = C.battle.dmg_mod(src,A,D)
				var/dmg = C.battle.damage(src,A,D,M,mods[1],mods[2],0)
				var/Acc = C.battle.accuracy_check(src,A,D)
				if(!Acc)
					if(A == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [A.name] crashed down.")
						C.battle.PVP_draw_text("[A.name] crashed down.")
					else
						C.pack.draw_give_text(C,"[A.name] crashed down.")
						C.battle.PVP_draw_text("Enemy [A.name] crashed down.")

					A.HP = max(A.HP - round(0.125*dmg),0)

					//Check for A death
					C.battle.draw_hp(A)
					C.battle.PVP_draw_hp(A)


				else
					C.battle.do_damage(A,D,dmg,SING,ATK,mods[2],M,1)

				sleep(10)
				if(A.HP > 0)
					if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text
				if(A.HP <= 0)return 2

		karate_chop
			name = "KARATE CHOP"
			power = 50
			accuracy = 100
			PP = 25
			max_PP = 25
			_type = FIGHTING
			desc = "Has a high crit-*cal hit ratio."
			inc_crit = 2
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text

		low_kick
			name = "LOW KICK"
			power = 50
			accuracy = 90
			PP = 20
			max_PP = 20
			_type = FIGHTING
			desc = "An attack that may*cause flinching."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				//Check for flinching
				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				if(flinch(C,A,D,grace(A,29.7)))return 1

		mach_punch
			name = "MACH PUNCH"
			power = 40
			accuracy = 100
			PP = 30
			max_PP = 30
			_type = FIGHTING
			desc = "A fast punch that*lands first."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text

		reversal
			name = "REVERSAL"
			an_attack = 1
			power = 0
			accuracy = 100
			PP = 15
			max_PP = 15
			_type = FIGHTING
			desc = "Stronger if the*user' HP is low."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = C.battle.type_matchup(src,D,A)
				if(!M)return
				if(!C.battle.accuracy_check(src,A,D))return
				//dmg mod checks for STAB and crit
				var/list/mods = C.battle.dmg_mod(src,A,D)
				if(A.HP >= 0.668*A.MAX_HP)
					power = 20
				else if(A.HP >= 0.354*A.MAX_HP && A.HP < 0.668*A.MAX_HP)
					power = 40
				else if(A.HP >= 0.208*A.MAX_HP && A.HP < 0.354*A.MAX_HP)
					power = 80
				else if(A.HP >= 0.104*A.MAX_HP && A.HP < 0.208*A.MAX_HP)
					power = 100
				else if(A.HP >= 0.042*A.MAX_HP && A.HP < 0.104*A.MAX_HP)
					power = 150
				else if(A.HP < 0.042*A.MAX_HP)
					power = 200

				var/dmg = C.battle.damage(src,A,D,M,mods[1],mods[2],0)
				C.battle.do_damage(A,D,dmg,SING,ATK,mods[2],M,1)

				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text

		rock_smash
			name = "ROCK SMASH"
			power = 20
			accuracy = 100
			PP = 15
			max_PP = 15
			_type = FIGHTING
			desc = "An attack that may*lower DEFENSE."
			hmnumber = 6
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				if(D.HP > 0 && D.defmod > -6 && !D.mist && !(D.sub || D.subbroken) && !(D.ability == "Clear Body" || D.ability == "White Smoke"))
					if(prob(grace(A,49.6)))
						D.defmod--
						if(D == C.battle.E)
							C.pack.draw_give_text(C,"Enemy [D.name]' DEFENSE fell.")
							C.battle.PVP_draw_text("[D.name]' DEFENSE fell.")
						else
							C.pack.draw_give_text(C,"[D.name]' DEFENSE fell.")
							C.battle.PVP_draw_text("Enemy [D.name]' DEFENSE fell.")
				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2

		rolling_kick
			name = "ROLLING KICK"
			power = 60
			accuracy = 85
			PP = 15
			max_PP = 15
			_type = FIGHTING
			desc = "A fast, spinning*kick."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				//Check for flinching
				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				if(flinch(C,A,D,grace(A,29.7)))return 1

		seismic_toss
			name = "SEISMIC TOSS"
			an_attack = 1
			power = 0
			accuracy = 100
			PP = 20
			max_PP = 20
			_type = FIGHTING
			desc = "A gravity-fed throw*that causes damage*matching the user'*level."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = C.battle.type_matchup(src,D,A)
				if(!M)return
				if(!C.battle.accuracy_check(src,A,D))return
				var/dmg = A.level
				C.battle.do_damage(A,D,dmg,SING,0,0,1,0)
				//Do damage
				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text

		submission
			name = "SUBMISSION"
			power = 80
			accuracy = 80
			PP = 25
			max_PP = 25
			_type = FIGHTING
			desc = "An attack that al-*so hurts the user."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)

				sleep(10)
				//Only take recoil if there are opposing pokemon left to fight
				recoil(C,A,dmg[1])
				if(A.HP > 0)
					if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text
				if(A.HP <= 0)return 2

		triple_kick
			name = "TRIPLE KICK"
			power = 10
			accuracy = 90
			PP = 10
			max_PP = 10
			_type = FIGHTING
			desc = "Hits three times*with rising power."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = C.battle.type_matchup(src,D,A)
				if(!M)return
				if(!C.battle.accuracy_check(src,A,D))return
				//dmg mod checks for STAB and crit
				var/list/mods = C.battle.dmg_mod(src,A,D)
				var/times = rand(1,3)
				var/stimes = times
				power = 10
				while(times)
					var/dmg = C.battle.damage(src,A,D,M,mods[1],mods[2],0)
					C.battle.do_damage(A,D,dmg,SING,ATK,mods[2],M,1)
				//Do damage

					//Might be dead...
					if(D.HP <= 0)
						break
					sleep(10)
					mods.Cut()
					mods = C.battle.dmg_mod(src,A,D)
					times--
					power += 10

				sleep(10)
				if(!times)
					//The move executed fully
					C.pack.draw_give_text(C,"Hit [stimes] time(s)!")
					C.battle.PVP_draw_text("Hit [stimes] time(s)!")
				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text

		vital_throw  //Comes last, but never misses
			name = "VITAL THROW"
			power = 70
			accuracy = 100
			PP = 10
			max_PP = 10
			_type = FIGHTING
			desc = "A 2nd-strike move*that never misses."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = C.battle.type_matchup(src,D,A)
				if(!M)return
				var/acc = 100
				if(D.detected)
					acc = 0
					if(D == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [D.name]'*PROTECTING itself!")
						C.battle.PVP_draw_text("[D.name]'*PROTECTING itself!")
					else
						C.pack.draw_give_text(C,"[D.name]'*PROTECTING itself!")
						C.battle.PVP_draw_text("Enemy [D.name]'*PROTECTING itself!")
					sleep(5)


				if(D.digging || D.flying)
					acc = 0
				D.detected = 0
				A.lockedon = 0
				if(!prob(acc))
					if(A == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [A.name]' attack missed!")
						C.battle.PVP_draw_text("[A.name]' attack missed!")
					else
						C.pack.draw_give_text(C,"[A.name]' attack missed!")
						C.battle.PVP_draw_text("Enemy [A.name]' attack missed!")
					sleep(20)
					C.screen -= C.pack.text_window_text
					C.pack.text_window_text.Cut()
					return

				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				//dmg mod checks for STAB and crit

				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text


/*********************************END FIGHTING*************/
/**************************FIRE*********************/
		ember
			name = "EMBER"
			power = 40
			accuracy = 100
			PP = 25
			max_PP = 25
			_type = FIRE
			desc = "An attack that may*inflict a burn."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				if(A.charged)
					power *= 2
					A.charged = 0
				var/list/dmg = dmg(C,A,D,SATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,SATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				power = initpow
				sleep(10)
				if(D.HP > 0 && !(D.status&31) && !safe(C,D) && D.ability != "Water Veil" && D.ability != "Shield Dust")
					//Turn on confusion bit
					if(prob(grace(A,9.8)))
						do_effect(C,D,BURN)

				if(D.HP > 0 && (D.status&FROZE))
					sleep(10)
					D.status = 0
					C.battle.draw_level(D)
					C.battle.PVP_draw_level(D)
					if(D == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [D.name]' thawed out!")
						C.battle.PVP_draw_text("[D.name]' thawed out!")
					else
						C.pack.draw_give_text(C,"[D.name]' thawed out!")
						C.battle.PVP_draw_text("Enemy [D.name]' thawed out!")

				sleep(10)
				C.screen -= C.pack.text_window_text

		fire_blast
			name = "FIRE BLAST"
			power = 120
			accuracy = 85
			PP = 5
			max_PP = 5
			_type = FIRE
			desc = "An attack that*may cause a burn."
			tmnumber = 38
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				if(A.charged)
					power *= 2
					A.charged = 0
				var/list/dmg = dmg(C,A,D,SATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,SATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				power = initpow
				sleep(10)
				if(D.HP > 0 && !(D.status&31) && !safe(C,D) && D.ability != "Water Veil" && D.ability != "Shield Dust")
					//Turn on confusion bit
					if(prob(grace(A,9.8)))
						do_effect(C,D,BURN)

				if(D.HP > 0 && (D.status&FROZE))
					sleep(10)
					D.status = 0
					C.battle.draw_level(D)
					C.battle.PVP_draw_level(D)
					if(D == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [D.name]' thawed out!")
						C.battle.PVP_draw_text("[D.name]' thawed out!")
					else
						C.pack.draw_give_text(C,"[D.name]' thawed out!")
						C.battle.PVP_draw_text("Enemy [D.name]' thawed out!")

				sleep(10)
				C.screen -= C.pack.text_window_text

		fire_punch
			name = "FIRE PUNCH"
			power = 75
			accuracy = 100
			PP = 15
			max_PP = 15
			_type = FIRE
			desc = "A fiery punch. May*cause a burn."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				if(A.charged)
					power *= 2
					A.charged = 0
				var/list/dmg = dmg(C,A,D,SATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,SATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				power = initpow
				sleep(10)
				if(D.HP > 0 && !(D.status&31) && !safe(C,D) && D.ability != "Water Veil" && D.ability != "Shield Dust")
					//Turn on confusion bit
					if(prob(grace(A,9.8)))
						do_effect(C,D,BURN)

				if(D.HP > 0 && (D.status&FROZE))
					sleep(10)
					D.status = 0
					C.battle.draw_level(D)
					C.battle.PVP_draw_level(D)
					if(D == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [D.name]' thawed out!")
						C.battle.PVP_draw_text("[D.name]' thawed out!")
					else
						C.pack.draw_give_text(C,"[D.name]' thawed out!")
						C.battle.PVP_draw_text("Enemy [D.name]' thawed out!")

				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text

		fire_spin
			name = "FIRE SPIN"
			power = 15
			accuracy = 70
			PP = 15
			max_PP = 15
			_type = FIRE
			desc = "Traps foe in fire*for 2-5 turns."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				if(A.charged)
					power *= 2
					A.charged = 0
				var/list/dmg = dmg(C,A,D,SATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,SATK,dmg[2],M,1)
				power = initpow
				sleep(10)
				if(D == C.battle.E)
					C.pack.draw_give_text(C,"Enemy [D.name] was trapped.")
					C.battle.PVP_draw_text("[D.name] was trapped.")
				else
					C.pack.draw_give_text(C,"[D.name] was trapped.")
					C.battle.PVP_draw_text("Enemy [D.name] was trapped.")

				if(D.HP > 0 && (D.status&FROZE))
					sleep(10)
					D.status = 0
					C.battle.draw_level(D)
					C.battle.PVP_draw_level(D)
					if(D == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [D.name]' thawed out!")
						C.battle.PVP_draw_text("[D.name]' thawed out!")
					else
						C.pack.draw_give_text(C,"[D.name]' thawed out!")
						C.battle.PVP_draw_text("Enemy [D.name]' thawed out!")
				D.wrapped = rand(2,5)
				sleep(10)

		blast_burn
			name = "BLAST BURN"
			power = 150
			accuracy = 90
			PP = 5
			max_PP = 5
			_type = FIRE
			desc = "1st turn: Attack*2nd turn: Rest"
			tmnumber = 48
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				if(A.charged)
					power *= 2
					A.charged = 0
				var/list/dmg = dmg(C,A,D,SATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,SATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				A.recharge = 1
				power = initpow
				if(D.HP > 0 && (D.status&FROZE))
					sleep(10)
					D.status = 0
					C.battle.draw_level(D)
					C.battle.PVP_draw_level(D)
					if(D == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [D.name]' thawed out!")
						C.battle.PVP_draw_text("[D.name]' thawed out!")
					else
						C.pack.draw_give_text(C,"[D.name]' thawed out!")
						C.battle.PVP_draw_text("Enemy [D.name]' thawed out!")

				sleep(10)
				C.screen -= C.pack.text_window_text

		blaze_kick
			name = "BLAZE KICK"
			power = 85
			accuracy = 90
			PP = 10
			max_PP = 10
			_type = FIRE
			desc = "An attack that may*inflict a burn."
			inc_crit = 2
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				if(A.charged)
					power *= 2
					A.charged = 0
				var/list/dmg = dmg(C,A,D,SATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,SATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				power = initpow
				sleep(10)
				if(D.HP > 0 && !(D.status&31) && !safe(C,D) && D.ability != "Water Veil" && D.ability != "Shield Dust")
					//Turn on confusion bit
					if(prob(grace(A,9.8)))
						do_effect(C,D,BURN)

				if(D.HP > 0 && (D.status&FROZE))
					sleep(10)
					D.status = 0
					C.battle.draw_level(D)
					C.battle.PVP_draw_level(D)
					if(D == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [D.name]' thawed out!")
						C.battle.PVP_draw_text("[D.name]' thawed out!")
					else
						C.pack.draw_give_text(C,"[D.name]' thawed out!")
						C.battle.PVP_draw_text("Enemy [D.name]' thawed out!")

				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text

		eruption
			name = "ERUPTION"
			power = 150
			accuracy = 100
			PP = 5
			max_PP = 5
			_type = FIRE

			desc = "Stronger if the*user' HP is high."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = C.battle.type_matchup(src,D,A)
				if(!M)return
				if(!C.battle.accuracy_check(src,A,D))return
				//dmg mod checks for STAB and crit
				var/list/mods = C.battle.dmg_mod(src,A,D)
				if(A.HP >= 0.668*A.MAX_HP)
					power = 150
				else if(A.HP >= 0.354*A.MAX_HP && A.HP < 0.668*A.MAX_HP)
					power = 100
				else if(A.HP >= 0.208*A.MAX_HP && A.HP < 0.354*A.MAX_HP)
					power = 80
				else if(A.HP >= 0.104*A.MAX_HP && A.HP < 0.208*A.MAX_HP)
					power = 40
				else if(A.HP < 0.104*A.MAX_HP)
					power = 20
				else if(A.HP < 0.042*A.MAX_HP)
					power = 10
				if(A.charged)
					power *= 2
					A.charged = 0
				var/dmg = C.battle.damage(src,A,D,M,mods[1],mods[2],1)
				C.battle.do_damage(A,D,dmg,SING,SATK,mods[2],M,1)
				//Do damage
				power = initpow
				if(D.HP > 0 && (D.status&FROZE))
					sleep(10)
					D.status = 0
					C.battle.draw_level(D)
					C.battle.PVP_draw_level(D)
					if(D == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [D.name]' thawed out!")
						C.battle.PVP_draw_text("[D.name]' thawed out!")
					else
						C.pack.draw_give_text(C,"[D.name]' thawed out!")
						C.battle.PVP_draw_text("Enemy [D.name]' thawed out!")

				sleep(10)
				C.screen -= C.pack.text_window_text
		overheat
			name = "OVERHEAT"
			power = 140
			accuracy = 90
			PP = 5
			max_PP = 5
			_type = FIRE
			desc = "Lower' user'*SPCL.ATK"
			tmnumber = 50
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				if(A.charged)
					power *= 2
					A.charged = 0
				var/list/dmg = dmg(C,A,D,SATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,SATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				power = initpow
				sleep(10)
				if(A.satkmod != -6)
					C.pack.draw_give_text(C,"[A.name]' SPECIAL ATTACK*fell sharply!")
					C.battle.PVP_draw_text("[A.name]' SPECIAL ATTACK*fell sharply!")
					A.satkmod = max(A.satkmod-2,-6)

				if(D.HP > 0 && (D.status&FROZE))
					sleep(10)
					D.status = 0
					C.battle.draw_level(D)
					C.battle.PVP_draw_level(D)
					if(D == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [D.name]' thawed out!")
						C.battle.PVP_draw_text("[D.name]' thawed out!")
					else
						C.pack.draw_give_text(C,"[D.name]' thawed out!")
						C.battle.PVP_draw_text("Enemy [D.name]' thawed out!")

				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text

		heat_wave
			name = "HEAT WAVE"
			power = 100
			accuracy = 90
			PP = 15
			max_PP = 15
			_type = FIRE
			desc = "An attack that may*inflict a burn."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				if(A.charged)
					power *= 2
					A.charged = 0
				var/list/dmg = dmg(C,A,D,SATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,SATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				power = initpow
				sleep(10)
				if(D.HP > 0 && !(D.status&31) && !safe(C,D) && D.ability != "Water Veil" && D.ability != "Shield Dust")
					//Turn on confusion bit
					if(prob(grace(A,9.8)))
						do_effect(C,D,BURN)

				if(D.HP > 0 && (D.status&FROZE))
					sleep(10)
					D.status = 0
					C.battle.draw_level(D)
					C.battle.PVP_draw_level(D)
					if(D == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [D.name]' thawed out!")
						C.battle.PVP_draw_text("[D.name]' thawed out!")
					else
						C.pack.draw_give_text(C,"[D.name]' thawed out!")
						C.battle.PVP_draw_text("Enemy [D.name]' thawed out!")

				sleep(10)
				C.screen -= C.pack.text_window_text

		flamethrower
			name = "FLAMETHROWER"
			power = 95
			accuracy = 100
			PP = 15
			max_PP = 15
			_type = FIRE
			desc = "An attack that may*inflict a burn."
			tmnumber = 35
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				if(A.charged)
					power *= 2
					A.charged = 0
				var/list/dmg = dmg(C,A,D,SATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,SATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				power = initpow
				sleep(10)
				if(D.HP > 0 && !(D.status&31) && !safe(C,D) && D.ability != "Water Veil" && D.ability != "Shield Dust")
					if(prob(grace(A,9.8)))
						do_effect(C,D,BURN)

				if(D.HP > 0 && (D.status&FROZE))
					sleep(10)
					D.status = 0
					C.battle.draw_level(D)
					C.battle.PVP_draw_level(D)
					if(D == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [D.name]' thawed out!")
						C.battle.PVP_draw_text("[D.name]' thawed out!")
					else
						C.pack.draw_give_text(C,"[D.name]' thawed out!")
						C.battle.PVP_draw_text("Enemy [D.name]' thawed out!")

				sleep(10)
				C.screen -= C.pack.text_window_text

		flame_wheel
			name = "FLAME WHEEL"
			power = 60
			accuracy = 100
			PP = 25
			max_PP = 25
			_type = FIRE
			desc = "An attack that may*cause a burn."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				if(A.charged)
					power *= 2
					A.charged = 0
				var/list/dmg = dmg(C,A,D,SATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,SATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				power = initpow
				sleep(10)
				if(D.HP > 0 && !(D.status&31) && !safe(C,D) && D.ability != "Water Veil" && D.ability != "Shield Dust")
					//Turn on confusion bit
					if(prob(grace(A,9.8)))
						do_effect(C,D,BURN)

				if(D.HP > 0 && (D.status&FROZE))
					sleep(10)
					D.status = 0
					C.battle.draw_level(D)
					C.battle.PVP_draw_level(D)
					if(D == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [D.name]' thawed out!")
						C.battle.PVP_draw_text("[D.name]' thawed out!")
					else
						C.pack.draw_give_text(C,"[D.name]' thawed out!")
						C.battle.PVP_draw_text("Enemy [D.name]' thawed out!")

				sleep(10)
				C.screen -= C.pack.text_window_text

		sacred_fire
			name = "SACRED FIRE"
			power = 100
			accuracy = 95
			PP = 5
			max_PP = 5
			_type = FIRE
			desc = "An attack that may*inflict a burn."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				if(A.charged)
					power *= 2
					A.charged = 0
				var/list/dmg = dmg(C,A,D,SATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,SATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				power = initpow
				sleep(10)
				if(D.HP > 0 && !(D.status&31) && !safe(C,D) && D.ability != "Water Veil" && D.ability != "Shield Dust")
					//Turn on confusion bit
					if(prob(grace(A,49.6)))
						do_effect(C,D,BURN)

				if(D.HP > 0 && (D.status&FROZE))
					sleep(10)
					D.status = 0
					C.battle.draw_level(D)
					C.battle.PVP_draw_level(D)
					if(D == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [D.name]' thawed out!")
						C.battle.PVP_draw_text("[D.name]' thawed out!")
					else
						C.pack.draw_give_text(C,"[D.name]' thawed out!")
						C.battle.PVP_draw_text("Enemy [D.name]' thawed out!")

				sleep(10)
				C.screen -= C.pack.text_window_text

		will_o_wisp
			name = "WILL-O-WISP"
			power = 0
			accuracy = 75
			PP = 15
			max_PP = 15
			_type = FIRE
			desc = "An attack that*causes a burn."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				//Need to check for ground pokemon
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(!C.battle.accuracy_check(src,A,D))return
				//dmg mod checks for STAB and crit
				var/obj/attack/last = (D == C.battle.E)?(C.battle.lastemove):(C.battle.lastpmove)
				if(D == C.battle.first && istype(last,/obj/attack/magic_coat))
					C.pack.draw_give_text(C,"MAGIC COAT reflects the attack!")
					C.battle.PVP_draw_text("MAGIC COAT reflects the attack!")
					sleep(5)
					if(A.ability == "Flash Fire" && (A.type1 == FIRE || A.type2 == FIRE))
						C.pack.draw_give_text("But it failed!")
						C.battle.PVP_draw_text("But it failed!")
					else
						if(!(A.status&31) && !safe(C,A) && A.ability != "Water Veil")
							//Turn on confusion bit
							do_effect(C,A,BURN)
						else
							C.pack.draw_give_text("But it failed!")
							C.battle.PVP_draw_text("But it failed!")
				else
					if(D.ability == "Flash Fire" && (D.type1 == FIRE || D.type2 == FIRE))
						C.pack.draw_give_text("But it failed!")
						C.battle.PVP_draw_text("But it failed!")
					else
						if(!(D.status&31) && !safe(C,D) && D.ability != "Water Veil")
							//Turn on confusion bit
							do_effect(C,D,BURN)

						else
							C.pack.draw_give_text(C,"But it failed.")
							C.battle.PVP_draw_text("But it failed.")

				sleep(10)
				C.screen -= C.pack.text_window_text

/*************************END FIRE***********************/

/*************************FLYING***********************/
		aeroblast
			name = "AEROBLAST"
			power = 100
			accuracy = 95
			PP = 5
			max_PP = 5
			_type = FLYING
			desc = "Has a high criti-*cal hit ratio."
			inc_crit = 2
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				sleep(10)
				C.screen -= C.pack.text_window_text

		drill_peck
			name = "DRILL PECK"
			power = 80
			accuracy = 100
			PP = 20
			max_PP = 20
			_type = FLYING
			desc = "A strong, spin-*ning-peck attack."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text

		bounce
			name = "BOUNCE"
			power = 85
			accuracy = 85
			PP = 5
			max_PP = 5
			_type = FLYING
			desc = "1st turn: Bounce*2nd turn: Attack"
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(two_turn_timer == 1)
					if(..())
						if(A == C.battle.P)
							C.screen += C.battle.ppic
						else
							C.screen += C.battle.epic
						A.flying = 0
						two_turn_timer = 0
						return
					if(A == C.battle.P)
						C.screen += C.battle.ppic
					else
						C.screen += C.battle.epic

					A.flying = 0
					two_turn_timer = 0
					var/M = type_acc(C,A,D)
					if(!M)return
					var/list/dmg = dmg(C,A,D,ATK,M)
					C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
					sleep(10)
					if(touch_effect(C,A,D) && A.HP <= 0)return 2
					if(D.HP > 0 && !(D.status&31) && !(D.sub || D.subbroken) && !safe(C,D) && D.ability != "Limber" && D.ability != "Shield Dust")
						if(prob(grace(A,29.7)))
							do_effect(C,D,PARA)

				else
					PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
					A.flying = 1
					two_turn_timer++
					if(A == C.battle.P)
						C.screen -= C.battle.ppic
						C.pack.draw_give_text(C,"[A.name] bounced way up!")
						C.battle.PVP_draw_text("Enemy [A.name] bounced way up!")
					else
						C.screen -= C.battle.epic
						C.pack.draw_give_text(C,"Enemy [A.name] bounced way up!")
						C.battle.PVP_draw_text("[A.name] bounced way up!")

				sleep(10)
				C.screen -= C.pack.text_window_text

		fly
			name = "FLY"
			power = 70
			accuracy = 95
			PP = 15
			max_PP = 15
			_type = FLYING
			desc = "1st turn: Fly*2nd turn: Attack"
			hmnumber = 2
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(two_turn_timer == 1)
					if(..())
						if(A == C.battle.P)
							C.screen += C.battle.ppic
							C.battle.PVP_add_enemy_pic()
						else
							C.screen += C.battle.epic
							C.battle.PVP_add_player_pic()

						A.flying = 0
						two_turn_timer = 0
						return

					if(A == C.battle.P)
						C.screen += C.battle.ppic
						C.battle.PVP_add_enemy_pic()
					else
						C.screen += C.battle.epic
						C.battle.PVP_add_player_pic()

					A.flying = 0
					two_turn_timer = 0
					var/M = type_acc(C,A,D)
					if(!M)return
					var/list/dmg = dmg(C,A,D,ATK,M)
					C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
					if(touch_effect(C,A,D) && A.HP <= 0)return 2
				else
					PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
					A.flying = 1
					two_turn_timer++
					if(A == C.battle.P)
						C.screen -= C.battle.ppic
						C.battle.PVP_rem_enemy_pic()
						C.pack.draw_give_text(C,"[A.name] flew up high!")
						C.battle.PVP_draw_text("Enemy [A.name] flew up high!")
					else
						C.screen -= C.battle.epic
						C.battle.PVP_rem_player_pic()
						C.pack.draw_give_text(C,"Enemy [A.name] flew up high!")
						C.battle.PVP_draw_text("[A.name] flew up high!")


				sleep(10)
				C.screen -= C.pack.text_window_text

			field_effect(client/C)
				if(..())return
				C.pkmn.close_submenu()
				var/mob/player/P = C.mob
				if(!P.badges[1])
					C.noscroll = 1
					C.noinput = 1
					var/list/states = icon_states('biggertext.dmi')
					for(var/state in states)
						var/pos = findtext(state,",")
						var/_x = text2num(copytext(state,1,pos))
						var/_y = text2num(copytext(state,pos+1))

						C.pack.text_window += new/obj/menupieces(null,_x,_y,'biggertext.dmi',MOB_LAYER+6)
					C.pack.draw_give_text(C,"Sorry! A new BADGE*is required.")
					C.screen.Add(C.pack.text_window)
					sleep(20)
					C.screen.Remove(C.pack.text_window,C.pack.text_window_text)
					C.pack.text_window.Cut()
					C.pack.text_window_text.Cut()
					C.noscroll = 0
					C.noinput = 0
				else
					//If not outside
					if(!(locate(/turf/whirlpool) in get_step(C.mob,C.mob.dir)))
						C.noscroll = 1
						C.noinput = 1
						var/list/states = icon_states('biggertext.dmi')
						for(var/state in states)
							var/pos = findtext(state,",")
							var/_x = text2num(copytext(state,1,pos))
							var/_y = text2num(copytext(state,pos+1))

							C.pack.text_window += new/obj/menupieces(null,_x,_y,'biggertext.dmi',MOB_LAYER+6)
						C.pack.draw_give_text(C,"Can# use that*here.")
						C.screen.Add(C.pack.text_window)
						sleep(20)
						C.screen.Remove(C.pack.text_window,C.pack.text_window_text)
						C.pack.text_window.Cut()
						C.pack.text_window_text.Cut()
						C.noscroll = 0
						C.noinput = 0
					else
						world << "fly andchoose a town"

		peck
			name = "PECK"
			power = 35
			accuracy = 100
			PP = 35
			max_PP = 35
			_type = FLYING
			desc = "Jabs the foe with*a beak, etc."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text

		sky_attack
			name = "SKY ATTACK"
			power = 140
			accuracy = 90
			PP = 5
			max_PP = 5
			_type = FLYING
			desc = "1st turn: Prepare*2nd turn: Attack"
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(two_turn_timer == 1)
					if(..())
						two_turn_timer = 0
						return
					two_turn_timer = 0
					var/M = type_acc(C,A,D)
					if(!M)return
					var/list/dmg = dmg(C,A,D,ATK,M)
					C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
					sleep(10)
					if(flinch(C,A,D,grace(A,29.7)))return 1

					if(touch_effect(C,A,D) && A.HP <= 0)return 2
				else
					PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
					two_turn_timer++
					if(A == C.battle.P)
						C.pack.draw_give_text(C,"[A.name] started glowing!")
						C.battle.PVP_draw_text("Enemy [A.name] started glowing!")
					else
						C.pack.draw_give_text(C,"Enemy [A.name] started glowing!")
						C.battle.PVP_draw_text("[A.name] started glowing!")

				sleep(10)

				C.screen -= C.pack.text_window_text

		wing_attack
			name = "WING ATTACK"
			power = 60
			accuracy = 100
			PP = 35
			max_PP = 35
			_type = FLYING
			desc = "Strikes the target*with wings."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text

		gust
			name = "GUST"
			power = 40
			accuracy = 100
			PP = 35
			max_PP = 35
			_type = FLYING
			desc = "Whips up a strong*gust of wind."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				power = (D.flying)?(power*2):(power)
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				power = 40
				sleep(10)
				C.screen -= C.pack.text_window_text
		air_cutter
			name = "AIR CUTTER"
			power = 55
			accuracy = 95
			PP = 25
			max_PP = 25
			_type = FLYING
			desc = "Has a high criti-*cal hit ratio."
			inc_crit = 2
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				sleep(10)
				C.screen -= C.pack.text_window_text

		aerial_ace
			name = "AERIAL ACE"
			power = 60
			accuracy = 100
			PP = 20
			max_PP = 20
			_type = FLYING
			desc = "An attack that*never misses."
			tmnumber = 40
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				//Regular attack;no stat changing or status effect inducing
				if(..())return
				never_miss(C,A,D,ATK)

				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text
/************************************ENDFLYING*********************/

/**********************GHOST**************************/
		astonish
			name = "ASTONISH"
			power = 30
			accuracy = 100
			PP = 15
			max_PP = 15
			_type = GHOST

			desc = "An attack that may*cause flinching."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				//Check for flinching
				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				if(flinch(C,A,D,29.7))return 1


		lick
			name = "LICK"
			power = 20
			accuracy = 100
			PP = 30
			max_PP = 30
			_type = GHOST
			desc = "An attack that may*cause paralysis."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				if(D.HP > 0 && !(D.status&31) && !(D.sub || D.subbroken) && !safe(C,D) && D.ability != "Limber" && D.ability != "Shield Dust")
					if(prob(grace(A,29.7)))
						do_effect(C,D,PARA)
				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text

		nightmare
			name = "NIGHTMARE"
			power = 0
			accuracy = 100
			PP = 15
			max_PP = 15
			_type = GHOST
			desc = "A sleeper loses*1/4 HP every turn."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return

				if(!C.battle.accuracy_check(src,A,D))return
				if(!(D.status&SLEEP))
					C.pack.draw_give_text(C,"It won# have any effect.")
					C.battle.PVP_draw_text("It won# have any effect.")
				else
					D.nightmare = 1
					if(A == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [A.name] gave [D.name]*nightmares!")
						C.battle.PVP_draw_text("[A.name] gave Enemy [D.name]*nightmares!")
					else
						C.pack.draw_give_text(C,"[A.name] gave Enemy [D.name]*nightmares!")
						C.battle.PVP_draw_text("Enemy [A.name] gave [D.name]*nightmares!")

				sleep(10)



		night_shade
			name = "NIGHT SHADE"
			an_attack = 1
			power = 0
			accuracy = 100
			PP = 15
			max_PP = 15
			_type = GHOST
			desc = "The user' level*equals damage HP."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = C.battle.type_matchup(src,D,A)
				if(!M)return
				if(!C.battle.accuracy_check(src,A,D))return
				var/dmg = A.level
				//Do damage
				C.battle.do_damage(A,D,dmg,SING,0,0,1,0)


				sleep(10)
				C.screen -= C.pack.text_window_text

		shadow_ball
			name = "SHADOW BALL"
			power = 80
			accuracy = 100
			PP = 15
			max_PP = 15
			_type = GHOST
			desc = "An attack that may*lower SPCL.DEF."
			tmnumber = 30
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				if(D.HP > 0 && D.sdefmod > -6 && !D.mist && !(D.sub || D.subbroken) && !(D.ability == "Clear Body" || D.ability == "White Smoke"))
					if(prob(grace(A,19.9)))
						D.sdefmod--
						if(D == C.battle.E)
							C.pack.draw_give_text(C,"Enemy [D.name]' SPECIAL DEFENSE*fell.")
							C.battle.PVP_draw_text("[D.name]' SPECIAL DEFENSE*fell.")
						else
							C.pack.draw_give_text(C,"[D.name]' SPECIAL DEFENSE*fell.")
							C.battle.PVP_draw_text("Enemy [D.name]' SPECIAL DEFENSE*fell.")

		shadow_punch  //Never misses
			name = "SHADOW PUNCH"
			power = 60
			accuracy = 100
			PP = 20
			max_PP = 20
			_type = GHOST
			desc = "An attack that*never misses."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				never_miss(C,A,D,ATK)

				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text
/*********************************END GHOST*************************/

/*********************************GRASS****************************/

		absorb
			name = "ABSORB"
			power = 20
			accuracy = 100
			PP = 20
			max_PP = 20
			_type = GRASS
			desc = "Steals 1/2 of the*damage inflicted."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,SATK,M)
				var/suck = (dmg[1] > D.HP)?(max(round(D.HP/2),1)):(max(round(dmg[1]/2),1))
				C.battle.do_damage(A,D,dmg[1],SING,SATK,dmg[2],M,1)
				sleep(10)
				if(D.ability == "Liquid Ooze")
					A.HP = max(A.HP-suck,0)
				else
					A.HP = min(A.HP+suck,A.MAX_HP)
				C.battle.draw_hp(A)
				C.battle.PVP_draw_hp(A)
				if(A == C.battle.P)
					C.pack.draw_give_text(C,"Sucked health from Enemy [D.name]")
					C.battle.PVP_draw_text("Sucked health from [D.name]")
				else
					C.pack.draw_give_text(C,"Sucked health from [D.name]")
					C.battle.PVP_draw_text("Sucked health from Enemy [D.name]")
				sleep(10)
				C.screen -= C.pack.text_window_text

		giga_drain
			name = "GIGA DRAIN"
			power = 60
			accuracy = 100
			PP = 5
			max_PP = 5
			_type = GRASS
			desc = "Steals 1/2 of the*damage inflicted."
			tmnumber = 19
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,SATK,M)
				var/suck = (dmg[1] > D.HP)?(max(round(D.HP/2),1)):(max(round(dmg[1]/2),1))
				C.battle.do_damage(A,D,dmg[1],SING,SATK,dmg[2],M,1)
				sleep(10)
				if(D.ability == "Liquid Ooze")
					A.HP = max(A.HP-suck,0)
				else
					A.HP = min(A.HP+suck,A.MAX_HP)
				C.battle.draw_hp(A)
				C.battle.PVP_draw_hp(A)
				if(A == C.battle.P)
					C.pack.draw_give_text(C,"Sucked health from Enemy [D.name]")
					C.battle.PVP_draw_text("Sucked health from [D.name]")
				else
					C.pack.draw_give_text(C,"Sucked health from [D.name]")
					C.battle.PVP_draw_text("Sucked health from Enemy [D.name]")
				sleep(10)
				C.screen -= C.pack.text_window_text
				if(A.HP <= 0)return 2

		leech_seed
			name = "LEECH SEED"
			power = 0
			accuracy = 90
			PP = 10
			max_PP = 10
			_type = GRASS
			desc = "Steals HP from the*foe on every turn."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(!C.battle.accuracy_check(src,A,D))return
				var/obj/attack/last = (D == C.battle.E)?(C.battle.lastemove):(C.battle.lastpmove)
				if(D == C.battle.first && istype(last,/obj/attack/magic_coat))

					C.pack.draw_give_text(C,"MAGIC COAT reflects the attack!")
					C.battle.PVP_draw_text("MAGIC COAT reflects the attack!")
					sleep(5)
					if((A.type1 == GRASS || A.type2 == GRASS) || (A.sstatus&LEECH))
						C.pack.draw_give_text(C,"It won# have any effect.")
						C.battle.PVP_draw_text("It won# have any effect.")
					else
						A.sstatus |= LEECH
						if(A == C.battle.E)
							C.pack.draw_give_text(C,"Enemy [A.name] was seeded.")
							C.battle.PVP_draw_text("[A.name] was seeded.")
						else
							C.pack.draw_give_text(C,"[A.name] was seeded.")
							C.battle.PVP_draw_text("Enemy [A.name] was seeded.")
				else
					if((D.type1 == GRASS || D.type2 == GRASS) || (D.sstatus&LEECH))
						C.pack.draw_give_text(C,"It won# have any effect.")
						C.battle.PVP_draw_text("It won# have any effect.")
					else
						D.sstatus |= LEECH
						if(D == C.battle.E)
							C.pack.draw_give_text(C,"Enemy [D.name] was seeded.")
							C.battle.PVP_draw_text("[D.name] was seeded.")
						else
							C.pack.draw_give_text(C,"[D.name] was seeded.")
							C.battle.PVP_draw_text("Enemy [D.name] was seeded.")

				sleep(10)



		mega_drain
			name = "MEGA DRAIN"
			power = 40
			accuracy = 100
			PP = 10
			max_PP = 10
			_type = GRASS
			desc = "Steals 1/2 of the*damage inflicted."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,SATK,M)
				var/suck = (dmg[1] > D.HP)?(max(round(D.HP/2),1)):(max(round(dmg[1]/2),1))
				C.battle.do_damage(A,D,dmg[1],SING,SATK,dmg[2],M,1)
				sleep(10)

				if(D.ability == "Liquid Ooze")
					A.HP = max(A.HP-suck,0)
				else
					A.HP = min(A.HP+suck,A.MAX_HP)
				C.battle.draw_hp(A)
				C.battle.PVP_draw_hp(A)
				if(A == C.battle.P)
					C.pack.draw_give_text(C,"Sucked health from Enemy [D.name]")
					C.battle.PVP_draw_text("Sucked health from [D.name]")
				else
					C.pack.draw_give_text(C,"Sucked health from [D.name]")
					C.battle.PVP_draw_text("Sucked health from Enemy [D.name]")
				sleep(10)
				C.screen -= C.pack.text_window_text
				if(A.HP <= 0)return 2

		petal_dance
			name = "PETAL DANCE"
			power = 70
			accuracy = 100
			PP = 20
			max_PP = 20
			_type = GRASS
			desc = "Works 2-3 turns*and confuses user."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())
					turn_counter = 0
					return
				if(!turn_counter)
					PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
					turn_counter = rand(2,3)
				else
					turn_counter--

				var/M = type_acc(C,A,D)
				if(!M)
					turn_counter = 0
					if(!(A.sstatus&CONF)  && A.ability != "Own Tempo" && !safe(C,A))
						do_effect(C,A,"conf")
					sleep(10)
					return
				//Move finished
				var/list/dmg = dmg(C,A,D,SATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,SATK,dmg[2],M,1)
				if(!turn_counter)
					if(!(A.sstatus&CONF) && A.ability != "Own Tempo" && !safe(C,A))
						sleep(10)
						do_effect(C,A,"conf")
				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text

		bullet_seed
			name = "BULLET SEED"
			power = 10
			accuracy = 100
			PP = 30
			max_PP = 30
			_type = GRASS
			desc = "Fires seeds*2-5 times."
			tmnumber = 9
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				mult_hits(C,A,D,2,5,SATK)
				sleep(10)
				C.screen -= C.pack.text_window_text

		frenzy_plant
			name = "FRENZY PLANT"
			power = 150
			accuracy = 90
			PP = 5
			max_PP = 5
			_type = GRASS
			desc = "1st turn: Attack*2nd turn: Rest"
			tmnumber = 51
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,SATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,SATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				A.recharge = 1
				sleep(10)
				C.screen -= C.pack.text_window_text

		razor_leaf
			name = "RAZOR LEAF"
			power = 55
			accuracy = 95
			PP = 25
			max_PP = 25
			_type = GRASS
			desc = "Has a high criti-*cal hit ratio."
			inc_crit = 2
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,SATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,SATK,dmg[2],M,1)
				sleep(10)
				C.screen -= C.pack.text_window_text

		needle_arm
			name = "NEEDLE ARM"
			power = 60
			accuracy = 100
			PP = 25
			max_PP = 25
			_type = GRASS
			desc = "An attack that may*cause flinching."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,SATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,SATK,dmg[2],M,1)
				//Check for flinching
				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				if(flinch(C,A,D,grace(A,29.7)))return 1

		magical_leaf  //Never misses
			name = "MAGICAL LEAF"
			power = 60
			accuracy = 100
			PP = 20
			max_PP = 20
			_type = GRASS
			desc = "An attack that*never misses."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				never_miss(C,A,D,SATK)
				sleep(10)

		leaf_blade
			name = "LEAF BLADE"
			power = 70
			accuracy = 100
			PP = 15
			max_PP = 15
			_type = GRASS
			desc = "Has a high criti-*cal hit ratio."
			inc_crit = 2
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,SATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,SATK,dmg[2],M,1)
				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text

		solarbeam
			name = "SOLARBEAM"
			power = 120
			accuracy = 100
			PP = 10
			max_PP = 10
			_type = GRASS
			desc = "1st turn: Prepare*2nd turn: Attack"
			tmnumber = 22
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(A.ability != "Air Lock" && D.ability != "Air Lock" && A.ability != "Cloud Nine" && D.ability != "Cloud Nine")
					if(C.battle.sunny)two_turn_timer = 1
				if(two_turn_timer == 1)
					if(C.battle.sunny && two_turn_timer != 1)
						PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
					if(..())
						two_turn_timer = 0
						return
					two_turn_timer = 0
					var/M = type_acc(C,A,D)
					if(!M)return
					power = (C.battle.rainy)?(power/2):(power)
					var/list/dmg = dmg(C,A,D,SATK,M)
					C.battle.do_damage(A,D,dmg[1],SING,SATK,dmg[2],M,1)
					power = 120
				else
					PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
					two_turn_timer++
					if(A == C.battle.P)
						C.pack.draw_give_text(C,"[A.name] took in sunlight!")
						C.battle.PVP_draw_text("Enemy [A.name] took in sunlight!")
					else
						C.pack.draw_give_text(C,"Enemy [A.name] took in sunlight!")
						C.battle.PVP_draw_text("[A.name] took in sunlight!")

				sleep(10)
				C.screen -= C.pack.text_window_text

		vine_whip
			name = "VINE WHIP"
			power = 35
			accuracy = 100
			PP = 10
			max_PP = 10
			_type = GRASS
			desc = "Whips the foe with*slender vines."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,SATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,SATK,dmg[2],M,1)
				sleep(10)
				C.screen -= C.pack.text_window_text

/**********************************END GRASS************************/

/*******************************GROUND*****************************/
		bone_club
			name = "BONE CLUB"
			power = 65
			accuracy = 85
			PP = 20
			max_PP = 20
			_type = GROUND
			desc = "An attack that may*cause flinching."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				//Check for flinching
				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				if(flinch(C,A,D,grace(A,9.8)))return 1

		bonemerang
			name = "BONEMERANG"
			power = 50
			accuracy = 90
			PP = 10
			max_PP = 10
			_type = GROUND
			desc = "An attack that*strikes twice."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				mult_hits(C,A,D,2,2,ATK)
				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text

		bone_rush
			name = "BONE RUSH"
			power = 55
			accuracy = 80
			PP = 10
			max_PP = 10
			_type = GROUND
			desc = "An attack that*hits 2-5 times."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				mult_hits(C,A,D,2,5,ATK)
				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text

		dig
			name = "DIG"
			power = 60
			accuracy = 100
			PP = 10
			max_PP = 10
			_type = GROUND
			desc = "1st turn: Burrow*2nd turn: Attack"
			tmnumber = 28
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(two_turn_timer == 1)
					if(..())
						if(A == C.battle.P)
							C.screen += C.battle.ppic
							C.battle.PVP_add_enemy_pic()
						else
							C.screen += C.battle.epic
							C.battle.PVP_add_player_pic()
						A.digging = 0
						return
					if(A == C.battle.P)
						C.screen += C.battle.ppic
						C.battle.PVP_add_enemy_pic()
					else
						C.screen += C.battle.epic
						C.battle.PVP_add_player_pic()
					A.digging = 0
					two_turn_timer = 0
					var/M = type_acc(C,A,D)
					if(!M)return
					var/list/dmg = dmg(C,A,D,ATK,M)
					C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				else
					PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
					A.digging = 1
					two_turn_timer++
					if(A == C.battle.P)
						C.pack.draw_give_text(C,"[A.name] dug a hole!")
						C.battle.PVP_draw_text("Enemy [A.name] dug a hole!")
						C.screen -= C.battle.ppic
						C.battle.PVP_rem_enemy_pic()
					else
						C.screen -= C.battle.epic
						C.battle.PVP_rem_player_pic()
						C.pack.draw_give_text(C,"Enemy [A.name] dug a hole!")
						C.battle.PVP_draw_text("[A.name] dug a hole!")

				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text

		earthquake
			name = "EARTHQUAKE"
			power = 100
			accuracy = 100
			PP = 10
			max_PP = 10
			_type = GROUND
			desc = "Tough but useless*vs. flying foes."
			tmnumber = 26
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				power = (D.digging)?(power*2):(power)
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				power = 100
				sleep(10)

		sand_tomb
			name = "SAND TOMB"
			power = 15
			accuracy = 70
			PP = 15
			max_PP = 15
			_type = GROUND
			desc = "Traps the foe for*2-5 turns."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				sleep(10)
				if(D == C.battle.E)
					C.pack.draw_give_text(C,"Enemy [D.name] was trapped.")
					C.battle.PVP_draw_text("[D.name] was trapped.")
				else
					C.pack.draw_give_text(C,"[D.name] was trapped.")
					C.battle.PVP_draw_text("Enemy [D.name] was trapped.")
				D.wrapped = rand(2,5)
				sleep(10)

		fissure
			name = "FISSURE"
			an_attack = 1
			power = 0
			accuracy = 30
			PP = 5
			max_PP = 5
			_type = GROUND
			desc = "A ground-type,*one-hit KO attack."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(!C.battle.type_matchup(src,D,A))return
				if(A.level < D.level)
					D.detected = 0
					A.lockedon = 0
					if(A == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [A.name]' attack missed!")
						C.battle.PVP_draw_text("[A.name]' attack missed!")
					else
						C.pack.draw_give_text(C,"[A.name]' attack missed!")
						C.battle.PVP_draw_text("Enemy [A.name]' attack missed!")
				else
					if(D.ability == "Sturdy")
						C.pack.draw_give_text(C,"Sturdy prevents 1-Hit K.O.!")
						C.battle.PVP_draw_text("Sturdy prevents 1-Hit K.O.!")
						D.detected = 0
						A.lockedon = 0
					else
						var/acc = accuracy + ((A.level - D.level)/256)*100
						if(D.detected)
							acc = 0
							if(D == C.battle.E)
								C.pack.draw_give_text(C,"Enemy [D.name]'*PROTECTING itself!")
								C.battle.PVP_draw_text("[D.name]'*PROTECTING itself!")
							else
								C.pack.draw_give_text(C,"[D.name]'*PROTECTING itself!")
								C.battle.PVP_draw_text("Enemy [D.name]'*PROTECTING itself!")
							sleep(5)

						if(!D.detected && A.lockedon)
							acc = 100

						if(D.flying)
							acc = 0

						D.detected = 0
						A.lockedon = 0


						if(prob(acc))
							C.pack.draw_give_text(C,"1-Hit K.O.!")
							C.battle.PVP_draw_text("1-Hit K.O.!")
							D.HP = 0
							C.battle.draw_hp(D)
							C.battle.PVP_draw_hp(D)

						else
							if(A == C.battle.E)
								C.pack.draw_give_text(C,"Enemy [A.name]' attack missed!")
								C.battle.PVP_draw_text("[A.name]' attack missed!")
							else
								C.pack.draw_give_text(C,"[A.name]' attack missed!")
								C.battle.PVP_draw_text("Enemy [A.name]' attack missed!")

				sleep(10)
				C.screen -= C.pack.text_window_text

				return



		magnitude
			name = "MAGNITUDE"
			an_attack = 1
			power = 0
			accuracy = 100
			PP = 30
			max_PP = 30
			_type = GROUND
			desc = "A ground-shaking*attack against all*standing POK@MON.*Its power varies."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/mag = pick(
								prob(5.5)
									4,
								prob(9.8)
									5,
								prob(19.9)
									6,
								prob(30.1)
									7,
								prob(19.9)
									8,
								prob(9.8)
									9,
								prob(5.1)
									10)
				var/list/pows = list("4"=10,"5"=30,"6"=50,"7"=70,"8"=90,"9"=110,"10"=150)
				power = pows["[mag]"]
				C.pack.draw_give_text(C,"Magnitude [mag]!")
				C.battle.PVP_draw_text("Magnitude [mag]!")
				sleep(10)
				var/M = type_acc(C,A,D)
				if(!M)return
				power = (D.digging)?(power*2):(power)
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				power = 0
				sleep(10)
				C.screen -= C.pack.text_window_text

		mud_slap
			name = "MUD-SLAP"
			power = 20
			accuracy = 100
			PP = 10
			max_PP = 10
			_type = GROUND
			desc = "Reduces the foe'*accuracy."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				//If target is alive and can lower, do it
				if(D.HP > 0 && D.amod > -6 && !D.mist && !(D.sub || D.subbroken) && !D.sleuth && !D.ability == "Keen Eye")
					D.amod--
					if(D == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [D.name]' ACCURACY fell.")
						C.battle.PVP_draw_text("[D.name]' ACCURACY fell.")
					else
						C.pack.draw_give_text(C,"[D.name]' ACCURACY fell.")
						C.battle.PVP_draw_text("Enemy [D.name]' ACCURACY fell.")

				sleep(10)

		mud_shot
			name = "MUD SHOT"
			power = 55
			accuracy = 95
			PP = 15
			max_PP = 15
			_type = GROUND
			desc = "Reduces the foe'*speed."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				//If target is alive and can lower, do it
				if(D.HP > 0 && D.aglmod > -6 && !D.mist && !(D.sub || D.subbroken) && !(D.ability == "Clear Body" || D.ability == "White Smoke"))
					D.aglmod--
					if(D == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [D.name]' SPEED fell.")
						C.battle.PVP_draw_text("[D.name]' SPEED fell.")
					else
						C.pack.draw_give_text(C,"[D.name]' SPEED fell.")
						C.battle.PVP_draw_text("Enemy [D.name]' SPEED fell.")

		spikes
			name = "SPIKES"
			power = 0
			accuracy = 100
			PP = 20
			max_PP = 20
			_type = GROUND
			desc = "Hurts foes when*they switch out."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed.")
					sleep(10)
					return
				if(A == C.battle.E)
					if(C.battle.espikes == 3)
						C.pack.draw_give_text(C,"But it failed.")
						C.battle.PVP_draw_text("But it failed.")
					else
						C.battle.espikes++
						C.pack.draw_give_text(C,"Enemy [A.name] layed some spikes.")
						C.battle.PVP_draw_text("[A.name] layed some spikes.")
				else
					if(C.battle.pspikes == 3)
						C.pack.draw_give_text(C,"But it failed.")
						C.battle.PVP_draw_text("But it failed.")
					else
						C.battle.pspikes++
						C.pack.draw_give_text(C,"[A.name] layed some spikes.")
						C.battle.PVP_draw_text("Enemy [A.name] layed some spikes.")
				sleep(10)
/*****************************END GROUND***********************/

/********************************ICE********************/
		icicle_spear
			name = "ICICLE SPEAR"
			power = 10
			accuracy = 100
			PP = 30
			max_PP = 30
			_type = ICE
			desc = "Fires icicles that*strike 2-5 times."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				mult_hits(C,A,D,2,5,SATK)
				sleep(10)
				C.screen -= C.pack.text_window_text
		sheer_cold
			name = "SHEER COLD"
			an_attack = 1
			power = 0
			accuracy = 30
			PP = 5
			max_PP = 5
			_type = ICE
			desc = "A one-hit KO,*freezing attack."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(!C.battle.type_matchup(src,D,A))return
				if(A.level < D.level)
					D.detected = 0
					A.lockedon = 0
					if(A == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [A.name]' attack missed!")
						C.battle.PVP_draw_text("[A.name]' attack missed!")
					else
						C.pack.draw_give_text(C,"[A.name]' attack missed!")
						C.battle.PVP_draw_text("Enemy [A.name]' attack missed!")
				else
					if(D.ability == "Sturdy")
						C.pack.draw_give_text(C,"Sturdy prevents 1-Hit K.O.!")
						C.battle.PVP_draw_text("Sturdy prevents 1-Hit K.O.!")
						D.detected = 0
						A.lockedon = 0
					else
						var/acc = accuracy + ((A.level - D.level)/256)*100
						if(D.detected)
							acc = 0
							if(D == C.battle.E)
								C.pack.draw_give_text(C,"Enemy [D.name]'*PROTECTING itself!")
								C.battle.PVP_draw_text("[D.name]'*PROTECTING itself!")
							else
								C.pack.draw_give_text(C,"[D.name]'*PROTECTING itself!")
								C.battle.PVP_draw_text("Enemy [D.name]'*PROTECTING itself!")
							sleep(5)

						if(!D.detected && A.lockedon)
							acc = 100

						if(D.flying)
							acc = 0

						D.detected = 0
						A.lockedon = 0


						if(prob(acc))
							C.pack.draw_give_text(C,"1-Hit K.O.!")
							C.battle.PVP_draw_text("1-Hit K.O.!")
							D.HP = 0
							C.battle.draw_hp(D)
							C.battle.PVP_draw_hp(D)

						else
							if(A == C.battle.E)
								C.pack.draw_give_text(C,"Enemy [A.name]' attack missed!")
								C.battle.PVP_draw_text("[A.name]' attack missed!")
							else
								C.pack.draw_give_text(C,"[A.name]' attack missed!")
								C.battle.PVP_draw_text("Enemy [A.name]' attack missed!")

				sleep(10)
				C.screen -= C.pack.text_window_text

				return

		aurora_beam
			name = "AURORA BEAM"
			power = 65
			accuracy = 100
			PP = 20
			max_PP = 20
			_type = ICE
			desc = "An attack that may*lower ATTACK."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,SATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,SATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				if(D.HP > 0 && D.strmod > -6 && !D.mist && !(D.ability == "Clear Body" || D.ability == "White Smoke" || D.ability == "Hyper Cutter"))
					if(prob(grace(A,9.8)))
						D.strmod--
						if(D == C.battle.E)
							C.pack.draw_give_text(C,"Enemy [D.name]' ATTACK fell.")
							C.battle.PVP_draw_text("[D.name]' ATTACK fell.")
						else
							C.pack.draw_give_text(C,"[D.name]' ATTACK fell.")
							C.battle.PVP_draw_text("Enemy [D.name]' ATTACK fell.")

				sleep(10)
				C.screen -= C.pack.text_window_text

		blizzard
			name = "BLIZZARD"
			power = 120
			accuracy = 70
			PP = 5
			max_PP = 5
			_type = ICE
			desc = "An attack that may*freeze the foe."
			tmnumber = 14
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,SATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,SATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				if(D.HP > 0 && !(D.status&31) && !(D.sub || D.subbroken) && !safe(C,D) && D.ability != "Magma Armor" && D.ability != "Shield Dust" && !C.battle.sunny)
					//Turn on confusion bit
					if(prob(grace(A,9.8)))
						do_effect(C,D,FROZE)

				sleep(10)
				C.screen -= C.pack.text_window_text
		ice_ball
			name = "ICE BALL"
			power = 30
			accuracy = 90
			PP = 20
			max_PP = 20
			_type = ICE
			desc = "Attacks 5 turns*with rising power."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())
					power = 30
					turn_counter = 0
					return
				if(!turn_counter)
					PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
					turn_counter = 5
					power = 30
				else
					power *= 2
					turn_counter--

				var/M = type_acc(C,A,D)

				if(!M)
					power = 30
					turn_counter = 0
					return

				var/list/dmg = dmg(C,A,D,SATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,SATK,dmg[2],M,1)
				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text

		ice_beam
			name = "ICE BEAM"
			power = 95
			accuracy = 100
			PP = 10
			max_PP = 10
			_type = ICE
			desc = "The foe is struck*with an icy beam.*It may freeze the*foe solid."
			tmnumber = 13
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,SATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,SATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				//If target is alive and can lower, do it
				if(D.HP > 0 && !(D.status&31) && !(D.sub || D.subbroken) && !safe(C,D) && D.ability != "Magma Armor" && D.ability != "Shield Dust" && !C.battle.sunny)
					//Turn on confusion bit
					if(prob(grace(A,9.8)))
						do_effect(C,D,FROZE)

				sleep(10)
				C.screen -= C.pack.text_window_text

		ice_punch
			name = "ICE PUNCH"
			power = 75
			accuracy = 100
			PP = 15
			max_PP = 15
			_type = ICE
			desc = "	An icy punch. May*cause freezing."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,SATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,SATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				//If target is alive and can lower, do it
				if(D.HP > 0 && !(D.status&31) && !(D.sub || D.subbroken) && !safe(C,D) && D.ability != "Magma Armor" && D.ability != "Shield Dust" && !C.battle.sunny)
					//Turn on confusion bit
					if(prob(grace(A,9.8)))
						do_effect(C,D,FROZE)

				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text

		icy_wind
			name = "ICY WIND"
			power = 55
			accuracy = 95
			PP = 15
			max_PP = 15
			_type = ICE
			desc = "An icy attack that*lowers SPEED."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,SATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,SATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				//If target is alive and can lower, do it
				if(D.HP > 0 && D.aglmod > -6 && !D.mist && !(D.sub || D.subbroken) && !(D.ability == "Clear Body" || D.ability == "White Smoke"))
					D.aglmod--
					if(D == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [D.name]' SPEED fell.")
						C.battle.PVP_draw_text("[D.name]' SPEED fell.")
					else
						C.pack.draw_give_text(C,"[D.name]' SPEED fell.")
						C.battle.PVP_draw_text("Enemy [D.name]' SPEED fell.")

					sleep(10)

		powder_snow
			name = "POWDER SNOW"
			power = 40
			accuracy = 100
			PP = 25
			max_PP = 25
			_type = ICE
			desc = "An attack that may*cause freezing."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,SATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,SATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				//If target is alive and can lower, do it
				if(D.HP > 0 && !(D.status&31) && !(D.sub || D.subbroken) && !safe(C,D) && D.ability != "Magma Armor" && D.ability != "Shield Dust" && !C.battle.sunny)
					//Turn on confusion bit
					if(prob(grace(A,9.8)))
						do_effect(C,D,FROZE)

				sleep(10)
				C.screen -= C.pack.text_window_text

/*****************************END ICE*********************/

/***************************NORMAL********************/
		barrage
			name = "BARRAGE"
			power = 15
			accuracy = 85
			PP = 20
			max_PP = 20
			_type = NORMAL
			desc = "Throws orbs to hit*2-5 times."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				mult_hits(C,A,D,2,5,ATK)
				sleep(10)
				C.screen -= C.pack.text_window_text

		bind
			name = "BIND"
			power = 15
			accuracy = 75
			PP = 20
			max_PP = 20
			_type = NORMAL
			desc = "Binds the target*for 2-5 turns."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				sleep(10)
				if(D == C.battle.E)
					C.pack.draw_give_text(C,"Enemy [D.name] was wrapped.")
					C.battle.PVP_draw_text("[D.name] was wrapped.")
				else
					C.pack.draw_give_text(C,"[D.name] was wrapped.")
					C.battle.PVP_draw_text("Enemy [D.name] was wrapped.")
				D.wrapped = rand(2,5)

				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2

		body_slam
			name = "BODY SLAM"
			power = 85
			accuracy = 100
			PP = 15
			max_PP = 15
			_type = NORMAL
			desc = "An attack that may*cause paralysis."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				//If target is alive and can lower, do it
				if(D.HP > 0 && !(D.status&31) && !(D.sub || D.subbroken) && !safe(C,D) && D.ability != "Limber" && D.ability != "Shield Dust")
					if(prob(grace(A,29.7)))
						do_effect(C,D,PARA)
				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text



		comet_punch
			name = "COMET PUNCH"
			power = 18
			accuracy = 85
			PP = 15
			max_PP = 15
			_type = NORMAL
			desc = "Repeatedly punches*2-5 times."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				mult_hits(C,A,D,2,5,ATK)
				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text

		constrict
			name = "CONSTRICT"
			power = 10
			accuracy = 100
			PP = 35
			max_PP = 35
			_type = NORMAL
			desc = "An attack that may*lower SPEED."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				//If target is alive and can lower, do it
				if(D.HP > 0 && D.aglmod > -6 && !D.mist && !(D.sub || D.subbroken) && !(D.ability == "Clear Body" || D.ability == "White Smoke"))
					if(prob(grace(A,9.8)))
						D.aglmod--
						if(D == C.battle.E)
							C.pack.draw_give_text(C,"Enemy [D.name]' SPEED fell.")
							C.battle.PVP_draw_text("[D.name]' SPEED fell.")
						else
							C.pack.draw_give_text(C,"[D.name]' SPEED fell.")
							C.battle.PVP_draw_text("Enemy [D.name]' SPEED fell.")
				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2

		covet
			name = "COVET"
			power = 40
			accuracy = 100
			PP = 40
			max_PP = 40
			_type = NORMAL
			desc = "An attack that may*steal a held item."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)

				if(D.held && !A.held && !(D.sub || D.subbroken) && D.ability != "Sticky Hold")
					sleep(10)
					A.held = D.held
					D.held = null
					if(A == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [A.name] took [D.name]'*[A.held]!")
						C.battle.PVP_draw_text("[A.name] took Enemy [D.name]'*[A.held]!")
					else
						C.pack.draw_give_text(C,"[A.name] took Enemy [D.name]'*[A.held]!")
						C.battle.PVP_draw_text("Enemy [A.name]took [D.name]'*[A.held]!")


				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text

		crush_claw
			name = "CRUSH CLAW"
			power = 75
			accuracy = 95
			PP = 10
			max_PP = 10
			_type = NORMAL
			desc = "An attack that may*reduce DEFENSE."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				//If target is alive and can lower, do it
				if(D.HP > 0 && D.defmod > -6 && !D.mist && !(D.sub || D.subbroken) && !(D.ability == "Clear Body" || D.ability == "White Smoke"))
					if(prob(grace(A,49.8)))
						D.defmod--
						if(D == C.battle.E)
							C.pack.draw_give_text(C,"Enemy [D.name]' DEFENSE fell.")
							C.battle.PVP_draw_text("[D.name]' DEFENSE fell.")
						else
							C.pack.draw_give_text(C,"[D.name]' DEFENSE fell.")
							C.battle.PVP_draw_text("Enemy [D.name]' DEFENSE fell.")
				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
		cut
			name = "CUT"
			power = 50
			accuracy = 95
			PP = 30
			max_PP = 30
			_type = NORMAL
			desc = "Cuts using claws,*scythes, etc."
			hmnumber = 1
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text

			field_effect(client/C)
				if(..())return
				C.pkmn.close_submenu()
				var/mob/player/P = C.mob
				if(!P.badges[1])
					C.noscroll = 1
					C.noinput = 1
					var/list/states = icon_states('biggertext.dmi')
					for(var/state in states)
						var/pos = findtext(state,",")
						var/_x = text2num(copytext(state,1,pos))
						var/_y = text2num(copytext(state,pos+1))

						C.pack.text_window += new/obj/menupieces(null,_x,_y,'biggertext.dmi',MOB_LAYER+6)
					C.pack.draw_give_text(C,"Sorry! A new BADGE*is required.")
					C.screen.Add(C.pack.text_window)
					sleep(20)
					C.screen.Remove(C.pack.text_window,C.pack.text_window_text)
					C.pack.text_window.Cut()
					C.pack.text_window_text.Cut()
					C.noscroll = 0
					C.noinput = 0
				else
					//If not outside
					//If not in front of a tree or near grass
					if(!(locate(/turf/whirlpool) in get_step(C.mob,C.mob.dir)))
						C.noscroll = 1
						C.noinput = 1
						var/list/states = icon_states('biggertext.dmi')
						for(var/state in states)
							var/pos = findtext(state,",")
							var/_x = text2num(copytext(state,1,pos))
							var/_y = text2num(copytext(state,pos+1))

							C.pack.text_window += new/obj/menupieces(null,_x,_y,'biggertext.dmi',MOB_LAYER+6)
						C.pack.draw_give_text(C,"There' nothing to*CUT here.")
						C.screen.Add(C.pack.text_window)
						sleep(20)
						C.screen.Remove(C.pack.text_window,C.pack.text_window_text)
						C.pack.text_window.Cut()
						C.pack.text_window_text.Cut()
						C.noscroll = 0
						C.noinput = 0
					else
						world << "slice and dice"

		dizzy_punch
			name = "DIZZY PUNCH"
			power = 70
			accuracy = 100
			PP = 10
			max_PP = 10
			_type = NORMAL
			desc = "An attack that may*cause confusion."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				//If target is alive and can lower, do it
				if(D.HP > 0 && !(D.sstatus&CONF) && !(D.sub || D.subbroken) && D.ability != "Shield Dust" && D.ability != "Own Tempo" && !safe(C,D))
					//Turn on confusion bit
					if(prob(grace(A,19.9)))
						do_effect(C,D,"conf")

				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text

		double_edge
			name = "DOUBLE-EDGE"
			power = 120
			accuracy = 100
			PP = 15
			max_PP = 15
			_type = NORMAL
			desc = "A tackle that also*hurts the user."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				recoil(C,A,dmg[1])
				if(A.HP > 0)
					if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text

				if(A.HP <= 0)return 2

		doubleslap
			name = "DOUBLESLAP"
			power = 15
			accuracy = 85
			PP = 10
			max_PP = 10
			_type = NORMAL
			desc = "Repeatedly slaps*2-5 times."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				mult_hits(C,A,D,2,5,ATK)
				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text

		egg_bomb
			name = "EGG BOMB"
			power = 100
			accuracy = 75
			PP = 10
			max_PP = 10
			_type = NORMAL
			desc = "Eggs are hurled at*the foe."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				C.screen -= C.pack.text_window_text

		explosion
			name = "EXPLOSION"
			power = 500
			accuracy = 100
			PP = 5
			max_PP = 5
			_type = NORMAL
			desc = "Very powerful but*makes user faint."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(A.ability == "Damp" || D.ability == "Damp")
					C.pack.draw_give_text(C,"Damp prevents explosions!")
					C.battle.PVP_draw_text("Damp prevents explosions!")
					sleep(10)
					return
				var/M = type_acc(C,A,D)
				if(!M)
					A.HP = 0
					C.battle.draw_hp(A)
					C.battle.PVP_draw_hp(A)
					return 2

				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				A.HP = 0
				C.battle.draw_hp(A)
				C.battle.PVP_draw_hp(A)
				//If target is alive and can lower, do it
				sleep(10)
				C.screen -= C.pack.text_window_text

				return 2

		extremespeed
			name = "EXTREMESPEED"
			power = 80
			accuracy = 100
			PP = 5
			max_PP = 5
			_type = NORMAL
			desc = "A powerful first-*strike move."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text

		facade
			name = "FACADE"
			power = 70
			accuracy = 100
			PP = 20
			max_PP = 20
			_type = NORMAL
			desc = "Double power if*psn,para,or burn."
			tmnumber = 42
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				if((A.status&POIS)||(A.status&PARA)||(A.status&BURN))
					power *= 2
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				power = 70
				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text

		fake_out
			name = "FAKE OUT"
			power = 40
			accuracy = 100
			PP = 10
			max_PP = 10
			_type = NORMAL
			desc = "First strike only.*Causes flinching."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(A != C.battle.first)
					if(A == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [A.name]' attack missed!")
						C.battle.PVP_draw_text("[A.name]' attack missed!")
					else
						C.pack.draw_give_text(C,"[A.name]' attack missed!")
						C.battle.PVP_draw_text("Enemy [A.name]' attack missed!")
				else
					var/M = type_acc(C,A,D)
					if(!M)return

					var/list/dmg = dmg(C,A,D,ATK,M)
					C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
					//If target is alive and can lower, do it
					sleep(10)
					if(flinch(C,A,D,100))return 1

				sleep(10)
				C.screen -= C.pack.text_window_text

		false_swipe
			name = "FALSE SWIPE"
			power = 40
			accuracy = 100
			PP = 40
			max_PP = 40
			_type = NORMAL
			desc = "Leaves the foe*with at least 1HP."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = C.battle.type_matchup(src,D,A)
				if(!M)return
				if(!C.battle.accuracy_check(src,A,D))return
				//dmg mod checks for STAB and crit
				var/list/mods = C.battle.dmg_mod(src,A,D)
				var/dmg = C.battle.damage(src,A,D,M,mods[1],mods[2],0)
				if(D == C.battle.E)
					if(C.battle.ereflect)
						dmg = round(dmg*0.5)
				else
					if(C.battle.preflect)
						dmg = round(dmg*0.5)
				//Do damage
				//SUBSTITUTE!
				if(D.sub)
					C.pack.draw_give_text(C,"The SUBSTITUTE took the hit!")
					C.battle.PVP_draw_text("The SUBSTITUTE took the hit!")
					D.sub.HP = max(D.sub.HP - dmg,1)
					sleep(10)
				else
					D.HP = max(D.HP-dmg,1)
					if(D == C.battle.E)
						C.battle.draw_enemy_hp()
					else
						C.battle.draw_player_hp()

				sleep(10)
				if(mods[2])
					C.pack.draw_give_text(C,"A critical hit!")
					C.battle.PVP_draw_text("A critical hit!")
					sleep(10)
				if(M >= 2)
					C.pack.draw_give_text(C,"It' super effective!")
					C.battle.PVP_draw_text("It' super effective!")
				else if(M < 1)
					C.pack.draw_give_text(C,"It' not very effective...")
					C.battle.PVP_draw_text("It' not very effective...")
				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text

		flail
			name = "FLAIL"
			an_attack = 1
			power = 0
			accuracy = 100
			PP = 15
			max_PP = 15
			_type = NORMAL
			desc = "Stronger if the*user' HP is low."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = C.battle.type_matchup(src,D,A)
				if(!M)return
				if(!C.battle.accuracy_check(src,A,D))return
				//dmg mod checks for STAB and crit
				var/list/mods = C.battle.dmg_mod(src,A,D)
				if(A.HP >= 0.668*A.MAX_HP)
					power = 20
				else if(A.HP >= 0.354*A.MAX_HP && A.HP < 0.668*A.MAX_HP)
					power = 40
				else if(A.HP >= 0.208*A.MAX_HP && A.HP < 0.354*A.MAX_HP)
					power = 80
				else if(A.HP >= 0.104*A.MAX_HP && A.HP < 0.208*A.MAX_HP)
					power = 100
				else if(A.HP >= 0.042*A.MAX_HP && A.HP < 0.104*A.MAX_HP)
					power = 150
				else if(A.HP < 0.042*A.MAX_HP)
					power = 200

				var/dmg = C.battle.damage(src,A,D,M,mods[1],mods[2],0)
				C.battle.do_damage(A,D,dmg,SING,ATK,mods[2],M,1)
				//Do damage

				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text

		frustration
			name = "FRUSTRATION"
			an_attack = 1
			power = 0
			accuracy = 100
			PP = 20
			max_PP = 20
			_type = NORMAL
			desc = "An attack based on*lack of loyalty."
			tmnumber = 21
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				if(A.happiness <= 49)
					power = 102
				else if(A.happiness > 49 && A.happiness <= 99)
					power = 80
				else if(A.happiness > 99 && A.happiness <= 149)
					power = 40
				else if(A.happiness > 149)
					power = 20

				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text


		fury_attack
			name = "FURY ATTACK"
			power = 15
			accuracy = 85
			PP = 20
			max_PP = 20
			_type = NORMAL
			desc = "Jabs the target*2-5 times."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				mult_hits(C,A,D,2,5,ATK)
				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text

		fury_swipes
			name = "FURY SWIPES"
			power = 18
			accuracy = 80
			PP = 15
			max_PP = 15
			_type = NORMAL
			desc = "Quickly scratches*2-5 times."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				mult_hits(C,A,D,2,5,ATK)
				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text

		guillotine
			name = "GUILLOTINE"
			an_attack = 1
			power = 0
			accuracy = 30
			PP = 5
			max_PP = 5
			_type = NORMAL
			desc = "A one-hit KO,*pincer attack."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(!C.battle.type_matchup(src,D,A))return
				if(A.level < D.level)
					D.detected = 0
					A.lockedon = 0
					if(A == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [A.name]' attack missed!")
						C.battle.PVP_draw_text("[A.name]' attack missed!")
					else
						C.pack.draw_give_text(C,"[A.name]' attack missed!")
						C.battle.PVP_draw_text("Enemy [A.name]' attack missed!")
				else
					if(D.ability == "Sturdy")
						C.pack.draw_give_text(C,"Sturdy prevents 1-Hit K.O.!")
						C.battle.PVP_draw_text("Sturdy prevents 1-Hit K.O.!")
						D.detected = 0
						A.lockedon = 0
					else
						var/acc = accuracy + ((A.level - D.level)/256)*100
						if(D.detected)
							acc = 0
							if(D == C.battle.E)
								C.pack.draw_give_text(C,"Enemy [D.name]'*PROTECTING itself!")
								C.battle.PVP_draw_text("[D.name]'*PROTECTING itself!")
							else
								C.pack.draw_give_text(C,"[D.name]'*PROTECTING itself!")
								C.battle.PVP_draw_text("Enemy [D.name]'*PROTECTING itself!")
							sleep(5)

						if(!D.detected && A.lockedon)
							acc = 100

						if(D.flying)
							acc = 0

						D.detected = 0
						A.lockedon = 0


						if(prob(acc))
							C.pack.draw_give_text(C,"1-Hit K.O.!")
							C.battle.PVP_draw_text("1-Hit K.O.!")
							D.HP = 0
							C.battle.draw_hp(D)
							C.battle.PVP_draw_hp(D)
							if(touch_effect(C,A,D) && A.HP <= 0)return 2

						else
							if(A == C.battle.E)
								C.pack.draw_give_text(C,"Enemy [A.name]' attack missed!")
								C.battle.PVP_draw_text("[A.name]' attack missed!")
							else
								C.pack.draw_give_text(C,"[A.name]' attack missed!")
								C.battle.PVP_draw_text("Enemy [A.name]' attack missed!")

				sleep(10)
				C.screen -= C.pack.text_window_text

				return

		headbutt
			name = "HEADBUTT"
			power = 70
			accuracy = 100
			PP = 15
			max_PP = 15
			_type = NORMAL
			desc = "An attack that may*make foe flinch."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				//Check for flinching
				if(flinch(C,A,D,grace(A,29.7)))return 1


		hidden_power
			name = "HIDDEN POWER"
			an_attack = 1
			power = 0
			accuracy = 100
			PP = 15
			max_PP = 15
			_type = NORMAL
			desc = "The power vaires*with the POK@MON."
			tmnumber = 10
			//Need to redo this as well
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/val =  (A.HP_DV&1)+((A.attack_DV&1)<<1)+((A.defense_DV&1)<<2)+((A.speed_DV&1)<<3)+((A.special_att_DV&1)<<4)+((A.special_def_DV&1)<<5)
				_type = round(val*15/63)+2
				//Determine power
				val = type_val(A)
				power = round(val*40/63+30)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/tmod = ATK
				if(_type in (list(PSYCHIC,WATER,FIRE,ICE,GRASS,ELECTRIC,DRAGON,DARK)))
					tmod = SATK
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,tmod,dmg[2],M,1)

				//If target is alive and can lower, do it
				power = 0
				_type = NORMAL
				sleep(10)
				C.screen -= C.pack.text_window_text

		horn_attack
			name = "HORN ATTACK"
			power = 65
			accuracy = 100
			PP = 25
			max_PP = 25
			_type = NORMAL
			desc = "An attack using a*horn to jab."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text

		horn_drill
			name = "HORN DRILL"
			an_attack = 1
			power = 0
			accuracy = 30
			PP = 5
			max_PP = 5
			_type = NORMAL
			desc = "A one-hit KO,*drill attack."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(!C.battle.type_matchup(src,D,A))return
				if(A.level < D.level)
					D.detected = 0
					A.lockedon = 0
					if(A == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [A.name]' attack missed!")
						C.battle.PVP_draw_text("[A.name]' attack missed!")
					else
						C.pack.draw_give_text(C,"[A.name]'attack missed!")
						C.battle.PVP_draw_text("Enemy [A.name]' attack missed!")
				else
					if(D.ability == "Sturdy")
						C.pack.draw_give_text(C,"Sturdy prevents 1-Hit K.O.!")
						C.battle.PVP_draw_text("Sturdy prevents 1-Hit K.O.!")
						D.detected = 0
						A.lockedon = 0
					else
						var/acc = accuracy + ((A.level - D.level)/256)*100
						if(D.detected)
							acc = 0
							if(D == C.battle.E)
								C.pack.draw_give_text(C,"Enemy [D.name]' PROTECTING itself!")
								C.battle.PVP_draw_text("[D.name]' PROTECTING itself!")
							else
								C.pack.draw_give_text(C,"[D.name]' PROTECTING itself!")
								C.battle.PVP_draw_text("Enemy [D.name]' PROTECTING itself!")
							sleep(5)

						if(!D.detected && A.lockedon)
							acc = 100

						if(D.flying)
							acc = 0

						D.detected = 0
						A.lockedon = 0


						if(prob(acc))
							C.pack.draw_give_text(C,"1-Hit K.O.!")
							C.battle.PVP_draw_text("1-Hit K.O.!")
							D.HP = 0
							C.battle.draw_hp(D)
							C.battle.PVP_draw_hp(D)
							if(touch_effect(C,A,D) && A.HP <= 0)return 2

						else
							if(A == C.battle.E)
								C.pack.draw_give_text(C,"Enemy [A.name]' attack missed!")
								C.battle.PVP_draw_text("[A.name]' attack missed!")
							else
								C.pack.draw_give_text(C,"[A.name]' attack missed!")
								C.battle.PVP_draw_text("Enemy [A.name]' attack missed!")

				sleep(10)
				C.screen -= C.pack.text_window_text

				return

		hyper_beam
			name = "HYPER BEAM"
			power = 150
			accuracy = 90
			PP = 5
			max_PP = 5
			_type = NORMAL
			desc = "1st turn: Attack*2nd turn: Rest"
			tmnumber = 15
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				A.recharge = 1
				sleep(10)
				C.screen -= C.pack.text_window_text

		hyper_voice
			name = "HYPER VOICE"
			power = 90
			accuracy = 100
			PP = 10
			max_PP = 10
			_type = NORMAL
			desc = "A sonic blast."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.ability == "Soundproof")
					C.pack.draw_give_text(C,"Soundproof prevents the attack!")
					C.battle.PVP_draw_text("Soundproof prevents the attack!")
					sleep(10)
					return
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)

		smellingsalt
			name = "SMELLINGSALT"
			power = 60
			accuracy = 100
			PP = 10
			max_PP = 10
			_type = NORMAL
			desc = "Double damage to*para., but cures."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				if(D.status&PARA)
					power *= 2
					D.status = 0
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				power = 60
				sleep(10)
				if(D.HP > 0 && (D.status&PARA))
					C.battle.draw_level(D)
					C.battle.PVP_draw_level(D)
					C.pack.draw_give_text(C,"[D.name] is no longer paralyzed.")
					C.battle.PVP_draw_text("[D.name] is no longer paralyzed.")
				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2

		hyper_fang
			name = "HYPER FANG"
			power = 80
			accuracy = 90
			PP = 15
			max_PP = 15
			_type = NORMAL
			desc = "An attack that may*cause flinching."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				if(flinch(C,A,D,grace(A,9.8)))return 1

		mega_kick
			name = "MEGA KICK"
			power = 120
			accuracy = 75
			PP = 5
			max_PP = 5
			_type = NORMAL
			desc = "A powerful kicking*attack."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				C.screen -= C.pack.text_window_text

		mega_punch
			name = "MEGA PUNCH"
			power = 80
			accuracy = 85
			PP = 20
			max_PP = 20
			_type = NORMAL
			desc = "A powerful punch*thrown very hard."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				C.screen -= C.pack.text_window_text

		pay_day
			name = "PAY DAY"
			power = 40
			accuracy = 100
			PP = 20
			max_PP = 20
			_type = NORMAL
			desc = "Throws coins. Gets*them back later."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				C.pack.draw_give_text(C,"Coins scattered everywhere!")
				C.battle.PVP_draw_text("Coins scattered everywhere!")
				if(A == C.battle.P)
					C.battle.payout += 2 * A.level
				sleep(10)
				C.screen -= C.pack.text_window_text


		pound
			name = "POUND"
			power = 40
			accuracy = 100
			PP = 35
			max_PP = 35
			_type = NORMAL
			desc = "Pounds with fore-*legs or tail."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text

		present
			name = "PRESENT"
			an_attack = 1
			power = 0
			accuracy = 90
			PP = 15
			max_PP = 15
			_type = NORMAL
			desc = "A bomb that may*restore HP."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = C.battle.type_matchup(src,D,A)
				if(!M)return
				if(!C.battle.accuracy_check(src,A,D))return
				var/_pow = pick(
								prob(40)
									40,
								prob(30)
									80,
								prob(10)
									120,
								prob(20)
									-10)
				if(_pow < 0)
					D.HP = min(D.HP + round(D.MAX_HP*0.25),D.MAX_HP)
					if(D == C.battle.E)
						C.battle.draw_enemy_hp()
						C.pack.draw_give_text(C,"Enemy [D.name] recovered.")
						C.battle.PVP_draw_text("[D.name] recovered.")
					else
						C.battle.draw_player_hp()
						C.pack.draw_give_text(C,"[D.name] recovered.")
						C.battle.PVP_draw_text("Enemy [D.name] recovered.")
				else
					power = _pow
					var/list/mods = C.battle.dmg_mod(src,A,D)
					var/dmg = C.battle.damage(src,A,D,M,mods[1],mods[2],0)
					C.battle.do_damage(A,D,dmg,SING,ATK,mods[2],M,1)

				power = 0
				sleep(10)
				C.screen -= C.pack.text_window_text

		quick_attack
			name = "QUICK ATTACK"
			power = 40
			accuracy = 100
			PP = 30
			max_PP = 30
			_type = NORMAL
			desc = "Lets the user get*in the first hit."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text

		rage
			name = "RAGE"
			power = 20
			accuracy = 100
			PP = 20
			max_PP = 20
			_type = NORMAL
			desc = "Raises ATTACK if*the user is hit."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text

		rapid_spin
			name = "RAPID SPIN"
			power = 20
			accuracy = 100
			PP = 40
			max_PP = 40
			_type = NORMAL
			desc = "A high-speed*spinning attack."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				sleep(10)
				C.pack.draw_give_text(C,"[A.name] is no longer trapped!")
				C.battle.PVP_draw_text("[A.name] is no longer trapped!")
				A.wrapped = 0
				A.sstatus &= ~LEECH
				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2

		razor_wind
			name = "RAZOR WIND"
			power = 80
			accuracy = 75
			PP = 10
			max_PP = 10
			_type = NORMAL
			desc = "1st turn: Prepare*2nd turn: Attack"
			inc_crit = 2
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(two_turn_timer == 1)
					if(..())
						two_turn_timer = 0
						return
					two_turn_timer = 0
					var/M = type_acc(C,A,D)
					if(!M)return
					var/list/dmg = dmg(C,A,D,ATK,M)
					C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				else
					PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
					two_turn_timer++
					if(A == C.battle.P)
						C.pack.draw_give_text(C,"[A.name] whipped up winds!")
						C.battle.PVP_draw_text("Enemy [A.name] whipped up winds!")
					else
						C.pack.draw_give_text(C,"Enemy [A.name] whipped up winds!")
						C.battle.PVP_draw_text("[A.name] whipped up winds!")

				sleep(10)
				C.screen -= C.pack.text_window_text

		Return
			name = "RETURN"
			an_attack = 1
			power = 0
			accuracy = 100
			PP = 20
			max_PP = 20
			_type = NORMAL
			desc = "An attack that is*based on loyalty."
			tmnumber = 27
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				if(A.happiness <= 49)
					power = 20
				else if(A.happiness > 49 && A.happiness <= 99)
					power = 40
				else if(A.happiness > 99 && A.happiness <= 149)
					power = 80
				else if(A.happiness > 149)
					power = 102

				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text

		scratch
			name = "SCRATCH"
			power = 40
			accuracy = 100
			PP = 30
			max_PP = 30
			_type = NORMAL
			desc = "Scratches with*sharp claws."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text

		/*******Not finished***********/
		secret_power
			name = "SECRET POWER"
			power = 70
			accuracy = 100
			PP = 20
			max_PP = 20
			_type = NORMAL
			desc = "Can cause varying*effects."
			tmnumber = 43
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				//If target is alive and can lower, do it
				if(D.HP > 0 && !(D.status&31))
					if(prob(29.8))
						//Effect depends on surroundings. In grass, effect is POISON. In tall grass, effect is SLEEP. On the ocean, ATTACK lowers one stage. Underwater, DEFENSE lowers one stage. In a pond, SPEED lowers one stage. In sand, accuracy lowers one stage. In a cave, effect is FLINCH. On rocks, effect is CONFUSION. Elsewhere, effect is PARALYZE.
						//Do these
						if(istype(C.mob.loc,/turf/tallgrass))
							D.status = SLEEP
							D.slpcount = rand(1,7)
							C.battle.draw_level(D)
							if(D == C.battle.E)
								C.pack.draw_give_text(C,"Enemy [D.name]' put to sleep.")
								C.battle.PVP_draw_text("[D.name]' put to sleep.")
							else
								C.pack.draw_give_text(C,"[D.name]' put to sleep.")
								C.battle.PVP_draw_text("Enemy [D.name]' put to sleep.")
						else
							do_effect(C,D,PARA)
						//else if(istype(C.mob.loc,/turf/water))

				sleep(10)
				C.screen -= C.pack.text_window_text
		/******************/
		selfdestruct
			name = "SELFDESTRUCT"
			power = 400
			accuracy = 100
			PP = 5
			max_PP = 5
			_type = NORMAL
			desc = "Powerful but makes*the user faint."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(A.ability == "Damp" || D.ability == "Damp")
					C.pack.draw_give_text(C,"Damp prevents explosions!")
					C.battle.PVP_draw_text("Damp prevents explosions!")
					sleep(10)
					return
				var/M = type_acc(C,A,D)
				if(!M)
					A.HP = 0
					C.battle.draw_hp(A)
					C.battle.PVP_draw_hp(A)
					return 2


				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				A.HP = 0
				C.battle.draw_hp(A)
				C.battle.PVP_draw_hp(A)
				//If target is alive and can lower, do it
				sleep(10)
				C.screen -= C.pack.text_window_text

				return 2

		skull_bash
			name = "SKULL BASH"
			power = 100
			accuracy = 100
			PP = 15
			max_PP = 15
			_type = NORMAL
			desc = "1st turn: Prepare*2nd turn: Attack"
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(two_turn_timer == 1)
					if(..())
						//A.defmod = max(A.defmod-1,-6)
						two_turn_timer = 0
						return
					//A.defmod = max(A.defmod-1,-6)
					two_turn_timer = 0
					var/M = type_acc(C,A,D)
					if(!M)return
					var/list/dmg = dmg(C,A,D,ATK,M)
					C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
					sleep(10)
					if(touch_effect(C,A,D) && A.HP <= 0)return 2
				else
					PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
					two_turn_timer++
					if(A == C.battle.P)
						C.pack.draw_give_text(C,"[A.name] lowered its head!")
						C.battle.PVP_draw_text("Enemy [A.name] lowered its head!")
					else
						C.pack.draw_give_text(C,"Enemy [A.name] lowered its head!")
						C.battle.PVP_draw_text("[A.name] lowered its head!")

					sleep(10)
					if(A.defmod != 6)
						A.defmod = min(A.defmod+1,6)
						if(A == C.battle.P)
							C.pack.draw_give_text(C,"[A.name]' DEFENSE rose!")
							C.battle.PVP_draw_text("Enemy [A.name] DEFENSE rose!")
						else
							C.pack.draw_give_text(C,"Enemy [A.name] DEFENSE rose!")
							C.battle.PVP_draw_text("[A.name] DEFENSE rose!")


				sleep(10)

				C.screen -= C.pack.text_window_text

		slam
			name = "SLAM"
			power = 80
			accuracy = 75
			PP = 20
			max_PP = 20
			_type = NORMAL
			desc = "Slams the foe with*a tail, vine, etc."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text

		slash
			name = "SLASH"
			power = 70
			accuracy = 100
			PP = 20
			max_PP = 20
			_type = NORMAL
			desc = "Has a high criti-*cal hit ratio."
			inc_crit = 2
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text

		snore
			name = "SNORE"
			power = 40
			accuracy = 100
			PP = 15
			max_PP = 15
			_type = NORMAL
			desc = "An attack useable*only while asleep."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(A.status&SLEEP)
					if(D.ability == "Soundproof")
						C.pack.draw_give_text(C,"Soundproof prevents the attack!")
						C.battle.PVP_draw_text("Soundproof prevents the attack!")
						sleep(10)
						return
					var/M = type_acc(C,A,D)
					if(!M)return
					var/list/dmg = dmg(C,A,D,ATK,M)
					C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
					//Check for flinching
					sleep(10)
					if(flinch(C,A,D,grace(A,29.7)))return 1
				else
					C.pack.draw_give_text(C,"But it failed.")
					C.battle.PVP_draw_text("But it failed.")

				sleep(10)

		spike_cannon
			name = "SPIKE CANNON"
			power = 20
			accuracy = 100
			PP = 15
			max_PP = 15
			_type = NORMAL
			desc = "Fires spikes to*hit 2-5 times."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				mult_hits(C,A,D,2,5,ATK)
				sleep(10)
				C.screen -= C.pack.text_window_text

		stomp
			name = "STOMP"
			power = 65
			accuracy = 100
			PP = 20
			max_PP = 20
			_type = NORMAL
			desc = "An attack that may*cause flinching."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				if(flinch(C,A,D,grace(A,29.7)))return 1




		strength
			name = "STRENGTH"
			power = 80
			accuracy = 100
			PP = 15
			max_PP = 15
			_type = NORMAL
			desc = "A powerful physi-*cal attack."
			hmnumber = 4
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text
			field_effect(client/C)
				if(..())return
				C.pkmn.close_submenu()
				var/mob/player/P = C.mob
				if(!P.badges[1])
					C.noscroll = 1
					C.noinput = 1
					var/list/states = icon_states('biggertext.dmi')
					for(var/state in states)
						var/pos = findtext(state,",")
						var/_x = text2num(copytext(state,1,pos))
						var/_y = text2num(copytext(state,pos+1))

						C.pack.text_window += new/obj/menupieces(null,_x,_y,'biggertext.dmi',MOB_LAYER+6)
					C.pack.draw_give_text(C,"Sorry! A new BADGE*is required.")
					C.screen.Add(C.pack.text_window)
					sleep(20)
					C.screen.Remove(C.pack.text_window,C.pack.text_window_text)
					C.pack.text_window.Cut()
					C.pack.text_window_text.Cut()
					C.noscroll = 0
					C.noinput = 0
				else
					var/mob/pokemon/Pok = P.pokemon[C.pkmn.curs.at_which]
					C.pkmn.close_submenu()
					C.pkmn.close()
					C.noscroll = 1
					C.noinput = 1
					var/list/states = icon_states('biggertext.dmi')
					for(var/state in states)
						var/pos = findtext(state,",")
						var/_x = text2num(copytext(state,1,pos))
						var/_y = text2num(copytext(state,pos+1))

						C.pack.text_window += new/obj/menupieces(null,_x,_y,'biggertext.dmi',MOB_LAYER+6)
					C.pack.draw_give_text(C,"[Pok] used*STRENGTH!")
					C.screen.Add(C.pack.text_window)
					sleep(10)
					C.pack.draw_give_text(C,"[Pok] can*move boulders.")
					sleep(20)
					C.screen.Remove(C.pack.text_window,C.pack.text_window_text)
					C.pack.text_window.Cut()
					C.pack.text_window_text.Cut()
					C.noscroll = 0
					C.noinput = 0

		swift
			name = "SWIFT"
			power = 60
			accuracy = 100
			PP = 20
			max_PP = 20
			_type = NORMAL
			desc = "An attack that*never misses."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				//Regular attack;no stat changing or status effect inducing
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				never_miss(C,A,D,ATK)
				sleep(10)

		tackle
			name = "TACKLE"
			power = 35
			accuracy = 95
			PP = 35
			max_PP = 35
			_type = NORMAL
			desc = "A full-body charge*attack."

			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				//Regular attack;no stat changing or status effect inducing
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text







		take_down
			name = "TAKE DOWN"
			power = 90
			accuracy = 85
			PP = 20
			max_PP = 20
			_type = NORMAL
			desc = "A tackle that also*hurts the user."

			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				recoil(C,A,dmg[1])
				C.screen -= C.pack.text_window_text
				if(A.HP > 0)
					if(touch_effect(C,A,D) && A.HP <= 0)return 2
				if(A.HP <= 0)return 2

		//Safeguard prevents confusion?
		thrash
			name = "THRASH"
			power = 90
			accuracy = 100
			PP = 20
			max_PP = 20
			_type = NORMAL
			desc = "Works 2-3 turns*and confuses user."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())
					turn_counter = 0
					return
				if(!turn_counter)
					PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
					turn_counter = rand(2,3)
				else
					turn_counter--
				//Not sure what happens when trying to thrash a ghost...
				var/M = type_acc(C,A,D)
				if(!M)
					turn_counter = 0
					if(!(A.sstatus&CONF) && A.ability != "Own Tempo" && !safe(C,A))
						do_effect(C,A,"conf")
					sleep(10)
					return
				//Move finished
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)

				if(!turn_counter)
					if(!(A.sstatus&CONF) && A.ability != "Own Tempo" && !safe(C,A))
						do_effect(C,A,"conf")
				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text

		tri_attack
			name = "TRI ATTACK"
			power = 80
			accuracy = 100
			PP = 10
			max_PP = 10
			_type = NORMAL
			desc = "Fires three kinds*of beams at once."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				//If target is alive and can lower, do it
				if(D.HP > 0 && !(D.status&31) && !safe(C,D))
					if(prob(grace(A,9.8)))
						var/_stat = pick(list(PARA,BURN,FROZE))
						if((_stat==PARA) && !(D.sub || D.subbroken) && D.ability != "Limber" && D.ability != "Shield Dust")
							do_effect(C,D,PARA)
						else if((_stat==FROZE) && !(D.sub || D.subbroken) && D.ability != "Magma Armor" && D.ability != "Shield Dust")
							do_effect(C,D,FROZE)
						else
							if(D.ability != "Water Veil" && D.ability != "Shield Dust")
								do_effect(C,D,BURN)

				sleep(10)
				C.screen -= C.pack.text_window_text

		uproar
			name = "UPROAR"
			power = 50
			accuracy = 100
			PP = 10
			max_PP = 10
			_type = NORMAL
			desc = "No POK@MON can*fall asleep."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())
					turn_counter = 0
					return
				if(!turn_counter)
					PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
					turn_counter = rand(2,5)
				else
					turn_counter--
				if(D.ability == "Soundproof")
					C.pack.draw_give_text(C,"Soundproof prevents the attack!")
					C.battle.PVP_draw_text("Soundproof prevents the attack!")
					turn_counter = 0
					sleep(10)
					return
				var/M = type_acc(C,A,D)
				if(!M)
					turn_counter = 0
					sleep(10)
					return
				//Move finished
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)

				sleep(10)
				C.screen -= C.pack.text_window_text


		vicegrip
			name = "VICEGRIP"
			power = 55
			accuracy = 100
			PP = 30
			max_PP = 30
			_type = NORMAL
			desc = "Grips with power-*ful pincers."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text

		weather_ball
			name = "WEATHER BALL"
			power = 50
			accuracy = 100
			PP = 10
			max_PP = 10
			_type = NORMAL
			desc = "Changes with the*weather."


			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				//Regular attack;no stat changing or status effect inducing
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(A.ability != "Air Lock" && D.ability != "Air Lock" && A.ability != "Cloud Nine" && D.ability != "Cloud Nine")
					if(C.battle.sunny)
						_type = FIRE
						power *= 2
					if(C.battle.rainy)
						_type = WATER
						power *= 2
					if(C.battle.sandstorm)
						_type = ROCK
						power *= 2
					if(C.battle.hail)
						_type = ICE
						power *= 2

				var/M = type_acc(C,A,D)
				if(!M)return
				var/tpow = ATK
				if(_type != ROCK && _type != NORMAL)
					tpow = SATK
				var/list/dmg = dmg(C,A,D,tpow,M)
				C.battle.do_damage(A,D,dmg[1],SING,tpow,dmg[2],M,1)
				//If target is alive and can lower, do it
				power = 50
				_type = NORMAL
				sleep(10)
				C.screen -= C.pack.text_window_text


		wrap
			name = "WRAP"
			power = 15
			accuracy = 45
			PP = 20
			max_PP = 20
			_type = NORMAL
			desc = "Squeezes the foe*for 2-5 turns."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				sleep(10)
				if(D == C.battle.E)
					C.pack.draw_give_text(C,"Enemy [D.name] was wrapped.")
					C.battle.PVP_draw_text("[D.name] was wrapped.")
				else
					C.pack.draw_give_text(C,"[D.name] was wrapped.")
					C.battle.PVP_draw_text("Enemy [D.name] was wrapped.")
				D.wrapped = rand(2,5)
				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2





/*******************************END NORMAL********************************/
/********************************POISON***********************************/
		acid
			name = "ACID"
			power = 40
			accuracy = 100
			PP = 30
			max_PP = 30
			_type = POISON
			desc = "An attack that may*lower DEFENSE."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				//If target is alive and can lower, do it
				if(D.HP > 0 && D.defmod > -6 && !D.mist && !(D.sub || D.subbroken) && !(D.ability == "Clear Body" || D.ability == "White Smoke"))
					if(prob(grace(A,9.8)))
						D.defmod--
						if(D == C.battle.E)
							C.pack.draw_give_text(C,"Enemy [D.name]' DEFENSE fell.")
							C.battle.PVP_draw_text("[D.name]' DEFENSE fell.")
						else
							C.pack.draw_give_text(C,"[D.name]' DEFENSE fell.")
							C.battle.PVP_draw_text("Enemy [D.name]' DEFENSE fell.")

		acid_armor
			name = "ACID ARMOR"
			power = 0
			accuracy = 100
			PP = 40
			max_PP = 40
			_type = POISON
			snatchable = 1
			desc = "Sharply raises the*user' DEFENSE."
			effect(client/C,mob/pokemon/A,mob/pokemon/D,snatch)
				if(!snatch)
					if(..())return
				if(!snatch)
					PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting && !snatch)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(!snatch)
					if(A == C.battle.E )
						if(C.battle.first == A && C.battle.pmove.name == "SNATCH")
							return
					else
						if(C.battle.first == A && C.battle.emove.name == "SNATCH")
							return

				if(A.defmod == 6 || (A.def*stat_mod["[A.defmod]"] >= 999))
					C.pack.draw_give_text(C,"It won# have any effect.")
					C.battle.PVP_draw_text("It won# have any effect.")
				else
					A.defmod = min(A.defmod+2,6)
					if(A == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [A.name]' DEFENSE sharply*rose!")
						C.battle.PVP_draw_text("[A.name]' DEFENSE sharply*rose!")
					else
						C.pack.draw_give_text(C,"[A.name]' DEFENSE sharply*rose!")
						C.battle.PVP_draw_text("Enemy [A.name]' DEFENSE sharply*rose!")

				sleep(10)
				C.screen -= C.pack.text_window_text

		poison_gas
			name = "POISON GAS"
			power = 0
			accuracy = 55
			PP = 40
			max_PP = 40
			_type = POISON
			desc = "A move that may*poison the foe."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					sleep(10)
					return
				if(!C.battle.accuracy_check(src,A,D))return
				//dmg mod checks for STAB and crit
				var/obj/attack/last = (D == C.battle.E)?(C.battle.lastemove):(C.battle.lastpmove)
				if(D == C.battle.first && istype(last,/obj/attack/magic_coat))
					C.pack.draw_give_text(C,"MAGIC COAT reflects the attack!")
					C.battle.PVP_draw_text("MAGIC COAT reflects the attack!")
					sleep(5)
					poison(C,A)

				else
					poison(C,D)

				sleep(10)
				C.screen -= C.pack.text_window_text

		poisonpowder
			name = "POISONPOWDER"
			power = 0
			accuracy = 75
			PP = 35
			max_PP = 35
			_type = POISON
			desc = "A move that may*poison the foe."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					sleep(10)
					return
				if(!C.battle.accuracy_check(src,A,D))return
				var/obj/attack/last = (D == C.battle.E)?(C.battle.lastemove):(C.battle.lastpmove)
				if(D == C.battle.first && istype(last,/obj/attack/magic_coat))
					C.pack.draw_give_text(C,"MAGIC COAT reflects the attack!")
					C.battle.PVP_draw_text("MAGIC COAT reflects the attack!")
					sleep(5)
					poison(C,A)

				else
					poison(C,D)

				sleep(10)
				C.screen -= C.pack.text_window_text

		poison_sting
			name = "POISON STING"
			power = 15
			accuracy = 100
			PP = 35
			max_PP = 35
			_type = POISON
			desc = "An attack that may*poison the target."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				//If target is alive and can lower, do it
				if(D.type1 != POISON && D.type2 != POISON)
					if(D.HP > 0 && !(D.status&31) && !(D.sub || D.subbroken) && !safe(C,D) && D.ability != "Immunity")
						if(prob(grace(A,29.7)))
							do_effect(C,D,POIS)

				sleep(10)
				C.screen -= C.pack.text_window_text

		poison_fang
			name = "POISON FANG"
			power = 50
			accuracy = 100
			PP = 15
			max_PP = 15
			_type = POISON
			desc = "An attack that may*poison the target."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				//If target is alive and can lower, do it
				if(D.type1 != POISON && D.type2 != POISON)
					if(D.HP > 0 && !(D.status&31) && !(D.sub || D.subbroken) && !safe(C,D) && D.ability != "Immunity")
						if(prob(grace(A,29.7)))
							D.status = POIS
							D.sstatus |= TOXIC
							D.cum = 1
							C.battle.draw_level(D)
							C.battle.PVP_draw_level(D)
							if(A == C.battle.E)
								C.pack.draw_give_text(C,"Enemy [D.name]' badly poisoned!")
								C.battle.PVP_draw_text("[D.name]' badly poisoned!")
							else
								C.pack.draw_give_text(C,"[D.name]' badly poisoned!")
								C.battle.PVP_draw_text("Enemy [D.name]' badly poisoned!")

				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text

		poison_tail
			name = "POISON TAIL"
			power = 50
			accuracy = 100
			PP = 25
			max_PP = 25
			_type = POISON
			desc = "High crit rate.*May poison."
			inc_crit = 2
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				//If target is alive and can lower, do it
				if(D.type1 != POISON && D.type2 != POISON)
					if(D.HP > 0 && !(D.status&31) && !(D.sub || D.subbroken) && !safe(C,D) && D.ability != "Immunity")
						if(prob(grace(A,9.8)))
							do_effect(C,D,POIS)

				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text

		sludge
			name = "SLUDGE"
			power = 65
			accuracy = 100
			PP = 20
			max_PP = 20
			_type = POISON
			desc = "An attack that may*poison the foe."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				//If target is alive and can lower, do it
				if(D.type1 != POISON && D.type2 != POISON)
					if(D.HP > 0 && !(D.status&31) && !(D.sub || D.subbroken) && !safe(C,D) && D.ability != "Immunity")
						if(prob(grace(A,9.8)))
							do_effect(C,D,POIS)

				sleep(10)
				C.screen -= C.pack.text_window_text

		sludge_bomb
			name = "SLUDGE BOMB"
			power = 90
			accuracy = 100
			PP = 10
			max_PP = 10
			_type = POISON
			desc = "An attack that may*poison the foe."
			tmnumber = 36
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				//If target is alive and can lower, do it
				if(D.type1 != POISON && D.type2 != POISON)
					if(D.HP > 0 && !(D.status&31) && !(D.sub || D.subbroken) && !safe(C,D) && D.ability != "Immunity")
						if(prob(grace(A,29.7)))
							do_effect(C,D,POIS)

				sleep(10)
				C.screen -= C.pack.text_window_text

		smog
			name = "SMOG"
			power = 20
			accuracy = 70
			PP = 20
			max_PP = 20
			_type = POISON
			desc = "An attack that may*poison the foe."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				//If target is alive and can lower, do it
				if(D.type1 != POISON && D.type2 != POISON)
					if(D.HP > 0 && !(D.status&31) && !(D.sub || D.subbroken) && !safe(C,D) && D.ability != "Immunity")
						if(prob(grace(A,39.8)))
							do_effect(C,D,POIS)

				sleep(10)
				C.screen -= C.pack.text_window_text

		toxic
			name = "TOXIC"
			power = 0
			accuracy = 85
			PP = 10
			max_PP = 10
			_type = POISON
			desc = "A poison move with*increasing damage."
			tmnumber = 6
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					sleep(10)
					return
				if(D.ability == "Immunity")
					C.pack.draw_give_text(C,"Immunity prevents poison!")
					C.battle.PVP_draw_text("Immunity prevents poison!")
					sleep(10)
					return
				if(!C.battle.accuracy_check(src,A,D))return
				var/obj/attack/last = (D == C.battle.E)?(C.battle.lastemove):(C.battle.lastpmove)
				if(D == C.battle.first && istype(last,/obj/attack/magic_coat))
					C.pack.draw_give_text(C,"MAGIC COAT reflects the attack!")
					C.battle.PVP_draw_text("MAGIC COAT reflects the attack!")
					sleep(5)
					if(A.type1 == POISON || A.type2 == POISON || A.type1 == STEEL || A.type2 == STEEL)
						C.pack.draw_give_text(C,"It won# have any effect.")
						C.battle.PVP_draw_text("It won# have any effect.")
						sleep(10)
						C.screen -= C.pack.text_window_text
						return

					if(!(A.status&31) && !(A.sub || A.subbroken) && !safe(C,A))
						//Turn on confusion bit
						A.status = POIS
						A.sstatus |= TOXIC
						C.battle.draw_level(A)
						C.battle.PVP_draw_level(A)
						if(A == C.battle.E)
							C.pack.draw_give_text(C,"Enemy [A.name]' badly poisoned!")
							C.battle.PVP_draw_text("[A.name]' badly poisoned!")
						else
							C.pack.draw_give_text(C,"[A.name]' badly poisoned!")
							C.battle.PVP_draw_text("Enemy [A.name]' badly poisoned!")
						A.cum = 1
					else
						C.pack.draw_give_text(C,"But it failed.")
						C.battle.PVP_draw_text("But it failed.")
				else
					if(D.type1 == POISON || D.type2 == POISON || D.type1 == STEEL || D.type2 == STEEL)
						C.pack.draw_give_text(C,"It won# have any effect.")
						C.battle.PVP_draw_text("It won# have any effect.")
						sleep(10)
						C.screen -= C.pack.text_window_text
						return
					//dmg mod checks for STAB and crit
					if(!(D.status&31) && !(D.sub || D.subbroken) && !safe(C,D))
						//Turn on confusion bit
						D.status = POIS
						D.sstatus |= TOXIC
						C.battle.draw_level(D)
						C.battle.PVP_draw_level(D)
						if(D == C.battle.E)
							C.pack.draw_give_text(C,"Enemy [D.name]' badly poisoned!")
							C.battle.PVP_draw_text("[D.name]' badly poisoned!")
						else
							C.pack.draw_give_text(C,"[D.name]' badly poisoned!")
							C.battle.PVP_draw_text("Enemy [D.name]' badly poisoned!")
						D.cum = 1
					else
						C.pack.draw_give_text(C,"But it failed.")
						C.battle.PVP_draw_text("But it failed.")

				sleep(10)
				C.screen -= C.pack.text_window_text
/*********************************END POISON************************/

/*********************************PSYCHIC***************************/
		agility
			name = "AGILITY"
			power = 0
			accuracy = 100
			PP = 30
			max_PP = 30
			_type = PSYCHIC
			snatchable = 1
			desc = "Sharply increases*the user' SPEED."
			effect(client/C,mob/pokemon/A,mob/pokemon/D,snatch)
				if(!snatch)
					if(..())return
				if(!snatch)PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting && !snatch)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed.")
					sleep(10)
					return
				if(!snatch)
					if(A == C.battle.E )
						if(C.battle.first == A && C.battle.pmove.name == "SNATCH")
							return
					else
						if(C.battle.first == A && C.battle.emove.name == "SNATCH")
							return

				if(A.aglmod == 6 || (A.speed*stat_mod["[A.aglmod]"] >= 999))
					C.pack.draw_give_text(C,"It won# have any effect.")
					C.battle.PVP_draw_text("It won# have any effect.")
				else
					A.aglmod = min(A.aglmod+2,6)
					if(A == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [A.name]' SPEED sharply*rose!")
						C.battle.PVP_draw_text("[A.name]' SPEED sharply*rose!")
					else
						C.pack.draw_give_text(C,"[A.name]' SPEED sharply*rose!")
						C.battle.PVP_draw_text("Enemy [A.name]' SPEED sharply*rose!")

				sleep(10)
				C.screen -= C.pack.text_window_text

		confusion
			name = "CONFUSION"
			power = 50
			accuracy = 100
			PP = 25
			max_PP = 25
			_type = PSYCHIC
			desc = "An attack that may*cause confusion."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,SATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,SATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				//If target is alive and can lower, do it
				if(D.HP > 0 && !(D.sstatus&CONF) && !(D.sub || D.subbroken) && D.ability != "Shield Dust" && D.ability != "Own Tempo" && !safe(C,D))
					//Turn on confusion bit
					if(prob(grace(A,9.8)))
						do_effect(C,D,"conf")

				sleep(10)
				C.screen -= C.pack.text_window_text

		dream_eater
			name = "DREAM EATER"
			power = 100
			accuracy = 100
			PP = 15
			max_PP = 15
			_type = PSYCHIC
			desc = "Steals HP from a*sleeping victim."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(!(D.status&SLEEP))
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
				else
					var/M = type_acc(C,A,D)
					if(!M)return
					var/list/dmg = dmg(C,A,D,SATK,M)
					var/suck = (dmg[1] > D.HP)?(max(round(D.HP/2),1)):(max(round(dmg[1]/2),1))
					C.battle.do_damage(A,D,dmg[1],SING,SATK,dmg[2],M,1)
					//If target is alive and can lower, do it
					sleep(10)


					A.HP = min(A.HP+suck,A.MAX_HP)
					C.battle.draw_hp(A)
					C.battle.PVP_draw_hp(A)
					if(A == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [A.name] ate [D.name]'*dream.")
						C.battle.PVP_draw_text("[A.name] ate Enemy [D.name]'*dream.")
					else
						C.pack.draw_give_text(C,"[A.name] ate Enemy [D.name]'*dream.")
						C.battle.PVP_draw_text("Enemy [A.name] ate [D.name]'*dream.")


					//Takes some HP
					//If target is alive and can lower, do it

				sleep(10)
				C.screen -= C.pack.text_window_text

		extrasensory
			name = "EXTRASENSORY"
			power = 80
			accuracy = 100
			PP = 30
			max_PP = 30
			_type = PSYCHIC
			desc = "An attack that may*cause flinching."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,SATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,SATK,dmg[2],M,1)
				//Check for flinching
				sleep(10)
				if(flinch(C,A,D,grace(A,9.8)))return 1

		mist_ball
			name = "MIST BALL"
			power = 70
			accuracy = 100
			PP = 5
			max_PP = 5
			_type = PSYCHIC
			desc = "An attack that may*lower SPCL.DEF."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,SATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,SATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				//If target is alive and can lower, do it
				if(D.HP > 0 && D.sdefmod > -6 && !D.mist && !(D.sub || D.subbroken) && !(D.ability == "Clear Body" || D.ability == "White Smoke"))
					if(prob(grace(A,49.8)))
						D.sdefmod--
						if(D == C.battle.E)
							C.pack.draw_give_text(C,"Enemy [D.name]' SPECIAL DEFENSE*fell.")
							C.battle.PVP_draw_text("[D.name]' SPECIAL DEFENSE*fell.")
						else
							C.pack.draw_give_text(C,"[D.name]' SPECIAL DEFENSE*fell.")
							C.battle.PVP_draw_text("Enemy [D.name]' SPECIAL DEFENSE*fell.")
						sleep(10)

		psybeam
			name = "PSYBEAM"
			power = 65
			accuracy = 100
			PP = 20
			max_PP = 20
			_type = PSYCHIC
			desc = "An attack that may*confuse the foe."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,SATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,SATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				//If target is alive and can lower, do it
				if(D.HP > 0 && !(D.sstatus&CONF) && !(D.sub || D.subbroken) && D.ability != "Shield Dust" && D.ability != "Own Tempo" && !safe(C,D))
					//Turn on confusion bit
					if(prob(grace(A,9.8)))
						do_effect(C,D,"conf")

				sleep(10)
				C.screen -= C.pack.text_window_text

		psycho_boost
			name = "PSYCHO BOOST"
			power = 140
			accuracy = 90
			PP = 5
			max_PP = 5
			_type = PSYCHIC
			desc = "Lower' user'*SPCL.ATK"
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,SATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,SATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				if(A.satkmod != -6)
					C.pack.draw_give_text(C,"[A.name]' SPECIAL ATTACK fell*sharply!")
					C.battle.PVP_draw_text("[A.name]' SPECIAL ATTACK fell*sharply!")
					A.satkmod = max(A.satkmod-2,-6)
				sleep(10)
				C.screen -= C.pack.text_window_text

		psychic
			name = "PSYCHIC"
			power = 90
			accuracy = 100
			PP = 10
			max_PP = 10
			_type = PSYCHIC
			desc = "An attack that may*lower SPCL.DEF."
			tmnumber = 29
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,SATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,SATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				//If target is alive and can lower, do it
				if(D.HP > 0 && D.sdefmod > -6 && !D.mist && !(D.sub || D.subbroken) && !(D.ability == "Clear Body" || D.ability == "White Smoke"))
					if(prob(grace(A,9.8)))
						D.sdefmod--
						if(D == C.battle.E)
							C.pack.draw_give_text(C,"Enemy [D.name]' SPECIAL DEFENSE*fell.")
							C.battle.PVP_draw_text("[D.name]' SPECIAL DEFENSE*fell.")
						else
							C.pack.draw_give_text(C,"[D.name]' SPECIAL DEFENSE*fell.")
							C.battle.PVP_draw_text("Enemy [D.name]' SPECIAL DEFENSE*fell.")
						sleep(10)

		luster_purge
			name = "LUSTER PURGE"
			power = 70
			accuracy = 100
			PP = 5
			max_PP = 5
			_type = PSYCHIC
			desc = "An attack that may*lower SPCL.DEF."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,SATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,SATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				//If target is alive and can lower, do it
				if(D.HP > 0 && D.sdefmod > -6 && !D.mist && !(D.sub || D.subbroken) && !(D.ability == "Clear Body" || D.ability == "White Smoke"))
					if(prob(grace(A,49.7)))
						D.sdefmod--
						if(D == C.battle.E)
							C.pack.draw_give_text(C,"Enemy [D.name]' SPECIAL DEFENSE*fell.")
							C.battle.PVP_draw_text("[D.name]' SPECIAL DEFENSE*fell.")
						else
							C.pack.draw_give_text(C,"[D.name]' SPECIAL DEFENSE*fell.")
							C.battle.PVP_draw_text("Enemy [D.name]' SPECIAL DEFENSE*fell.")
						sleep(10)

/**************************************END PSYCHIC***************************/

/***********************************ROCK***********************/
		ancientpower
			name = "ANCIENTPOWER"
			power = 60
			accuracy = 100
			PP = 5
			max_PP = 5
			_type = ROCK
			desc = "An attack that may*raise all stats."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				if(D.HP > 0)
					if(prob(grace(A,9.8)))
						A.strmod = min(A.strmod+1,6)
						A.defmod = min(A.defmod+1,6)
						A.aglmod = min(A.aglmod+1,6)
						A.satkmod = min(A.satkmod+1,6)
						A.sdefmod = min(A.sdefmod+1,6)
						if(A == C.battle.E)
							C.pack.draw_give_text(C,"Enemy [A.name]' abilities rose!")
							C.battle.PVP_draw_text("[A.name]' abilities rose!")
						else
							C.pack.draw_give_text(C,"[A.name]' abilities rose!")
							C.battle.PVP_draw_text("Enemy [A.name]' abilities rose!")
				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2

		rock_blast
			name = "ROCK BLAST"
			power = 25
			accuracy = 80
			PP = 10
			max_PP = 10
			_type = ROCK
			desc = "Tosses rocks that*strike 2-5 times."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				mult_hits(C,A,D,2,5,ATK)
				sleep(10)
				C.screen -= C.pack.text_window_text


		rock_tomb
			name = "ROCK TOMB"
			power = 50
			accuracy = 80
			PP = 10
			max_PP = 10
			_type = ROCK
			desc = "A rock attack that*lowers SPEED."
			tmnumber = 39
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				//If target is alive and can lower, do it
				if(D.HP > 0 && D.aglmod > -6 && !D.mist && !(D.sub || D.subbroken) && !(D.ability == "Clear Body" || D.ability == "White Smoke"))
					D.aglmod--
					if(D == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [D.name]' SPEED fell.")
						C.battle.PVP_draw_text("[D.name]' SPEED fell.")
					else
						C.pack.draw_give_text(C,"[D.name]' SPEED fell.")
						C.battle.PVP_draw_text("Enemy [D.name]' SPEED fell.")

				sleep(10)


		rock_slide
			name = "ROCK SLIDE"
			power = 75
			accuracy = 90
			PP = 10
			max_PP = 10
			_type = ROCK
			desc = "Large boulders are*hurled at the foe.*It may make the*foe flinch."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				if(flinch(C,A,D,grace(A,29.7)))return 1

		rock_throw
			name = "ROCK THROW"
			power = 50
			accuracy = 65
			PP = 15
			max_PP = 15
			_type = ROCK
			desc = "Drops rocks on the*enemy."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				C.screen -= C.pack.text_window_text

		rollout
			name = "ROLLOUT"
			power = 30
			accuracy = 90
			PP = 20
			max_PP = 20
			_type = ROCK
			desc = "A 5-turn rolling*attack that becomes*stronger each time*it hits."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())
					power = 30
					turn_counter = 0
					return
				if(!turn_counter)
					PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
					turn_counter = 5
					power = 30
				else
					power *= 2
					turn_counter--

				var/M = type_acc(C,A,D)

				if(!M)
					power = 30
					turn_counter = 0
					return

				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text

		hail
			name = "HAIL"
			power = 0
			accuracy = 100
			PP = 10
			max_PP = 10
			_type = ICE
			desc = "Inflicts damage*every turn."
			tmnumber = 7
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return

				C.battle.sunny = 0
				C.battle.rainy = 0
				C.battle.sandstorm = 0
				C.battle.hail = 5
				C.pack.draw_give_text(C,"Hail starts to fall.")
				C.battle.PVP_draw_text("Hail starts to fall.")
				sleep(10)
				if(C.battle.E.pname == "CASTFORM" && C.battle.E.type1 != ICE)
					C.battle.E.type1 = ICE
					C.pack.draw_give_text(C,"Enemy CASTFORM' type is now ICE!")
					C.battle.PVP_draw_text("CASTFORM' type is now ICE!")
					C.battle.draw_enemy_pic()
					if(C.battle.pvp)C.battle.pvp.battle.draw_player_pic()
					sleep(10)

				if(C.battle.P.pname == "CASTFORM" && C.battle.P.type1 != ICE)
					C.battle.P.type1 = ICE
					C.pack.draw_give_text(C,"CASTFORM' type is now ICE!")
					C.battle.PVP_draw_text("Enemy CASTFORM' type is now ICE!")
					if(C.battle.pvp)C.battle.pvp.battle.draw_enemy_pic()
					C.battle.draw_player_pic()
					sleep(10)

				C.screen -= C.pack.text_window_text

		sandstorm
			name = "SANDSTORM"
			power = 0
			accuracy = 100
			PP = 10
			max_PP = 10
			_type = ROCK
			desc = "Inflicts damage*every turn."
			tmnumber = 37
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return

				C.battle.sunny = 0
				C.battle.rainy = 0
				C.battle.sandstorm = 5
				C.battle.hail = 0
				C.pack.draw_give_text(C,"A sandstorm brews.")
				C.battle.PVP_draw_text("A sandstorm brews.")
				if(C.battle.E.pname == "CASTFORM" && C.battle.E.type1 != NORMAL)
					C.battle.E.type1 = NORMAL
					C.battle.draw_enemy_pic()
					if(C.battle.pvp)C.battle.pvp.battle.draw_player_pic()
					sleep(10)

				if(C.battle.P.pname == "CASTFORM" && C.battle.P.type1 != NORMAL)
					C.battle.P.type1 = NORMAL
					if(C.battle.pvp)C.battle.pvp.battle.draw_enemy_pic()
					C.battle.draw_player_pic()
					sleep(10)
				sleep(10)
				C.screen -= C.pack.text_window_text
/****************************END ROCK*******************/

/**************************STEEL************************/
		doom_desire
			name = "DOOM DESIRE"
			power = 150
			accuracy = 85
			PP = 5
			max_PP = 5
			_type = STEEL
			desc = "Hits two*turns later."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				//Hrm...
				//Only Jirachi learns it...
				//Suppose it works like future sight... Just attacks two turns later, must be alive to use it
				//Check that, could be sketched, transformed, mimiced
				//Works just like future sight
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(A == C.battle.E)
					if(C.battle.efsight)
						C.pack.draw_give_text(C,"But it failed.")
						C.battle.PVP_draw_text("But it failed!")
						sleep(10)
						return

					C.battle.efsight = 10
					C.battle.efsightpow = A
					C.pack.draw_give_text(C,"Enemy [A.name] foresaw an attack!")
					C.battle.PVP_draw_text("[A.name] foresaw an attack!")
				else
					if(C.battle.pfsight)
						C.pack.draw_give_text(C,"But it failed.")
						C.battle.PVP_draw_text("But it failed!")
						sleep(10)
						return

					C.battle.pfsight = 10
					C.battle.pfsightpow = A
					C.pack.draw_give_text(C,"[A.name] foresaw an attack!")
					C.battle.PVP_draw_text("Enemy [A.name] foresaw an attack!")

				sleep(10)

		iron_tail
			name = "IRON TAIL"
			power = 100
			accuracy = 75
			PP = 15
			max_PP = 15
			_type = STEEL
			desc = "An attack that may*reduce DEFENSE."
			tmnumber = 23
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				//If target is alive and can lower, do it
				if(D.HP > 0 && D.defmod > -6 && !D.mist && !(D.sub || D.subbroken) && !(D.ability == "Clear Body" || D.ability == "White Smoke"))
					if(prob(grace(A,29.7)))
						D.defmod--
						if(D == C.battle.E)
							C.pack.draw_give_text(C,"Enemy [D.name]' DEFENSE fell.")
							C.battle.PVP_draw_text("[D.name]' DEFENSE fell.")
						else
							C.pack.draw_give_text(C,"[D.name]' DEFENSE fell.")
							C.battle.PVP_draw_text("Enemy [D.name]' DEFENSE fell.")
						sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2

		metal_claw
			name = "METAL CLAW"
			power = 50
			accuracy = 95
			PP = 35
			max_PP = 35
			_type = STEEL
			desc = "An attack that may*up user' ATTACK."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				//If target is alive and can lower, do it
				if(D.HP > 0 && A.strmod < 6)
					if(prob(grace(A,9.8)))
						A.strmod++
						if(A == C.battle.E)
							C.pack.draw_give_text(C,"Enemy [A.name]' ATTACK rose.")
							C.battle.PVP_draw_text("[A.name]' ATTACK rose.")
						else
							C.pack.draw_give_text(C,"[A.name]' ATTACK rose.")
							C.battle.PVP_draw_text("Enemy [A.name]' ATTACK rose.")
						sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2

		meteor_mash
			name = "METEOR MASH"
			power = 100
			accuracy = 85
			PP = 10
			max_PP = 10
			_type = STEEL
			desc = "An attack that may*up user' ATTACK."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				//If target is alive and can lower, do it
				if(D.HP >0 && A.strmod < 6)
					if(prob(grace(A,19.8)))
						A.strmod++
						if(A == C.battle.E)
							C.pack.draw_give_text(C,"Enemy [A.name]' ATTACK rose.")
							C.battle.PVP_draw_text("[A.name]' ATTACK rose.")
						else
							C.pack.draw_give_text(C,"[A.name]' ATTACK rose.")
							C.battle.PVP_draw_text("Enemy [A.name]' ATTACK rose.")
						sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2

		steel_wing
			name = "STEEL WING"
			power = 70
			accuracy = 90
			PP = 25
			max_PP = 25
			_type = STEEL
			desc = "Stiff wings strike*the foe."
			tmnumber = 47
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				//Raises defense

				if(D.HP> 0 && A.defmod < 6)
					if(prob(grace(A,19.8)))
						A.defmod++
						if(A == C.battle.E)
							C.pack.draw_give_text(C,"Enemy [A.name]' DEFENSE rose.")
							C.battle.PVP_draw_text("[A.name]' DEFENSE rose.")
						else
							C.pack.draw_give_text(C,"[A.name]' DEFENSE rose.")
							C.battle.PVP_draw_text("Enemy [A.name]' DEFENSE rose.")
						sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2

/****************************************END STEEL**********************************/

/***************************************WATER***************************************/
		bubble
			name = "BUBBLE"
			power = 20
			accuracy = 100
			PP = 30
			max_PP = 30
			_type = WATER
			desc = "An attack that may*reduce SPEED."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,SATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,SATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				//If target is alive and can lower, do it
				if(D.HP > 0 && D.aglmod > -6 && !D.mist && !(D.sub || D.subbroken) && !(D.ability == "Clear Body" || D.ability == "White Smoke"))
					if(prob(grace(A,9.8)))
						D.aglmod--
						if(D == C.battle.E)
							C.pack.draw_give_text(C,"Enemy [D.name]' SPEED fell.")
							C.battle.PVP_draw_text("[D.name]' SPEED fell.")
						else
							C.pack.draw_give_text(C,"[D.name]' SPEED fell.")
							C.battle.PVP_draw_text("Enemy [D.name]' SPEED fell.")
						sleep(10)

		bubblebeam
			name = "BUBBLEBEAM"
			power = 65
			accuracy = 100
			PP = 20
			max_PP = 20
			_type = WATER
			desc = "An attack that may*reduce SPEED."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,SATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,SATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				//If target is alive and can lower, do it
				if(D.HP > 0 && D.aglmod > -6 && !D.mist && !(D.sub || D.subbroken) && !(D.ability == "Clear Body" || D.ability == "White Smoke"))
					if(prob(grace(A,9.8)))
						D.aglmod--
						if(D == C.battle.E)
							C.pack.draw_give_text(C,"Enemy [D.name]' SPEED fell.")
							C.battle.PVP_draw_text("[D.name]' SPEED fell.")
						else
							C.pack.draw_give_text(C,"[D.name]' SPEED fell.")
							C.battle.PVP_draw_text("Enemy [D.name]' SPEED fell.")
						sleep(10)

		clamp
			name = "CLAMP"
			power = 35
			accuracy = 75
			PP = 10
			max_PP = 10
			_type = WATER
			desc = "Traps the foe for*2-5 turns."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,SATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,SATK,dmg[2],M,1)
				sleep(10)
				if(D == C.battle.E)
					C.pack.draw_give_text(C,"Enemy [D.name] was trapped.")
					C.battle.PVP_draw_text("[D.name] was trapped.")
				else
					C.pack.draw_give_text(C,"[D.name] was trapped.")
					C.battle.PVP_draw_text("Enemy [D.name] was trapped.")
				D.wrapped = rand(2,5)
				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2

		crabhammer
			name = "CRABHAMMER"
			power = 90
			accuracy = 85
			PP = 10
			max_PP = 10
			_type = WATER
			desc = "Has a high criti-*cal hit ratio."
			inc_crit = 2
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,SATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,SATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text

		water_pulse
			name = "WATER PULSE"
			power = 60
			accuracy = 100
			PP = 20
			max_PP = 20
			_type = WATER
			desc = "An attack that may*cause confusion."
			tmnumber = 3
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,SATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,SATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				//If target is alive and can lower, do it
				if(D.HP > 0 && !(D.sstatus&CONF) && !(D.sub || D.subbroken) && D.ability != "Shield Dust" && D.ability != "Own Tempo" && !safe(C,D))
					//Turn on confusion bit
					if(prob(grace(A,19.9)))
						do_effect(C,D,"conf")

						sleep(10)
				C.screen -= C.pack.text_window_text

		water_spout
			name = "WATER SPOUT"
			power = 150
			accuracy = 100
			PP = 5
			max_PP = 5
			_type = WATER

			desc = "Stronger if the*user' HP is high."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = C.battle.type_matchup(src,D,A)
				if(!M)return
				if(!C.battle.accuracy_check(src,A,D))return
				//dmg mod checks for STAB and crit
				var/list/mods = C.battle.dmg_mod(src,A,D)
				if(A.HP >= 0.668*A.MAX_HP)
					power = 150
				else if(A.HP >= 0.354*A.MAX_HP && A.HP < 0.668*A.MAX_HP)
					power = 100
				else if(A.HP >= 0.208*A.MAX_HP && A.HP < 0.354*A.MAX_HP)
					power = 80
				else if(A.HP >= 0.104*A.MAX_HP && A.HP < 0.208*A.MAX_HP)
					power = 40
				else if(A.HP < 0.104*A.MAX_HP)
					power = 20
				else if(A.HP < 0.042*A.MAX_HP)
					power = 10

				var/dmg = C.battle.damage(src,A,D,M,mods[1],mods[2],1)
				C.battle.do_damage(A,D,dmg,SING,SATK,mods[2],M,1)
				//Do damage

				sleep(10)
				C.screen -= C.pack.text_window_text

		dive
			name= "DIVE"
			power = 60
			accuracy = 100
			PP = 10
			max_PP = 10
			_type = WATER
			desc = "1st turn: Dive*2nd turn: Attack"
			tmnumber = 52
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(two_turn_timer == 1)
					if(..())
						if(A == C.battle.P)
							C.screen += C.battle.ppic
							C.battle.PVP_add_enemy_pic()
						else
							C.screen += C.battle.epic
							C.battle.PVP_add_player_pic()
						A.digging = 0
						two_turn_timer = 0
						return
					if(A == C.battle.P)
						C.screen += C.battle.ppic
						C.battle.PVP_add_enemy_pic()
					else
						C.screen += C.battle.epic
						C.battle.PVP_add_player_pic()
					A.digging = 0
					two_turn_timer = 0
					var/M = type_acc(C,A,D)
					if(!M)return
					var/list/dmg = dmg(C,A,D,SATK,M)
					C.battle.do_damage(A,D,dmg[1],SING,SATK,dmg[2],M,1)

					if(touch_effect(C,A,D) && A.HP <= 0)return 2
				else
					PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
					A.digging = 1
					two_turn_timer++
					if(A == C.battle.P)
						C.pack.draw_give_text(C,"[A.name] dove underwater!")
						C.battle.PVP_draw_text("Enemy [A.name] dove underwater!")
						C.screen -= C.battle.ppic
						C.battle.PVP_rem_enemy_pic()
					else
						C.screen -= C.battle.epic
						C.battle.PVP_rem_player_pic()
						C.pack.draw_give_text(C,"Enemy [A.name] dove underwater!")
						C.battle.PVP_draw_text("[A.name] dove underwater!")

				sleep(10)

				C.screen -= C.pack.text_window_text

		hydro_cannon
			name = "HYDRO CANNON"
			power = 150
			accuracy = 90
			PP = 5
			max_PP = 5
			_type = WATER
			desc = "1st turn: Attack*2nd turn: Rest"
			tmnumber = 41
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,SATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,SATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				A.recharge = 1
				sleep(10)
				C.screen -= C.pack.text_window_text

		hydro_pump
			name = "HYDRO PUMP"
			power = 120
			accuracy = 80
			PP = 5
			max_PP = 5
			_type = WATER
			desc = "A powerful water-*type attack."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,SATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,SATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				C.screen -= C.pack.text_window_text

		octazooka
			name = "OCTAZOOKA"
			power = 65
			accuracy = 85
			PP = 10
			max_PP = 10
			_type = WATER
			desc = "An attack that may*reduce accuracy."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,SATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,SATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				//If target is alive and can lower, do it
				if(D.HP > 0 && D.amod > -6 && !D.mist && !(D.sub || D.subbroken) && !D.sleuth && !D.ability != "Keen Eye")
					if(prob(grace(A,49.6)))
						D.sdefmod--
						if(D == C.battle.E)
							C.pack.draw_give_text(C,"Enemy [D.name]' ACCURACY fell.")
							C.battle.PVP_draw_text("[D.name]' ACCURACY fell.")
						else
							C.pack.draw_give_text(C,"[D.name]' ACCURACY fell.")
							C.battle.PVP_draw_text("Enemy [D.name]' ACCURACY fell.")
						sleep(10)
		muddy_water
			name = "MUDDY WATER"
			power = 95
			accuracy = 85
			PP = 10
			max_PP = 10
			_type = WATER
			desc = "An attack that may*reduce accuracy."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,SATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,SATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				//If target is alive and can lower, do it
				if(D.HP > 0 && D.amod > -6 && !D.mist && !(D.sub || D.subbroken) && !D.sleuth && !D.ability != "Keen Eye")
					if(prob(grace(A,29.8)))
						D.amod--
						if(D == C.battle.E)
							C.pack.draw_give_text(C,"Enemy [D.name]' ACCURACY fell.")
							C.battle.PVP_draw_text("[D.name]' ACCURACY fell.")
						else
							C.pack.draw_give_text(C,"[D.name]' ACCURACY fell.")
							C.battle.PVP_draw_text("Enemy [D.name]' ACCURACY fell.")
						sleep(10)
		surf
			name = "SURF"
			power = 95
			accuracy = 100
			PP = 15
			max_PP = 15
			_type = WATER
			desc = "A strong water-*type attack."
			hmnumber = 3
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,SATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,SATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				C.screen -= C.pack.text_window_text





		waterfall
			name = "WATERFALL"
			power = 80
			accuracy = 100
			PP = 15
			max_PP = 15
			_type = WATER
			desc = "An aquatic charge*attack."
			hmnumber = 7
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,SATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,SATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text
			field_effect(client/C)
				if(..())return
				C.pkmn.close_submenu()
				var/mob/player/P = C.mob
				if(!P.badges[1])
					C.noscroll = 1
					C.noinput = 1
					var/list/states = icon_states('biggertext.dmi')
					for(var/state in states)
						var/pos = findtext(state,",")
						var/_x = text2num(copytext(state,1,pos))
						var/_y = text2num(copytext(state,pos+1))

						C.pack.text_window += new/obj/menupieces(null,_x,_y,'biggertext.dmi',MOB_LAYER+6)
					C.pack.draw_give_text(C,"Sorry! A new BADGE*is required.")
					C.screen.Add(C.pack.text_window)
					sleep(20)
					C.screen.Remove(C.pack.text_window,C.pack.text_window_text)
					C.pack.text_window.Cut()
					C.pack.text_window_text.Cut()
					C.noscroll = 0
					C.noinput = 0
				else
					if(!(locate(/turf/waterfall) in get_step(C.mob,C.mob.dir)))
						C.noscroll = 1
						C.noinput = 1
						var/list/states = icon_states('biggertext.dmi')
						for(var/state in states)
							var/pos = findtext(state,",")
							var/_x = text2num(copytext(state,1,pos))
							var/_y = text2num(copytext(state,pos+1))

							C.pack.text_window += new/obj/menupieces(null,_x,_y,'biggertext.dmi',MOB_LAYER+6)
						C.pack.draw_give_text(C,"Can# use that*here.")
						C.screen.Add(C.pack.text_window)
						sleep(20)
						C.screen.Remove(C.pack.text_window,C.pack.text_window_text)
						C.pack.text_window.Cut()
						C.pack.text_window_text.Cut()
						C.noscroll = 0
						C.noinput = 0

		water_gun
			name = "WATER GUN"
			power = 40
			accuracy = 100
			PP = 25
			max_PP = 25
			_type = WATER
			desc = "Squirts water to*attack."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,SATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,SATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				C.screen -= C.pack.text_window_text

		whirlpool
			name = "WHIRLPOOL"
			power = 15
			accuracy = 70
			PP = 15
			max_PP = 15
			_type = WATER
			desc = "Traps the foe for*2-5 turns."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,SATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,SATK,dmg[2],M,1)
				sleep(10)
				if(D == C.battle.E)
					C.pack.draw_give_text(C,"Enemy [D.name] was trapped.")
					C.battle.PVP_draw_text("[D.name] was trapped.")
				else
					C.pack.draw_give_text(C,"[D.name] was trapped.")
					C.battle.PVP_draw_text("Enemy [D.name] was trapped.")
				D.wrapped = rand(2,5)
				sleep(10)

			field_effect(client/C)
				if(..())return
				C.pkmn.close_submenu()
				var/mob/player/P = C.mob
				if(!P.badges[1])
					C.noscroll = 1
					C.noinput = 1
					var/list/states = icon_states('biggertext.dmi')
					for(var/state in states)
						var/pos = findtext(state,",")
						var/_x = text2num(copytext(state,1,pos))
						var/_y = text2num(copytext(state,pos+1))

						C.pack.text_window += new/obj/menupieces(null,_x,_y,'biggertext.dmi',MOB_LAYER+6)
					C.pack.draw_give_text(C,"Sorry! A new BADGE*is required.")
					C.screen.Add(C.pack.text_window)
					sleep(20)
					C.screen.Remove(C.pack.text_window,C.pack.text_window_text)
					C.pack.text_window.Cut()
					C.pack.text_window_text.Cut()
					C.noscroll = 0
					C.noinput = 0
				else
					if(!(locate(/turf/whirlpool) in get_step(C.mob,C.mob.dir)))
						C.noscroll = 1
						C.noinput = 1
						var/list/states = icon_states('biggertext.dmi')
						for(var/state in states)
							var/pos = findtext(state,",")
							var/_x = text2num(copytext(state,1,pos))
							var/_y = text2num(copytext(state,pos+1))

							C.pack.text_window += new/obj/menupieces(null,_x,_y,'biggertext.dmi',MOB_LAYER+6)
						C.pack.draw_give_text(C,"Can# use that*here.")
						C.screen.Add(C.pack.text_window)
						sleep(20)
						C.screen.Remove(C.pack.text_window,C.pack.text_window_text)
						C.pack.text_window.Cut()
						C.pack.text_window_text.Cut()
						C.noscroll = 0
						C.noinput = 0

/********************************END WATER****************************************/

/**************************START NON ATTACKS**************************************/

		amnesia
			name = "AMNESIA"
			power = 0
			accuracy = 100
			PP = 20
			max_PP = 20
			_type = PSYCHIC
			snatchable = 1
			desc = "Sharply raises the*user' SPCL.DEF."
			effect(client/C,mob/pokemon/A,mob/pokemon/D,snatch)
				if(!snatch)
					if(..())return
				if(!snatch)PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting && !snatch)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(!snatch)
					if(A == C.battle.E )
						if(C.battle.first == A && C.battle.pmove.name == "SNATCH")
							return
					else
						if(C.battle.first == A && C.battle.emove.name == "SNATCH")
							return
				if(A.sdefmod == 6 || (A.sdef*stat_mod["[A.sdefmod]"] >= 999))
					C.pack.draw_give_text(C,"It won# have any*effect.")
					C.battle.PVP_draw_text("It won# have any*effect.")
				else
					A.sdefmod = min(A.sdefmod+2,6)
					if(A == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [A.name]' SPECIAL DEFENSE*sharply rose!")
						C.battle.PVP_draw_text("[A.name]' SPECIAL DEFENSE*sharply rose!")
					else
						C.pack.draw_give_text(C,"[A.name]' SPECIAL DEFENSE*sharply rose!")
						C.battle.PVP_draw_text("Enemy [A.name]' SPECIAL DEFENSE*sharply rose!")
				sleep(10)
				C.screen -= C.pack.text_window_text

		aromatherapy
			name = "AROMATHERAPY"
			power = 0
			accuracy = 100
			PP = 5
			max_PP = 5
			_type = GRASS

			desc = "Eliminates all*status problems."
			//All status but sleep and confusion
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(A == C.battle.E)
					if(!A.id)
						A.status = 0
						A.dmult = 1
					else
						for(var/mob/pokemon/P in C.battle.tpokemon)
							if((P.status&SLEEP) && P.HP > 0)continue
							P.status = 0
							P.dmult = 1

						C.battle.draw_enemy_level()
				else
					for(var/mob/pokemon/P in C.battle.owner.pokemon)
						if((P.status&SLEEP) && P.HP > 0)continue
						P.status = 0
						P.dmult = 1
						C.battle.draw_player_level()

				sleep(10)

		assist
			name = "ASSIST"
			power = 0
			accuracy = 100
			PP = 20
			max_PP = 20
			_type = NORMAL

			desc = "Use an ally'*move."

			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				C.pack.draw_give_text(C,"But it failed!")
				C.battle.PVP_draw_text("But it failed!")
				sleep(10)
				C.screen -= C.pack.text_window_text

		attract
			name = "ATTRACT"
			power = 0
			accuracy = 100
			PP = 15
			max_PP = 15
			_type = NORMAL
			desc = "Makes the opposite*gender infatuated."
			tmnumber = 45
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(!C.battle.accuracy_check(src,A,D))return

				if(A.gender == D.gender || D.gender == NEUTER || (D.sstatus&CHARM) || (D.sub || D.subbroken))
					C.pack.draw_give_text(C,"It won# have any effect.")
					C.battle.PVP_draw_text("It won# have any effect.")
				else
					if(D.ability == "Oblivious")
						C.pack.draw_give_text(C,"Oblivious prevents attraction!")
						C.battle.PVP_draw_text("Oblivious prevents attraction!")
					else
						D.sstatus|=CHARM
						if(D == C.battle.E)
							C.pack.draw_give_text(C,"Enemy [D.name] is attracted to*[A.name]!")
							C.battle.PVP_draw_text("[D.name] is attracted to*Enemy [A.name]!")

						else
							C.pack.draw_give_text(C,"[D.name] is attracted to*Enemy [A.name]!")
							C.battle.PVP_draw_text("Enemy [D.name] is attracted to*[A.name]!")


				sleep(10)
				C.screen -= C.pack.text_window_text

		barrier
			name = "BARRIER"
			power = 15
			accuracy = 70
			PP = 15
			max_PP = 15
			_type = PSYCHIC
			snatchable = 1
			desc = "Sharply increases*user' DEFENSE."
			effect(client/C,mob/pokemon/A,mob/pokemon/D,snatch)
				if(!snatch)
					if(..())return
				if(!snatch)PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting && !snatch)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(!snatch)
					if(A == C.battle.E )
						if(C.battle.first == A && C.battle.pmove.name == "SNATCH")
							return
					else
						if(C.battle.first == A && C.battle.emove.name == "SNATCH")
							return
				if(A.defmod == 6 || (A.def*stat_mod["[A.defmod]"] >= 999))
					C.pack.draw_give_text(C,"It won# have any effect.")
					C.battle.PVP_draw_text("It won# have any effect.")
				else
					A.defmod = min(A.defmod+2,6)
					if(A == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [A.name]' DEFENSE sharply*rose!")
						C.battle.PVP_draw_text("[A.name]' DEFENSE sharply*rose!")
					else
						C.pack.draw_give_text(C,"[A.name]' DEFENSE sharply*rose!")
						C.battle.PVP_draw_text("Enemy [A.name]' DEFENSE sharply*rose!")
				sleep(10)
				C.screen -= C.pack.text_window_text

		/**********Not finished************/
		baton_pass
			name = "BATON PASS"
			power = 0
			accuracy = 100
			PP = 40
			max_PP = 40
			_type = NORMAL
			desc = "Switches while*keeping effects."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..(C,A,D,0,MOB_LAYER+3))return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(A == C.battle.E)
					if(!A.id)
						C.pack.draw_give_text(C,"But it failed!")
						C.battle.PVP_draw_text("But it failed!")
					else
						//Going to have to pick on that isn't
						//Already out, if any available
						if(C.battle.pvp)
							var/dcnt = 0
							for(var/mob/pokemon/P in C.battle.pvp.mob:pokemon)
								if(!P.HP)dcnt++

							if(dcnt == C.battle.pvp.mob:pokemon.len-1)
								C.pack.draw_give_text(C,"But it failed!")
								C.battle.PVP_draw_text("But it failed!")
							else
								C.battle.pvp.battle.baton_switch()
								while(C.battle.pvp.battle.forced)
									sleep(2)

								C.battle.E.strmod = A.strmod
								C.battle.E.defmod = A.defmod
								C.battle.E.aglmod = A.aglmod
								C.battle.E.satkmod = A.satkmod
								C.battle.E.sdefmod = A.sdefmod
								C.battle.E.emod = A.emod
								C.battle.E.amod = A.amod
								C.battle.E.meanlook = A.meanlook
								C.battle.reset_stats(A)
						else
							if(!C.battle.get_next_trainer_pokemon(1))
								C.pack.draw_give_text(C,"But it failed!")
								C.battle.PVP_draw_text("But it failed!")
							else
								C.battle.E.strmod = A.strmod
								C.battle.E.defmod = A.defmod
								C.battle.E.aglmod = A.aglmod
								C.battle.E.satkmod = A.satkmod
								C.battle.E.sdefmod = A.sdefmod
								C.battle.E.emod = A.emod
								C.battle.E.amod = A.amod
								C.battle.E.meanlook = A.meanlook
								C.battle.reset_stats(A)
								C.battle.E.turn_in = C.battle.turn+1
								C.battle.draw_enemy_hp()
								C.battle.draw_enemy_level()
								C.battle.draw_enemy_name()
								C.battle.draw_enemy_pic()
								//world << "trainer switch"
					sleep(10)

				else
					var/dcnt = 0
					for(var/mob/pokemon/P in C.battle.owner.pokemon)
						if(!P.HP)dcnt++

					if(dcnt == C.battle.owner.pokemon.len-1)
						C.pack.draw_give_text(C,"But it failed!")
						C.battle.PVP_draw_text("But it failed!")
					else
						C.battle.baton_switch()
						while(C.battle.forced)
							sleep(2)

						C.battle.P.strmod = A.strmod
						C.battle.P.defmod = A.defmod
						C.battle.P.aglmod = A.aglmod
						C.battle.P.satkmod = A.satkmod
						C.battle.P.sdefmod = A.sdefmod
						C.battle.P.emod = A.emod
						C.battle.P.amod = A.amod
						C.battle.P.meanlook = A.meanlook
						C.battle.reset_stats(A)

				sleep(10)
		/**********************************/

		beat_up
			name = "BEAT UP"
			an_attack = 1
			power = 0
			accuracy = 100
			PP = 10
			max_PP = 10
			_type = DARK
			desc = "Party POK@MON join*in the attack."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(!C.battle.accuracy_check(src,A,D))return
				if(A == C.battle.E)
					if(!A.id)
						if(A.status&31)
							C.pack.draw_give_text(C,"The attack failed.")
						else
							C.pack.draw_give_text(C,"Enemy [A.name]' attack.")
							sleep(5)
							var/list/mods = C.battle.dmg_mod(src,A,D)
							var/dmg = (((((A.level*2/5+2)*A.get_info(A.level,"baseatt")*30)/D.get_info(D.level,"basedef"))/50)+2)*(rand(85,100)/100)
							if(mods[2])
								dmg *= 2
								C.pack.draw_give_text(C,"A critical hit!")
								sleep(5)
							D.HP = max(D.HP-dmg,0)
							C.battle.draw_player_hp()
					else
						//Player's or NPC trainer pokemon
						var/count = 0
						var/mob/pokemon/list/L = (C.battle.pvp)?(C.battle.pvp.mob:pokemon):(A.trainer.pokemon)
						for(var/mob/pokemon/At in L)
							if(At.status&31)
								continue
							else
								sleep(10)
								count++
								C.pack.draw_give_text(C,"Enemy [At.name]' attack.")
								C.battle.PVP_draw_text("[At.name]' attack.")
								sleep(5)
								var/list/mods = C.battle.dmg_mod(src,At)
								var/dmg = (((((At.level*2/5+2)*At.get_info(At.level,"baseatt")*30)/D.get_info(D.level,"basedef"))/50)+2)*(rand(85,100)/100)
								if(mods[2])
									dmg *= 2
									C.pack.draw_give_text(C,"A critical hit!")
									C.battle.PVP_draw_text("A critical hit!")
									sleep(5)
								D.HP = max(D.HP-dmg,0)
								C.battle.draw_enemy_hp()
								if(D.HP <= 0)
									break
						if(!count)
							C.pack.draw_give_text(C,"The attack failed.")
							C.battle.PVP_draw_text("The attack failed.")
				else
					var/count = 0
					for(var/mob/pokemon/At in C.battle.owner.pokemon)
						sleep(10)
						if(At.status&31)
							continue
						else
							count++
							C.pack.draw_give_text(C,"[At.name]' attack.")
							C.battle.PVP_draw_text("Enemy [At.name]' attack.")
							sleep(5)
							var/list/mods = C.battle.dmg_mod(src,At)
							var/dmg = (((((At.level*2/5+2)*At.get_info(At.level,"baseatt")*30)/D.get_info(D.level,"basedef"))/50)+2)*(rand(85,100)/100)
							if(mods[2])
								dmg *= 2
								C.pack.draw_give_text(C,"A critical hit!")
								C.battle.PVP_draw_text("A critical hit!")
								sleep(5)
							D.HP = max(D.HP-dmg,0)
							C.battle.draw_enemy_hp()
							if(D.HP <= 0)
								break
					if(!count)
						C.pack.draw_give_text(C,"The attack failed.")
						C.battle.PVP_draw_text("The attack failed.")

				sleep(10)





		belly_drum
			name = "BELLY DRUM"
			power = 0
			accuracy = 100
			PP = 10
			max_PP = 10
			_type = NORMAL
			snatchable = 1
			desc = "Reduces own HP to*maximize ATTACK."
			effect(client/C,mob/pokemon/A,mob/pokemon/D,snatch)
				if(!snatch)
					if(..())return
				if(!snatch)PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting && !snatch)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return

				if(!snatch)
					if(A == C.battle.E )
						if(C.battle.first == A && C.battle.pmove.name == "SNATCH")
							return
					else
						if(C.battle.first == A && C.battle.emove.name == "SNATCH")
							return
				if(A.HP <= 0.5*A.MAX_HP)
					C.pack.draw_give_text(C,"But it failed.")
					C.battle.PVP_draw_text("But it failed!")
				else
					if(A.strmod == 6 || (A.atk*stat_mod["[A.strmod]"] >= 999))
						C.pack.draw_give_text(C,"It won# have any effect.")
						C.battle.PVP_draw_text("It won# have any effect.")
					else
						A.strmod = min(A.strmod+10,6)
						if(A == C.battle.E)
							C.pack.draw_give_text(C,"Enemy [A.name]' ATTACK rose!")
							C.battle.PVP_draw_text("[A.name]' ATTACK rose!")
						else
							C.pack.draw_give_text(C,"[A.name]' ATTACK rose!")
							C.battle.PVP_draw_text("Enemy [A.name]' ATTACK rose!")
					A.HP = max(A.HP-round(A.MAX_HP*0.5),1)
					C.battle.draw_hp(A)
					C.battle.PVP_draw_hp(A)
				sleep(10)
				C.screen -= C.pack.text_window_text

		bide
			name = "BIDE"
			power = 0
			accuracy = 100
			PP = 10
			max_PP = 10
			_type = NORMAL
			desc = "Waits 2-3 turns +*hits back double."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				//First, not even biding
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(!unbide && !A.biding)
					if(..())return
					PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
					damage_taken = 0
					A.biding = rand(2,3)
					if(A == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [A.name] braced itself.")
						C.battle.PVP_draw_text("[A.name] braced itself.")
					else
						C.pack.draw_give_text(C,"[A.name] braced itself.")
						C.battle.PVP_draw_text("Enemy [A.name] braced itself.")
				else if(A.biding && !unbide)
					if(A == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [A.name] is biding.")
						C.battle.PVP_draw_text("[A.name] is biding.")
					else
						C.pack.draw_give_text(C,"[A.name] is biding.")
						C.battle.PVP_draw_text("Enemy [A.name] is biding.")

				else if(unbide)
					if(!damage_taken)
						C.pack.draw_give_text(C,"The bide failed!")
						C.battle.PVP_draw_text("The bide failed!")
						unbide = 0
						damage_taken = 0
					else
						damage_taken *= 2
						if(A == C.battle.E)
							C.pack.draw_give_text(C,"Enemy [A.name] unleashed!")
							C.battle.PVP_draw_text("[A.name] unleashed!")
						else
							C.pack.draw_give_text(C,"[A.name] unleashed!")
							C.battle.PVP_draw_text("Enemy [A.name] unleashed!")

						C.battle.do_damage(A,D,damage_taken,SING,0,0,1,0)
						unbide = 0
						damage_taken = 0
						sleep(10)
						if(touch_effect(C,A,D) && A.HP <= 0)return 2


				sleep(10)
		charm
			name = "CHARM"
			power = 0
			accuracy = 100
			PP = 20
			max_PP = 20
			_type = NORMAL
			desc = "Sharply lowers the*foe' ATTACK."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(D.ability == "Clear Body" || D.ability == "White Smoke")
					C.pack.draw_give_text(C,"[D.ability] prevents stat loss!")
					C.battle.PVP_draw_text("[D.ability] prevents stat loss!")
					sleep(10)
					return
				if(D.ability == "Hyper Cutter")
					C.pack.draw_give_text(C,"[D.ability] prevents attack loss!")
					C.battle.PVP_draw_text("[D.ability] prevents attack loss!")
					sleep(10)
					return
				if(!C.battle.accuracy_check(src,A,D))return
				if(D.mist)
					if(D == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [D.name]' protected by MIST.")
						C.battle.PVP_draw_text("[D.name]' protected by MIST.")
					else
						C.pack.draw_give_text(C,"[D.name]' protected by MIST.")
						C.battle.PVP_draw_text("Enemy [D.name]' protected by MIST.")
				else if((D.sub || D.subbroken))
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
				else
					if(D.strmod == -6)
						C.pack.draw_give_text(C,"It won# have any effect.")
						C.battle.PVP_draw_text("It won# have any effect.")
					else
						D.defmod = max(D.strmod-2,-6)
						if(D == C.battle.E)
							C.pack.draw_give_text(C,"Enemy [D.name]' ATTACK fell*sharply!")
							C.battle.PVP_draw_text("[D.name]' ATTACK fell*sharply!")
						else
							C.pack.draw_give_text(C,"[D.name]' ATTACK fell*sharply!")
							C.battle.PVP_draw_text("Enemy [D.name]' ATTACK fell*sharply!")
				sleep(10)
				C.screen -= C.pack.text_window_text

		confuse_ray
			name = "CONFUSE RAY"
			power = 0
			accuracy = 100
			PP = 10
			max_PP = 10
			_type = GHOST
			desc = "A move that causes*confusion."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(!C.battle.accuracy_check(src,A,D))return
				//dmg mod checks for STAB and crit
				var/obj/attack/last = (D == C.battle.E)?(C.battle.lastemove):(C.battle.lastpmove)
				if(D == C.battle.first && istype(last,/obj/attack/magic_coat))
					C.pack.draw_give_text(C,"MAGIC COAT reflects the attack!")
					C.battle.PVP_draw_text("MAGIC COAT reflects the attack!")
					sleep(5)
					confuse(C,A)
				else
					confuse(C,D)

				sleep(10)
				C.screen -= C.pack.text_window_text

		teeter_dance
			name = "TEETER DANCE"
			power = 0
			accuracy = 100
			PP = 20
			max_PP = 20
			_type = NORMAL
			desc = "A move that causes*confusion."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(!C.battle.accuracy_check(src,A,D))return
				//dmg mod checks for STAB and crit
				var/obj/attack/last = (D == C.battle.E)?(C.battle.lastemove):(C.battle.lastpmove)
				if(D == C.battle.first && istype(last,/obj/attack/magic_coat))
					C.pack.draw_give_text(C,"MAGIC COAT reflects the attack!")
					C.battle.PVP_draw_text("MAGIC COAT reflects the attack!")
					sleep(5)
					confuse(C,A)
				else
					confuse(C,D)

				sleep(10)
				C.screen -= C.pack.text_window_text

		charge
			name = "CHARGE"
			power = 0
			accuracy = 100
			PP = 20
			max_PP = 20
			_type = ELECTRIC
			desc = "Boosts the next*electric attack."

			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				A.charged = 2
				if(A == C.battle.E)
					C.pack.draw_give_text(C,"Enemy [A.name] charged up!")
					C.battle.PVP_draw_text("[A.name] charged up!")
				else
					C.pack.draw_give_text(C,"[A.name] charged up!")
					C.battle.PVP_draw_text("Enemy [A.name] charged up!")

				sleep(10)
				C.screen -= C.pack.text_window_text

		//Only staryu learns this;meh, kind of useless if you ask me
		camouflage
			name = "CAMOUFLAGE"
			power = 0
			accuracy = 100
			PP = 20
			max_PP = 20
			_type = NORMAL
			desc = "User' type*matches terrain."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				var/new_type = NORMAL
				switch(C.mob.loc.type)
					if(/turf/water)
						new_type = WATER
					if(/turf/cave)
						new_type = ROCK

				A.type1 = new_type
				A.type2 = null
				if(A == C.battle.E)
					C.pack.draw_give_text(C,"Enemy [A.name]'*type is [get_type_text(A.type1)]!")
					C.battle.PVP_draw_text("[A.name]'*type is [get_type_text(A.type1)]!")
				else
					C.pack.draw_give_text(C,"[A.name]'*type is [get_type_text(A.type1)]!")
					C.battle.PVP_draw_text("Enemy [A.name]'*type is [get_type_text(A.type1)]!")

		nature_power
			name = "NATURE POWER"
			an_attack = 1
			power = 0
			accuracy = 95
			PP = 20
			max_PP = 20
			_type = NORMAL
			desc = "Effect depends*on terrain."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/obj/attack/M
				switch(C.mob.loc.type)
					if(/turf/water)
						M = new/obj/attack/surf
					if(/turf/grass)
						M = new/obj/attack/stun_spore
					if(/turf/cave)
						M = new/obj/attack/shadow_ball
					if(/turf/longgrass)
						M = new/obj/attack/razor_leaf
					if(/turf/mountain)
						M = new/obj/attack/rock_slide
					if(/turf/sand)
						M = new/obj/attack/earthquake
					else
						M = new/obj/attack/swift
				var/flinch = M.effect(C,A,D)
				del M
				sleep(10)
				return flinch
				//(Grass=Stun Spore, Long Grass=Razor Leaf, Sand=Earthquake,
         //Underwater=Hydro Pump, Sea=Surf, Pond=Bubblebeam, Mountain=Rock Slide,
         //Cave=Shadow Ball, Any other location=Swift)

		conversion
			name = "CONVERSION"
			power = 0
			accuracy = 100
			PP = 30
			max_PP = 30
			_type = NORMAL
			desc = "Change user' type*to a move' type."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				var/obj/attack/Curse = locate() in A.moves
				var/obj/attack/At = pick(A.moves-Curse)
				A.type1 = At._type
				if(A == C.battle.E)
					C.pack.draw_give_text(C,"Enemy [A.name]'*type is [get_type_text(A.type1)]!")
					C.battle.PVP_draw_text("[A.name]'*type is [get_type_text(A.type1)]!")
				else
					C.pack.draw_give_text(C,"[A.name]'*type is [get_type_text(A.type1)]!")
					C.battle.PVP_draw_text("Enemy [A.name]'*type is [get_type_text(A.type1)]!")
				sleep(10)

		conversion2
			name = "CONVERSION2"
			power = 0
			accuracy = 100
			PP = 30
			max_PP = 30
			_type = NORMAL
			desc = "The user' type is*made resistant."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(A == C.battle.E)
					if(!C.battle.lastpmove)
						C.pack.draw_give_text(C,"But it failed.")
						C.battle.PVP_draw_text("But it failed!")
					else
						A.type1 = get_resist_type(C.battle.lastpmove._type)
						C.pack.draw_give_text(C,"Enemy [A.name]'*type is [get_type_text(A.type1)].")
						C.battle.PVP_draw_text("[A.name]'*type is [get_type_text(A.type1)].")
				else
					if(!C.battle.lastemove)
						C.pack.draw_give_text(C,"But it failed.")
						C.battle.PVP_draw_text("But it failed!")
					else
						A.type1 = get_resist_type(C.battle.lastemove._type)
						C.pack.draw_give_text(C,"[A.name]'*type is [get_type_text(A.type1)].")
						C.battle.PVP_draw_text("Enemy [A.name]'*type is [get_type_text(A.type1)].")
				sleep(10)

		cotton_spore
			name = "COTTON SPORE"
			power = 0
			accuracy = 85
			PP = 40
			max_PP = 40
			_type = GRASS
			desc = "Sharply reduces*the foe' SPEED."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(D.ability == "Clear Body" || D.ability == "White Smoke")
					C.pack.draw_give_text(C,"[D.ability] prevents stat loss!")
					C.battle.PVP_draw_text("[D.ability] prevents stat loss!")
					sleep(10)
					return
				if(!C.battle.accuracy_check(src,A,D))return
				if(D.mist)
					if(D == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [D.name]' protected by MIST.")
						C.battle.PVP_draw_text("[D.name]' protected by MIST.")
					else
						C.pack.draw_give_text(C,"[D.name]' protected by MIST.")
						C.battle.PVP_draw_text("Enemy [D.name]' protected by MIST.")
				else if((D.sub || D.subbroken))
					C.pack.draw_give_text(C,"But it failed.")
					C.battle.PVP_draw_text("But it failed!")
				else
					if(A.aglmod == -6)
						C.pack.draw_give_text(C,"It won# have any effect.")
						C.battle.PVP_draw_text("It won# have any effect.")
					else
						A.aglmod = max(A.aglmod-2,-6)
						if(A == C.battle.E)
							C.pack.draw_give_text(C,"Enemy [A.name]' SPEED fell*sharply!")
							C.battle.PVP_draw_text("[A.name]' SPEED fell*sharply!")
						else
							C.pack.draw_give_text(C,"[A.name]' SPEED fell*sharply!")
							C.battle.PVP_draw_text("Enemy [A.name]' SPEED fell*sharply!")
				sleep(10)
				C.screen -= C.pack.text_window_text


		counter
			name = "COUNTER"
			an_attack = 1
			power = 0
			accuracy = 100
			PP = 20
			max_PP = 20
			_type = FIGHTING
			desc = "Returns a physical*blow double."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())
					damage_taken = 0
					return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(!damage_taken)
					accuracy = 0
					C.battle.accuracy_check(src,A,D)
					accuracy = 100
					return
				var/M = C.battle.type_matchup(src,D,A)
				if(!M)
					damage_taken = 0
					return
				//var/acc = C.battle.accuracy_check(src,A,D)
				//if(acc)
				var/dmg = damage_taken * 2
				C.battle.do_damage(A,D,dmg,SING,0,0,1,0)

				damage_taken = 0

				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text

		follow_me
			name = "FOLLOW ME"
			power = 0
			accuracy = 100
			PP = 20
			max_PP = 20
			_type = NORMAL
			desc = "Attacks always*hit user."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				C.pack.draw_give_text(C,"But it failed.")
				C.battle.PVP_draw_text("But it failed!")
				sleep(10)
				C.screen -= C.pack.text_window_text

		helping_hand
			name = "HELPING HAND"
			power = 0
			accuracy = 100
			PP = 20
			max_PP = 20
			_type = NORMAL
			desc = "Boosts ally'*attacks."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				C.pack.draw_give_text(C,"But it failed.")
				C.battle.PVP_draw_text("But it failed!")
				sleep(10)
				C.screen -= C.pack.text_window_text

		dragon_dance
			name = "DRAGON DANCE"
			power = 0
			accuracy = 100
			PP = 20
			max_PP = 20
			_type = DRAGON
			snatchable = 1
			desc = "Raises ATTACK*and SPEED."
			effect(client/C,mob/pokemon/A,mob/pokemon/D,snatch)
				if(!snatch)
					if(..())return
				if(!snatch)PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting && !snatch)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(!snatch)
					if(A == C.battle.E )
						if(C.battle.first == A && C.battle.pmove.name == "SNATCH")
							return
					else
						if(C.battle.first == A && C.battle.emove.name == "SNATCH")
							return
				if(A.strmod == 6 && A.aglmod == 6)
					C.pack.draw_give_text(C,"It won# have any effect.")
					C.battle.PVP_draw_text("It won# have any effect.")
				else
					A.strmod = min(A.strmod+1,6)
					A.aglmod = min(A.aglmod+1,6)

					if(A == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [A.name]' ATTACK and SPEED*rose!")
						C.battle.PVP_draw_text("[A.name]' ATTACK and SPEED*rose!")
					else
						C.pack.draw_give_text(C,"[A.name]' ATTACK and SPEED*rose!")
						C.battle.PVP_draw_text("Enemy [A.name]' ATTACK and SPEED*rose!")
				sleep(10)
				C.screen -= C.pack.text_window_text

		cosmic_power
			name = "COSMIC POWER"
			power = 0
			accuracy = 100
			PP = 20
			max_PP = 20
			_type = PSYCHIC
			desc = "Raises DEFENSE*and SPCL.DEF."
			snatchable = 1
			effect(client/C,mob/pokemon/A,mob/pokemon/D,snatch)
				if(!snatch)
					if(..())return
				if(!snatch)PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting && !snatch)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(!snatch)
					if(A == C.battle.E )
						if(C.battle.first == A && C.battle.pmove.name == "SNATCH")
							return
					else
						if(C.battle.first == A && C.battle.emove.name == "SNATCH")
							return
				if(A.defmod == 6 && A.sdefmod == 6)
					C.pack.draw_give_text(C,"It won# have any effect.")
					C.battle.PVP_draw_text("It won# have any effect.")
				else
					A.defmod = min(A.defmod+1,6)
					A.sdefmod = min(A.sdefmod+1,6)

					if(A == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [A.name]' DEFENSE and*SPECIAL DEFENSE rose!")
						C.battle.PVP_draw_text("[A.name]' DEFENSE and*SPECIAL DEFENSE rose!")
					else
						C.pack.draw_give_text(C,"[A.name]' DEFENSE and*SPECIAL DEFENSE rose!")
						C.battle.PVP_draw_text("Enemy [A.name]' DEFENSE and*SPECIAL DEFENSE rose!")

				sleep(10)
				C.screen -= C.pack.text_window_text

		memento
			name = "MEMENTO"
			power = 0
			accuracy = 100
			PP = 10
			max_PP = 10
			_type = DARK
			desc = "User faints +lower*targ ATK,SPCL.ATK."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(D.ability == "Clear Body" || D.ability == "White Smoke")
					C.pack.draw_give_text(C,"[D.ability] prevents stat loss!")
					C.battle.PVP_draw_text("[D.ability] prevents stat loss!")
					sleep(10)
					return
				if(D.ability != "Hyper Cutter")
					D.strmod = max(D.strmod-2,-6)
				D.satkmod = max(D.satkmod-2,-6)
				A.HP = 0
				C.battle.draw_hp(A)
				C.battle.PVP_draw_hp(A)
				C.pack.draw_give_text(C,"[D.name]' ATTACK and*SPECIAL ATTACK fell sharply!")
				C.battle.PVP_draw_text("[D.name]' ATTACK and*SPECIAL ATTACK fell sharply!")
				return 2

		bulk_up
			name = "BULK UP"
			power = 0
			accuracy = 100
			PP = 20
			max_PP = 20
			_type = FIGHTING
			desc = "Raises ATTACK*and DEFENSE."
			snatchable = 1
			tmnumber = 8
			effect(client/C,mob/pokemon/A,mob/pokemon/D,snatch)
				if(!snatch)
					if(..())return
				if(!snatch)PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting && !snatch)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(!snatch)
					if(A == C.battle.E )
						if(C.battle.first == A && C.battle.pmove.name == "SNATCH")
							return
					else
						if(C.battle.first == A && C.battle.emove.name == "SNATCH")
							return
				if(A.strmod == 6 && A.defmod == 6)
					C.pack.draw_give_text(C,"It won# have any effect.")
					C.battle.PVP_draw_text("It won# have any effect.")
				else
					A.strmod = min(A.strmod+1,6)
					A.defmod = min(A.defmod+1,6)

					if(A == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [A.name]' ATTACK and*DEFENSE rose!")
						C.battle.PVP_draw_text("[A.name]' ATTACK and*DEFENSE rose!")
					else
						C.pack.draw_give_text(C,"[A.name]' ATTACK and*DEFENSE rose!")
						C.battle.PVP_draw_text("Enemy [A.name]' ATTACK and*DEFENSE rose!")


				sleep(10)
				C.screen -= C.pack.text_window_text

		calm_mind
			name = "CALM MIND"
			power = 0
			accuracy = 100
			PP = 20
			max_PP = 20
			_type = PSYCHIC
			desc = "Raises SPCL.ATK.*and SPCL.DEF."
			snatchable = 1
			tmnumber = 4
			effect(client/C,mob/pokemon/A,mob/pokemon/D,snatch)
				if(!snatch)
					if(..())return
				if(!snatch)PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting && !snatch)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(!snatch)
					if(A == C.battle.E )
						if(C.battle.first == A && C.battle.pmove.name == "SNATCH")
							return
					else
						if(C.battle.first == A && C.battle.emove.name == "SNATCH")
							return
				if(A.satkmod == 6 && A.sdefmod == 6)
					C.pack.draw_give_text(C,"It won# have any effect.")
					C.battle.PVP_draw_text("It won# have any effect.")
				else
					A.satkmod = min(A.satkmod+1,6)
					A.sdefmod = min(A.sdefmod+1,6)

					if(A == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [A.name]' SPECIAL ATTACK*and SPECIAL DEFENSE rose!")
						C.battle.PVP_draw_text("[A.name]' SPECIAL ATTACK*and SPECIAL DEFENSE rose!")
					else
						C.pack.draw_give_text(C,"[A.name]' SPECIAL ATTACK*and SPECIAL DEFENSE rose!")
						C.battle.PVP_draw_text("Enemy [A.name]' SPECIAL ATTACK*and SPECIAL DEFENSE rose!")

				sleep(10)
				C.screen -= C.pack.text_window_text

		curse
			name = "CURSE"
			power = 0
			accuracy = 100
			PP = 10
			max_PP = 10
			_type = UNKNOWN
			desc = "Works differently*for ghost-types."
			snatchable = 1
			effect(client/C,mob/pokemon/A,mob/pokemon/D,snatch)
				if(!snatch)
					if(..())return
				if(!snatch)PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting && !snatch)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(A.type1 == GHOST || A.type2 == GHOST)
					if((D.sub || D.subbroken) || D.cursed)
						C.pack.draw_give_text(C,"But it failed!")
						C.battle.PVP_draw_text("But it failed!")
						sleep(10)
						return

					A.HP = max(round(A.HP/2),1)
					C.battle.draw_hp(A)
					C.battle.PVP_draw_hp(A)
					D.cursed = 1
					if(A == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [A.name] put a curse on*[D.name].")
						C.battle.PVP_draw_text("[A.name] put a curse on*Enemy [D.name].")
					else
						C.pack.draw_give_text(C,"[A.name] put a curse on*Enemy [D.name].")
						C.battle.PVP_draw_text("Enemy [A.name] put a curse on*[D.name].")


				else
					if(!snatch)
						if(A == C.battle.E )
							if(C.battle.first == A && C.battle.pmove.name == "SNATCH")
								return
						else
							if(C.battle.first == A && C.battle.emove.name == "SNATCH")
								return

					A.strmod = min(A.strmod+1,6)
					A.defmod = min(A.defmod+1,6)
					A.aglmod = max(A.aglmod-1,-6)
					if(A == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [A.name]' ATTACK and*DEFENSE rose and its SPEED fell!")
						C.battle.PVP_draw_text("[A.name]' ATTACK and*DEFENSE rose and its SPEED fell!")
					else
						C.pack.draw_give_text(C,"[A.name]' ATTACK and*DEFENSE rose and its SPEED fell!")
						C.battle.PVP_draw_text("Enemy [A.name]' ATTACK and*DEFENSE rose and its SPEED fell!")

				sleep(10)


		defense_curl
			name = "DEFENSE CURL"
			power = 0
			accuracy = 100
			PP = 40
			max_PP = 40
			_type = NORMAL
			desc = "Heightens the*user' DEFENSE."
			snatchable = 1
			effect(client/C,mob/pokemon/A,mob/pokemon/D,snatch)
				if(!snatch)
					if(..())return
				if(!snatch)PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting && !snatch)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(!snatch)
					if(A == C.battle.E )
						if(C.battle.first == A && C.battle.pmove.name == "SNATCH")
							return
					else
						if(C.battle.first == A && C.battle.emove.name == "SNATCH")
							return
				if(A.defmod == 6 || (A.def*stat_mod["[A.defmod]"] >= 999))
					C.pack.draw_give_text(C,"It won# have any effect.")
					C.battle.PVP_draw_text("It won# have any effect.")
				else
					A.defmod = min(A.defmod+1,6)
					if(A == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [A.name]' DEFENSE rose.")
						C.battle.PVP_draw_text("[A.name]' DEFENSE rose.")
					else
						C.pack.draw_give_text(C,"[A.name]' DEFENSE rose.")
						C.battle.PVP_draw_text("Enemy [A.name]' DEFENSE rose.")
				sleep(10)
				C.screen -= C.pack.text_window_text

		howl
			name = "HOWL"
			power = 0
			accuracy = 100
			PP = 40
			max_PP = 40
			_type = NORMAL
			desc = "Heightens the*user' ATTACK."
			snatchable = 1
			effect(client/C,mob/pokemon/A,mob/pokemon/D,snatch)
				if(!snatch)
					if(..())return
				if(!snatch)PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting && !snatch)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(!snatch)
					if(A == C.battle.E )
						if(C.battle.first == A && C.battle.pmove.name == "SNATCH")
							return
					else
						if(C.battle.first == A && C.battle.emove.name == "SNATCH")
							return
				if(A.strmod == 6 || (A.atk*stat_mod["[A.strmod]"] >= 999))
					C.pack.draw_give_text(C,"It won# have any effect.")
					C.battle.PVP_draw_text("It won# have any effect.")
				else
					A.strmod = min(A.strmod+1,6)
					if(A == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [A.name]' ATTACK rose.")
						C.battle.PVP_draw_text("[A.name]' ATTACK rose.")
					else
						C.pack.draw_give_text(C,"[A.name]' ATTACK rose.")
						C.battle.PVP_draw_text("Enemy [A.name]' ATTACK rose.")
				sleep(10)
				C.screen -= C.pack.text_window_text


		detect
			name = "DETECT"
			power = 0
			accuracy = 100
			PP = 5
			max_PP = 5
			_type = FIGHTING
			desc = "Evades attack that*turn. It may fail."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(A.detected)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
				else
					A.detected = 0
					var/list/accs = list("0"=100,"1"=49.6,"2"=24.6,"3"=12.1,"4"=5.9,"5"=2.7,"6"=1.2,"7"=0.4,"8"=0)
					var/acc = accs["[uses]"]
					uses++
					if(prob(acc))
						A.detected = 1
						if(A == C.battle.E)
							C.pack.draw_give_text(C,"Enemy [A.name]*PROTECTED itself!")
							C.battle.PVP_draw_text("[A.name]*PROTECTED itself!")
						else
							C.pack.draw_give_text(C,"[A.name]*PROTECTED itself!")
							C.battle.PVP_draw_text("Enemy [A.name]*PROTECTED itself!")

					else
						C.pack.draw_give_text(C,"But it failed.")
						C.battle.PVP_draw_text("But it failed!")
				sleep(10)
				C.screen -= C.pack.text_window_text

		/**********Actually, in Stadium it can be used second***********/
		//Stay bonded until a new move is used?
		destiny_bond
			name = "DESTINY BOND"
			power = 0
			accuracy = 100
			PP = 5
			max_PP = 5
			_type = GHOST
			desc = "The foe faints if*the user does."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if((D.sub || D.subbroken))
					C.pack.draw_give_text(C,"But it failed.")
					C.battle.PVP_draw_text("But it failed!")
				else
					A.bond = D
					if(A == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [A.name] is trying to take*[D.name] with it!")
						C.battle.PVP_draw_text("[A.name] is trying to take*Enemy [D.name] with it!")
					else
						C.pack.draw_give_text(C,"[A.name] is trying to take*Enemy [D.name] with it!")
						C.battle.PVP_draw_text("Enemy [A.name] is trying to take*[D.name] with it!")

				sleep(10)
		/******************************/
		disable
			name = "DISABLE"
			power = 0
			accuracy = 55
			PP = 20
			max_PP = 20
			_type = NORMAL
			desc = "Disables the foe'*most recent move."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(!C.battle.accuracy_check(src,A,D))return
				var/dis
				for(var/obj/attack/At in D.moves)
					if(At.disabled)
						dis = 1
						break
				var/nomove = 0
				if(D == C.battle.E)
					nomove = C.battle.lastemove == null
				else
					nomove = C.battle.lastpmove == null
				if(dis || nomove)
					C.pack.draw_give_text(C,"But it failed.")
					C.battle.PVP_draw_text("But it failed!")
				else
					if(A == C.battle.E)
						C.pack.draw_give_text(C,"[C.battle.lastpmove.name] was disabled.")
						C.battle.PVP_draw_text("[C.battle.lastpmove.name] was disabled.")
						C.battle.lastpmove.disabled = rand(2,5)
					else
						C.pack.draw_give_text(C,"[C.battle.lastemove.name] was disabled.")
						C.battle.PVP_draw_text("[C.battle.lastemove.name] was disabled.")
						C.battle.lastemove.disabled = rand(2,5)
				sleep(10)
				return

		double_team
			name = "DOUBLE TEAM"
			power = 0
			accuracy = 100
			PP = 15
			max_PP = 15
			_type = NORMAL
			desc = "Heightens evasive-*ness."
			snatchable = 1
			tmnumber = 32
			effect(client/C,mob/pokemon/A,mob/pokemon/D,snatch)
				if(!snatch)
					if(..())return
				if(!snatch)PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting && !snatch)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(!snatch)
					if(A == C.battle.E )
						if(C.battle.first == A && C.battle.pmove.name == "SNATCH")
							return
					else
						if(C.battle.first == A && C.battle.emove.name == "SNATCH")
							return
				if(A.emod == 6)
					C.pack.draw_give_text(C,"It won# have any effect.")
					C.battle.PVP_draw_text("It won# have any effect.")
				else
					A.emod = min(A.emod+1,6)
					if(A == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [A.name]' EVASION rose.")
						C.battle.PVP_draw_text("[A.name]' EVASION rose.")
					else
						C.pack.draw_give_text(C,"[A.name]' EVASION rose.")
						C.battle.PVP_draw_text("Enemy [A.name]' EVASION rose.")
				sleep(10)
				C.screen -= C.pack.text_window_text

		dragon_rage
			name = "DRAGON RAGE"
			an_attack = 1
			power = 0
			accuracy = 100
			PP = 10
			max_PP = 10
			_type = DRAGON
			desc = "Always inflicts*40HP damage."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = C.battle.type_matchup(src,D,A)
				if(!M)return
				if(!C.battle.accuracy_check(src,A,D))return
				var/dmg = 40
				//Do damage
				C.battle.do_damage(A,D,dmg,SING,0,0,1,0)


				sleep(10)
				C.screen -= C.pack.text_window_text

		encore
			name = "ENCORE"
			power = 0
			accuracy = 100
			PP = 5
			max_PP = 5
			_type = NORMAL
			desc = "Makes the foe re-*peat 2-6 times."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(D.encore)
					C.pack.draw_give_text(C,"But it failed.")
					C.battle.PVP_draw_text("But it failed!")
				else if(D == C.battle.E && !C.battle.lastemove)
					C.pack.draw_give_text(C,"But it failed.")
					C.battle.PVP_draw_text("But it failed!")
				else if(D == C.battle.P && !C.battle.lastpmove)
					C.pack.draw_give_text(C,"But it failed.")
					C.battle.PVP_draw_text("But it failed!")
				else
					if(D == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [D.name] got an encore.")
						C.battle.PVP_draw_text("[D.name] got an encore.")
					else
						C.pack.draw_give_text(C,"[D.name] got an encore.")
						C.battle.PVP_draw_text("Enemy [D.name] got an encore.")

					D.encore = rand(2,6)
				sleep(10)

		endure
			name = "ENDURE"
			power = 0
			accuracy = 100
			PP = 10
			max_PP = 10
			_type = NORMAL
			desc = "Always leaves at*least 1HP."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(A.endure)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
				else
					A.endure = 0
					var/list/accs = list("0"=100,"1"=49.6,"2"=24.6,"3"=12.1,"4"=5.9,"5"=2.7,"6"=1.2,"7"=0.4,"8"=0)
					var/acc = accs["[uses]"]
					uses++
					if(prob(acc))
						A.endure = 1
						if(A == C.battle.E)
							C.pack.draw_give_text(C,"Enemy [A.name] braced itself!")
							C.battle.PVP_draw_text("[A.name] braced itself!")
						else
							C.pack.draw_give_text(C,"[A.name] braced itself!")
							C.battle.PVP_draw_text("Enemy [A.name] braced itself!")

					else
						C.pack.draw_give_text(C,"But it failed.")
						C.battle.PVP_draw_text("But it failed!")

				sleep(10)
				C.screen -= C.pack.text_window_text

		flash
			name = "FLASH"
			power = 0
			accuracy = 100
			PP = 20
			max_PP = 20
			_type = NORMAL
			desc = "Blinds the foe to*reduce accuracy."
			hmnumber = 5
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(D.ability == "Keen Eye")
					C.pack.draw_give_text(C,"Keen Eye prevents accuracy loss!")
					C.battle.PVP_draw_text("Keen Eye prevents accuracy loss!")
					sleep(10)
					return

				if(!C.battle.accuracy_check(src,A,D))return
				if(D.mist)
					if(D == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [D.name]' protected by MIST.")
						C.battle.PVP_draw_text("[D.name]' protected by MIST.")
					else
						C.pack.draw_give_text(C,"[D.name]' protected by MIST.")
						C.battle.PVP_draw_text("Enemy [D.name]' protected by MIST.")
				else if(D.sub || D.subbroken || D.sleuth)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
				else
					if(D.amod == -6)
						C.pack.draw_give_text(C,"It won# have any*effect.")
						C.battle.PVP_draw_text("It won# have any*effect.")
					else
						D.amod = max(D.amod-1,-6)
						if(D == C.battle.E)
							C.pack.draw_give_text(C,"Enemy [D.name]' ACCURACY fell.")
							C.battle.PVP_draw_text("[D.name]' ACCURACY fell.")
						else
							C.pack.draw_give_text(C,"[D.name]' ACCURACY fell.")
							C.battle.PVP_draw_text("Enemy [D.name]' ACCURACY fell.")
				sleep(10)
				C.screen -= C.pack.text_window_text

			field_effect(client/C)
				if(..())return
				C.pkmn.close_submenu()
				var/mob/player/P = C.mob
				if(!P.badges[1])
					C.noscroll = 1
					C.noinput = 1
					var/list/states = icon_states('biggertext.dmi')
					for(var/state in states)
						var/pos = findtext(state,",")
						var/_x = text2num(copytext(state,1,pos))
						var/_y = text2num(copytext(state,pos+1))

						C.pack.text_window += new/obj/menupieces(null,_x,_y,'biggertext.dmi',MOB_LAYER+6)
					C.pack.draw_give_text(C,"Sorry! A new BADGE*is required.")
					C.screen.Add(C.pack.text_window)
					sleep(20)
					C.screen.Remove(C.pack.text_window,C.pack.text_window_text)
					C.pack.text_window.Cut()
					C.pack.text_window_text.Cut()
					C.noscroll = 0
					C.noinput = 0
				else
					//If not in a flashable cave...
					if(!(locate(/turf/whirlpool) in get_step(C.mob,C.mob.dir)))
						C.noscroll = 1
						C.noinput = 1
						var/list/states = icon_states('biggertext.dmi')
						for(var/state in states)
							var/pos = findtext(state,",")
							var/_x = text2num(copytext(state,1,pos))
							var/_y = text2num(copytext(state,pos+1))

							C.pack.text_window += new/obj/menupieces(null,_x,_y,'biggertext.dmi',MOB_LAYER+6)
						C.pack.draw_give_text(C,"Can# use that*here.")
						C.screen.Add(C.pack.text_window)
						sleep(20)
						C.screen.Remove(C.pack.text_window,C.pack.text_window_text)
						C.pack.text_window.Cut()
						C.pack.text_window_text.Cut()
						C.noscroll = 0
						C.noinput = 0
					else
						world << "flash"

		focus_energy
			name = "FOCUS ENERGY"
			power = 0
			accuracy = 100
			PP = 30
			max_PP = 30
			_type = NORMAL
			desc = "Raises the criti-*cal hit ratio."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				A.focus = 1
				if(A == C.battle.E)
					C.pack.draw_give_text(C,"Enemy [A.name] is getting*pumped.")
					C.battle.PVP_draw_text("[A.name] is getting*pumped.")
				else
					C.pack.draw_give_text(C,"[A.name] is getting*pumped.")
					C.battle.PVP_draw_text("Enemy [A.name] is getting*pumped.")

				sleep(10)

		foresight
			name = "FORESIGHT"
			power = 0
			accuracy = 100
			PP = 40
			max_PP = 40
			_type = NORMAL
			desc = "Negates accuracy*reduction moves."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				A.foresight = 1
				if(A == C.battle.E)
					C.pack.draw_give_text(C,"Enemy [A.name] set its sights!")
					C.battle.PVP_draw_text("[A.name] set its sights!")
				else
					C.pack.draw_give_text(C,"[A.name] set its sights!")
					C.battle.PVP_draw_text("Enemy [A.name] set its sights!")
				sleep(10)

		future_sight
			name = "FUTURE SIGHT"
			power = 80
			accuracy = 90
			PP = 15
			max_PP = 15
			_type = PSYCHIC
			desc = "An attack that*hits on 3rd turn."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(A == C.battle.E)
					if(C.battle.efsight)
						C.pack.draw_give_text(C,"But it failed.")
						C.battle.PVP_draw_text("But it failed!")
						sleep(10)
						return

					C.battle.efsight = 3
					C.battle.efsightpow = A
					C.pack.draw_give_text(C,"Enemy [A.name] foresaw an attack!")
					C.battle.PVP_draw_text("[A.name] foresaw an attack!")
				else
					if(C.battle.pfsight)
						C.pack.draw_give_text(C,"But it failed.")
						C.battle.PVP_draw_text("But it failed!")
						sleep(10)
						return

					C.battle.pfsight = 3
					C.battle.pfsightpow = A
					C.pack.draw_give_text(C,"[A.name] foresaw an attack!")
					C.battle.PVP_draw_text("Enemy [A.name] foresaw an attack!")

				sleep(10)

		glare
			name = "GLARE"
			power = 0
			accuracy = 75
			PP = 30
			max_PP = 30
			_type = NORMAL
			desc = "A move that may*cause paralysis."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(!C.battle.accuracy_check(src,A,D))return
				//dmg mod checks for STAB and crit
				var/obj/attack/last = (D == C.battle.E)?(C.battle.lastemove):(C.battle.lastpmove)
				if(D == C.battle.first && istype(last,/obj/attack/magic_coat))
					C.pack.draw_give_text(C,"MAGIC COAT reflects the attack!")
					C.battle.PVP_draw_text("MAGIC COAT reflects the attack!")
					sleep(5)
					paralyze(C,A)
				else
					paralyze(C,D)

				sleep(10)
				C.screen -= C.pack.text_window_text

		growl
			name = "GROWL"
			power = 0
			accuracy = 100
			PP = 40
			max_PP = 40
			_type = NORMAL
			desc = "Reduces the foe'*ATTACK."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(D.ability == "Clear Body" || D.ability == "White Smoke")
					C.pack.draw_give_text(C,"[D.ability] prevents stat loss!")
					C.battle.PVP_draw_text("[D.ability] prevents stat loss!")
					sleep(10)
					return
				if(D.ability == "Hyper Cutter")
					C.pack.draw_give_text(C,"[D.ability] prevents attack loss!")
					C.battle.PVP_draw_text("[D.ability] prevents attack loss!")
					sleep(10)
					return
				if(D.ability == "Soundproof")
					C.pack.draw_give_text(C,"Soundproof prevents the attack!")
					C.battle.PVP_draw_text("Soundproof prevents the attack!")
					sleep(10)
					return
				if(!C.battle.accuracy_check(src,A,D))return
				if(D.mist)
					if(D == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [D.name]' protected by MIST.")
						C.battle.PVP_draw_text("[D.name]' protected by MIST.")
					else
						C.pack.draw_give_text(C,"[D.name]' protected by MIST.")
						C.battle.PVP_draw_text("Enemy [D.name]' protected by MIST.")
				else if((D.sub || D.subbroken))
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
				else
					if(D.strmod == -6)
						C.pack.draw_give_text(C,"It won# have any effect.")
						C.battle.PVP_draw_text("It won# have anyeffect.")
					else
						D.strmod = max(D.strmod-1,-6)
						if(D == C.battle.E)
							C.pack.draw_give_text(C,"Enemy [D.name]' ATTACK fell.")
							C.battle.PVP_draw_text("[D.name]' ATTACK fell.")
						else
							C.pack.draw_give_text(C,"[D.name]' ATTACK fell.")
							C.battle.PVP_draw_text("Enemy [D.name]' ATTACK fell.")
				sleep(10)
				C.screen -= C.pack.text_window_text

		growth
			name = "GROWTH"
			_type = NORMAL
			power = 0
			accuracy = 100
			PP = 40
			max_PP = 40
			desc = "Raises the SPCL.*ATK rating."
			snatchable = 1
			effect(client/C,mob/pokemon/A,mob/pokemon/D,snatch)
				if(!snatch)
					if(..())return
				if(!snatch)PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting && !snatch)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(!snatch)
					if(A == C.battle.E )
						if(C.battle.first == A && C.battle.pmove.name == "SNATCH")
							return
					else
						if(C.battle.first == A && C.battle.emove.name == "SNATCH")
							return
				if(A.satkmod == 6 || (A.satk*stat_mod["[A.satkmod]"] >= 999))
					C.pack.draw_give_text(C,"It won# have any effect.")
					C.battle.PVP_draw_text("It won# have any effect.")
				else
					A.defmod = min(A.defmod+1,6)
					if(A == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [A.name]' SPECIAL ATTACK*rose.")
						C.battle.PVP_draw_text("[A.name]' SPECIAL ATTACK*rose.")
					else
						C.pack.draw_give_text(C,"[A.name]' SPECIAL ATTACK*rose.")
						C.battle.PVP_draw_text("Enemy [A.name]' SPECIAL ATTACK*rose.")
				sleep(10)
				C.screen -= C.pack.text_window_text

		harden
			name = "HARDEN"
			power = 0
			accuracy = 100
			PP = 30
			max_PP = 30
			_type = NORMAL
			desc = "Raises the user'*DEFENSE."
			snatchable = 1
			effect(client/C,mob/pokemon/A,mob/pokemon/D,snatch)
				if(!snatch)
					if(..())return
				if(!snatch)PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting && !snatch)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(!snatch)
					if(A == C.battle.E )
						if(C.battle.first == A && C.battle.pmove.name == "SNATCH")
							return
					else
						if(C.battle.first == A && C.battle.emove.name == "SNATCH")
							return
				if(A.defmod == 6 || (A.def*stat_mod["[A.defmod]"] >= 999))
					C.pack.draw_give_text(C,"It won# have any effect.")
					C.battle.PVP_draw_text("It won# have any effect.")
				else
					A.defmod = min(A.defmod+1,6)
					if(A == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [A.name]' DEFENSE rose.")
						C.battle.PVP_draw_text("[A.name]' DEFENSE rose.")
					else
						C.pack.draw_give_text(C,"[A.name]' DEFENSE rose.")
						C.battle.PVP_draw_text("Enemy [A.name]' DEFENSE rose.")
				sleep(10)
				C.screen -= C.pack.text_window_text

		haze
			name = "HAZE"
			power = 0
			accuracy = 100
			PP = 30
			max_PP = 30
			_type = ICE
			desc = "Eliminates all*stat changes."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				A.strmod = 0
				A.defmod = 0
				A.aglmod = 0
				A.satkmod = 0
				A.sdefmod = 0
				A.amod = 0
				A.emod = 0
				A.accuracy = 100
				A.evade = 0
				A.mist = 0

				D.strmod = 0
				D.defmod = 0
				D.aglmod = 0
				D.satkmod = 0
				D.sdefmod = 0
				D.amod = 0
				D.emod = 0
				D.accuracy = 100
				D.evade = 0
				D.mist = 0

				C.battle.plscreen = 0
				C.battle.elscreen = 0
				C.battle.preflect = 0
				C.battle.ereflect = 0
				C.pack.draw_give_text(C,"All stat changes are reversed.")
				C.battle.PVP_draw_text("All stat changes are reversed.")
				sleep(10)

		heal_bell
			name = "HEAL BELL"
			power = 0
			accuracy = 100
			PP = 5
			max_PP = 5
			_type = NORMAL
			desc = "Eliminates all*status problems."
			//All status but sleep and confusion
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(A == C.battle.E)
					if(!A.id)
						A.status = 0
						A.dmult = 1
					else
						for(var/mob/pokemon/P in C.battle.tpokemon)
							if((P.status&SLEEP) && P.HP > 0)continue
							if(P.ability == "Soundproof")continue
							P.status = 0
							P.dmult = 1
						C.battle.draw_enemy_level()
				else
					for(var/mob/pokemon/P in C.battle.owner.pokemon)
						if((P.status&SLEEP) && P.HP > 0)continue
						if(P.ability == "Soundproof")continue
						P.status = 0
						P.dmult = 1
						C.battle.draw_player_level()

				sleep(10)


		hypnosis
			name = "HYPNOSIS"
			power = 0
			accuracy = 60
			PP = 20
			max_PP = 20
			_type = PSYCHIC
			desc = "May put the foe to*sleep."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(!C.battle.accuracy_check(src,A,D))return
				//dmg mod checks for STAB and crit
				var/obj/attack/last = (D == C.battle.E)?(C.battle.lastemove):(C.battle.lastpmove)
				if(D == C.battle.first && istype(last,/obj/attack/magic_coat))
					C.pack.draw_give_text(C,"MAGIC COAT reflects the attack!")
					C.battle.PVP_draw_text("MAGIC COAT reflects the attack!")
					sleep(5)
					Sleep(C,A)
				else
					var/uproar = 0
					if(D == C.battle.E)
						if(C.battle.emove.name == "UPROAR" && C.battle.emove.turn_counter)
							uproar = 1
					else
						if(C.battle.pmove.name == "UPROAR" && C.battle.pmove.turn_counter)
							uproar = 1
					Sleep(C,D,uproar)

				sleep(10)
				C.screen -= C.pack.text_window_text

		grasswhistle
			name = "GRASSWHISTLE"
			power = 0
			accuracy = 55
			PP = 15
			max_PP = 15
			_type = GRASS
			desc = "May put the foe to*sleep."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(D.ability == "Soundproof")
					C.pack.draw_give_text(C,"Soundproof prevents the attack!")
					C.battle.PVP_draw_text("Soundproof prevents the attack!")
					sleep(10)
					return
				if(!C.battle.accuracy_check(src,A,D))return
				//dmg mod checks for STAB and crit
				var/obj/attack/last = (D == C.battle.E)?(C.battle.lastemove):(C.battle.lastpmove)
				if(D == C.battle.first && istype(last,/obj/attack/magic_coat))
					C.pack.draw_give_text(C,"MAGIC COAT reflects the attack!")
					C.battle.PVP_draw_text("MAGIC COAT reflects the attack!")
					sleep(5)
					Sleep(C,A)
				else
					var/uproar = 0
					if(D == C.battle.E)
						if(C.battle.emove.name == "UPROAR" && C.battle.emove.turn_counter)
							uproar = 1
					else
						if(C.battle.pmove.name == "UPROAR" && C.battle.pmove.turn_counter)
							uproar = 1
					Sleep(C,D,uproar)

				sleep(10)
				C.screen -= C.pack.text_window_text


		grudge
			name = "GRUDGE"
			power = 0
			accuracy = 100
			PP = 5
			max_PP = 5
			_type = GHOST
			desc = "Killing move' PP*is reduced to 0."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(A.grudge)
					C.pack.draw_give_text(C,"It won# have any effect.")
					C.battle.PVP_draw_text("It won# have any effect.")
				else
					A.grudge = 1
					C.pack.draw_give_text(C,"[A.name] held a grudge!")
					C.battle.PVP_draw_text("[A.name] held a grudge!")
				sleep(10)
				C.screen -= C.pack.text_window_text
		kinesis
			name = "KINESIS"
			power = 0
			accuracy = 80
			PP = 15
			max_PP = 15
			_type = PSYCHIC
			desc = "Reduces the foe'*accuracy."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(D.ability == "Keen Eye")
					C.pack.draw_give_text(C,"Keen Eye prevents accuracy loss!")
					C.battle.PVP_draw_text("Keen Eye prevents accuracy loss!")
					sleep(10)
					return
				if(!C.battle.accuracy_check(src,A,D))return
				if(D.mist)
					if(D == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [D.name]' protected by MIST.")
						C.battle.PVP_draw_text("[D.name]' protected by MIST.")
					else
						C.pack.draw_give_text(C,"[D.name]' protected by MIST.")
						C.battle.PVP_draw_text("Enemy [D.name]' protected by MIST.")
				else if((D.sub || D.subbroken) || D.sleuth)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
				else
					if(D.amod == -6)
						C.pack.draw_give_text(C,"It won# have any*effect.")
						C.battle.PVP_draw_text("It won# have any*effect.")
					else
						D.amod = max(D.amod-1,-6)
						if(D == C.battle.E)
							C.pack.draw_give_text(C,"Enemy [D.name]' ACCURACY fell.")
							C.battle.PVP_draw_text("[D.name]' ACCURACY fell.")
						else
							C.pack.draw_give_text(C,"[D.name]' ACCURACY fell.")
							C.battle.PVP_draw_text("Enemy [D.name]' ACCURACY fell.")
				sleep(10)
				C.screen -= C.pack.text_window_text

		leer
			name = "LEER"
			power = 0
			accuracy = 100
			PP = 30
			max_PP = 30
			_type = NORMAL
			desc = "Reduces the foe'*DEFENSE."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(D.ability == "Clear Body" || D.ability == "White Smoke")
					C.pack.draw_give_text(C,"[D.ability] prevents stat loss!")
					C.battle.PVP_draw_text("[D.ability] prevents stat loss!")
					sleep(10)
					return
				if(!C.battle.accuracy_check(src,A,D))return
				if(D.mist)
					if(D == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [D.name]' protected by MIST.")
						C.battle.PVP_draw_text("[D.name]' protected by MIST.")
					else
						C.pack.draw_give_text(C,"[D.name]' protected by MIST.")
						C.battle.PVP_draw_text("Enemy [D.name]' protected by MIST.")
				else if((D.sub || D.subbroken))
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
				else
					if(D.defmod == -6)
						C.pack.draw_give_text(C,"It won# have any effect.")
						C.battle.PVP_draw_text("It won# have any effect.")
					else
						D.defmod = max(D.defmod-1,-6)
						if(D == C.battle.E)
							C.pack.draw_give_text(C,"Enemy [D.name]' DEFENSE fell.")
							C.battle.PVP_draw_text("[D.name]' DEFENSE fell.")
						else
							C.pack.draw_give_text(C,"[D.name]' DEFENSE fell.")
							C.battle.PVP_draw_text("Enemy [D.name]' DEFENSE fell.")
				sleep(10)
				C.screen -= C.pack.text_window_text

		light_screen
			name = "LIGHT SCREEN"
			power = 0
			accuracy = 100
			PP = 30
			max_PP = 30
			_type = PSYCHIC
			desc = "Ups SPCL.DEF with*a wall of light."
			tmnumber = 16
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(A == C.battle.E)
					if(C.battle.elscreen)
						C.pack.draw_give_text(C,"But it failed.")
						C.battle.PVP_draw_text("But it failed!")
					else
						C.battle.elscreen = 5
						C.pack.draw_give_text(C,"Enemy [A.name]' SPECIAL DEFENSE*rose.")
						C.battle.PVP_draw_text("[A.name]' SPECIAL DEFENSE*rose.")
				else
					if(C.battle.plscreen)
						C.pack.draw_give_text(C,"But it failed.")
						C.battle.PVP_draw_text("But it failed!")
					else
						C.battle.plscreen = 5
						C.pack.draw_give_text(C,"[A.name]' SPECIAL DEFENSE*rose.")
						C.battle.PVP_draw_text("Enemy [A.name]' SPECIAL DEFENSE*rose.")
				sleep(10)

		lock_on
			name = "LOCK-ON"
			power = 0
			accuracy = 100
			PP = 5
			max_PP = 5
			_type = NORMAL
			desc = "Ensures the next*attack will hit."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				A.lockedon = 2
				if(A == C.battle.E)
					C.pack.draw_give_text(C,"Enemy [A.name] took aim!")
					C.battle.PVP_draw_text("[A.name] took aim!")
				else
					C.pack.draw_give_text(C,"[A.name] took aim!")
					C.battle.PVP_draw_text("Enemy [A.name] took aim!")

				sleep(10)

		lovely_kiss
			name = "LOVELY KISS"
			power = 0
			accuracy = 75
			PP = 10
			max_PP = 10
			_type = NORMAL
			desc = "May cause the foe*to fall asleep."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(!C.battle.accuracy_check(src,A,D))return
				//dmg mod checks for STAB and crit
				var/obj/attack/last = (D == C.battle.E)?(C.battle.lastemove):(C.battle.lastpmove)
				if(D == C.battle.first && istype(last,/obj/attack/magic_coat))
					C.pack.draw_give_text(C,"MAGIC COAT reflects the attack!")
					C.battle.PVP_draw_text("MAGIC COAT reflects the attack!")
					sleep(5)
					Sleep(C,A)
				else
					var/uproar = 0
					if(D == C.battle.E)
						if(C.battle.emove.name == "UPROAR" && C.battle.emove.turn_counter)
							uproar = 1
					else
						if(C.battle.pmove.name == "UPROAR" && C.battle.pmove.turn_counter)
							uproar = 1
					Sleep(C,D,uproar)

				sleep(10)
				C.screen -= C.pack.text_window_text

		block
			name = "BLOCK"
			power = 0
			accuracy = 100
			PP = 5
			max_PP = 5
			_type = NORMAL
			desc = "Prevents fleeing*or switching."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(A == C.battle.E)
					if(A.meanlook)
						C.pack.draw_give_text(C,"But it failed.")
						C.battle.PVP_draw_text("But it failed!")
					else
						A.meanlook = 1
						C.pack.draw_give_text(C,"[D.name] can# escape now!")
						C.battle.PVP_draw_text("Enemy [D.name] can# escape now!")
				else
					if(A.meanlook)
						C.pack.draw_give_text(C,"But it failed.")
						C.battle.PVP_draw_text("But it failed!")
					else
						A.meanlook = 1
						C.pack.draw_give_text(C,"Enemy [D.name] can# escape now!")
						C.battle.PVP_draw_text("[D.name] can# escape now!")
				sleep(10)

		mean_look
			name = "MEAN LOOK"
			power = 0
			accuracy = 100
			PP = 5
			max_PP = 5
			_type = NORMAL
			desc = "Prevents fleeing*or switching."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(A == C.battle.E)
					if(A.meanlook)
						C.pack.draw_give_text(C,"But it failed.")
						C.battle.PVP_draw_text("But it failed!")
					else
						A.meanlook = 1
						C.pack.draw_give_text(C,"[D.name] can# escape now!")
						C.battle.PVP_draw_text("Enemy [D.name] can# escape now!")
				else
					if(A.meanlook)
						C.pack.draw_give_text(C,"But it failed.")
						C.battle.PVP_draw_text("But it failed!")
					else
						A.meanlook = 1
						C.pack.draw_give_text(C,"Enemy [D.name] can# escape now!")
						C.battle.PVP_draw_text("[D.name] can# escape now!")
				sleep(10)

		meditate
			name = "MEDITATE"
			power = 0
			accuracy = 100
			PP = 40
			max_PP = 40
			_type = PSYCHIC
			desc = "Raises the user'*ATTACK."
			snatchable = 1
			effect(client/C,mob/pokemon/A,mob/pokemon/D,snatch)
				if(!snatch)
					if(..())return
				if(!snatch)PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting && !snatch)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(!snatch)
					if(A == C.battle.E )
						if(C.battle.first == A && C.battle.pmove.name == "SNATCH")
							return
					else
						if(C.battle.first == A && C.battle.emove.name == "SNATCH")
							return
				if(A.strmod == 6 || (A.atk*stat_mod["[A.strmod]"] >= 999))
					C.pack.draw_give_text(C,"It won# have any effect.")
					C.battle.PVP_draw_text("It won# have any effect.")
				else
					A.strmod = min(A.strmod+1,6)
					if(A == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [A.name]' ATTACK rose.")
						C.battle.PVP_draw_text("[A.name]' ATTACK rose.")
					else
						C.pack.draw_give_text(C,"[A.name]' ATTACK rose.")
						C.battle.PVP_draw_text("Enemy [A.name]' ATTACK rose.")
				sleep(10)
				C.screen -= C.pack.text_window_text

		metronome
			name = "METRONOME"
			power = 0
			accuracy = 100
			PP = 10
			max_PP = 10
			_type = NORMAL
			desc = "Randomly uses any*POK@MON move."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				var/list/moves = typesof(/obj/attack) - /obj/attack - /obj/attack/metronome
				var/_move = pick(moves)
				var/obj/attack/At = new _move
				var/flinch = At.effect(C,A,D)
				del At
				return flinch


		milk_drink
			name = "MILK DRINK"
			power = 0
			accuracy = 100
			PP = 10
			max_PP = 10
			_type = NORMAL
			desc = "Restores HP by 1/2*the max HP."
			snatchable = 1
			effect(client/C,mob/pokemon/A,mob/pokemon/D,snatch)
				if(!snatch)
					if(..())return
				if(!snatch)PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting && !snatch)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(!snatch)
					if(A == C.battle.E )
						if(C.battle.first == A && C.battle.pmove.name == "SNATCH")
							return
					else
						if(C.battle.first == A && C.battle.emove.name == "SNATCH")
							return
				var/hpdif = A.MAX_HP - A.HP
				if(hpdif == 511 || hpdif == 255 || hpdif == 0)
					C.pack.draw_give_text(C,"But it failed.")
					C.battle.PVP_draw_text("But it failed!")
				else
					A.HP = min(A.HP+round(0.5*A.MAX_HP),A.MAX_HP)

					if(A == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [A.name] recovered HP.")
						C.battle.PVP_draw_text("[A.name] recovered HP.")
					else
						C.pack.draw_give_text(C,"[A.name] recovered HP.")
						C.battle.PVP_draw_text("Enemy [A.name] recovered HP.")

					C.battle.draw_hp(A)
					C.battle.PVP_draw_hp(A)

				sleep(10)
				C.screen -= C.pack.text_window_text



		mimic
			name = "MIMIC"
			power = 0
			accuracy = 100
			PP = 10
			max_PP = 10
			_type = NORMAL
			desc = "Copies a move used*by the foe."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(A == C.battle.E)
					if(!C.battle.lastpmove)
						C.pack.draw_give_text(C,"But it failed.")
						C.battle.PVP_draw_text("But it failed!")
					else
						C.pack.draw_give_text(C,"Enemy [A.name] mimiced*[D.name]")
						C.battle.PVP_draw_text("[A.name] mimiced*Enemy [D.name].")
						A.movestore = src
						var/pos = A.moves.Find(src)
						A.movepos = pos
						var/obj/attack/nmove = new C.battle.lastpmove.type
						nmove.PP = A.movestore.PP
						A.moves.Insert(pos,nmove)
						A.moves.Cut(pos+1,pos+2)

				else
					if(!C.battle.lastemove)
						C.pack.draw_give_text(C,"But it failed.")
						C.battle.PVP_draw_text("But it failed!")
					else
						C.pack.draw_give_text(C,"[A.name] mimiced*Enemy [D.name].")
						C.battle.PVP_draw_text("Enemy [A.name] mimiced*[D.name].")
						A.movestore = src
						var/pos = A.moves.Find(src)
						A.movepos = pos
						var/obj/attack/nmove = new C.battle.lastemove.type
						nmove.PP = A.movestore.PP
						A.moves.Insert(pos,nmove)
						A.moves.Cut(pos+1,pos+2)
				sleep(10)


		mind_reader
			name = "MIND READER"
			power = 0
			accuracy = 100
			PP = 5
			max_PP = 5
			_type = NORMAL
			desc = "Ensures the next*attack will hit."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				A.lockedon = 2
				if(A == C.battle.E)
					C.pack.draw_give_text(C,"Enemy [A.name] took aim!")
					C.battle.PVP_draw_text("[A.name] took aim!")
				else
					C.pack.draw_give_text(C,"[A.name] took aim!")
					C.battle.PVP_draw_text("Enemy [A.name] took aim!")

				sleep(10)

		minimize
			name = "MINIMIZE"
			power = 0
			accuracy = 100
			PP = 20
			max_PP = 20
			_type = NORMAL
			desc = "Heightens evasive-*ness."
			snatchable = 1
			effect(client/C,mob/pokemon/A,mob/pokemon/D,snatch)
				if(!snatch)
					if(..())return
				if(!snatch)PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting && !snatch)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(!snatch)
					if(A == C.battle.E )
						if(C.battle.first == A && C.battle.pmove.name == "SNATCH")
							return
					else
						if(C.battle.first == A && C.battle.emove.name == "SNATCH")
							return
				if(A.emod == 6)
					C.pack.draw_give_text(C,"It won# have any effect.")
					C.battle.PVP_draw_text("It won# have any effect.")
				else
					A.emod = min(A.emod+1,6)
					if(A == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [A.name]' EVASION rose.")
						C.battle.PVP_draw_text("[A.name]' EVASION rose.")
					else
						C.pack.draw_give_text(C,"[A.name]' EVASION rose.")
						C.battle.PVP_draw_text("Enemy [A.name]' EVASION rose.")
				sleep(10)
				C.screen -= C.pack.text_window_text

		//Hrm, what does this do...
		magic_coat
			name = "MAGIC COAT"
			power = 0
			accuracy = 100
			PP = 15
			max_PP = 15
			_type = PSYCHIC
			desc = "Reflect a status*effect."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				//Reflects moves that poison, sleep, paralyze, confuse, leech
				//I don't think this is given priority
				//If so, then it would have to wait until one of these is used
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				//I guess it reflects poison and other effects. Moves that don't damage but inflict this...
				if(A != C.battle.first)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return

				C.pack.draw_give_text(C,"Status effects will be reflected!")
				C.battle.PVP_draw_text("Status effects will be reflected!")
				sleep(10)







		/******************/
		mirror_coat
			name = "MIRROR COAT"
			an_attack = 1
			power = 0
			accuracy = 100
			PP = 20
			max_PP = 20
			_type = PSYCHIC
			desc = "Counters a SPCL.*ATK. move double."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())
					damage_taken = 0
					return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(!damage_taken)
					accuracy = 0
					C.battle.accuracy_check(src,A,D)
					accuracy = 100
					return
				var/M = C.battle.type_matchup(src,D,A)
				if(!M)
					damage_taken = 0
					return
				//var/acc = C.battle.accuracy_check(src,A,D)
				//if(!acc)
				//	damage_taken = 0
				//	return

				var/dmg = damage_taken * 2
				C.battle.do_damage(A,D,dmg,SING,0,0,1,0)
				damage_taken = 0

				sleep(10)

		mirror_move
			name = "MIRROR MOVE"
			power = 0
			accuracy = 100
			PP = 20
			max_PP = 20
			_type = FLYING
			desc = "Counters with the*same move."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				var/flinch
				var/obj/attack/nmove
				if(A == C.battle.E)
					if(!C.battle.lastpmove || istype(C.battle.lastpmove,/obj/attack/mirror_move))
						C.pack.draw_give_text(C,"The MIRROR MOVE failed.")
						C.battle.PVP_draw_text("The MIRROR MOVE failed.")
					else
						sleep(10)
						nmove = new C.battle.lastpmove.type
						flinch = nmove.effect(C,A,D)
				else
					if(!C.battle.lastemove || istype(C.battle.lastemove,/obj/attack/mirror_move))
						C.pack.draw_give_text(C,"The MIRROR MOVE failed.")
						C.battle.PVP_draw_text("The MIRROR MOVE failed.")
					else
						nmove = new C.battle.lastpmove.type
						flinch = nmove.effect(C,A,D)

				sleep(10)
				del nmove
				return flinch



		mist
			name = "MIST"
			power = 0
			accuracy = 100
			PP = 30
			max_PP = 30
			_type = ICE
			desc = "Prevents stat*reduction."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(A.mist)
					C.pack.draw_give_text(C,"But it failed.")
					C.battle.PVP_draw_text("But it failed!")
				else
					A.mist = 1
					if(A == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [A.name]' shrouded in MIST!")
						C.battle.PVP_draw_text("[A.name]' shrouded in MIST!")
					else
						C.pack.draw_give_text(C,"[A.name]' shrouded in MIST!")
						C.battle.PVP_draw_text("Enemy [A.name]' shrouded in MIST!")
				sleep(10)

		moonlight
			name = "MOONLIGHT"
			power = 0
			accuracy = 100
			PP = 5
			max_PP = 5
			_type = NORMAL
			desc = "Restores HP*(varies by time)."
			snatchable = 1
			effect(client/C,mob/pokemon/A,mob/pokemon/D,snatch)
				if(!snatch)
					if(..())return
				if(!snatch)PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting && !snatch)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(!snatch)
					if(A == C.battle.E )
						if(C.battle.first == A && C.battle.pmove.name == "SNATCH")
							return
					else
						if(C.battle.first == A && C.battle.emove.name == "SNATCH")
							return
				var/fact = 0.25
				A.HP = min(A.HP + round(fact*A.MAX_HP),A.MAX_HP)
				if(A == C.battle.E)
					C.pack.draw_give_text(C,"Enemy [A.name] recovered.")
					C.battle.PVP_draw_text("[A.name] recovered.")
				else
					C.pack.draw_give_text(C,"[A.name] recovered.")
					C.battle.PVP_draw_text("Enemy [A.name] recovered.")
				C.battle.draw_hp(A)
				C.battle.PVP_draw_hp(A)


				sleep(10)

		morning_sun
			name = "MORNING SUN"
			power = 0
			accuracy = 100
			PP = 5
			max_PP = 5
			_type = NORMAL
			desc = "Restores HP*(varies by time)."
			snatchable = 1
			effect(client/C,mob/pokemon/A,mob/pokemon/D,snatch)
				if(!snatch)
					if(..())return
				if(!snatch)PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting && !snatch)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(!snatch)
					if(A == C.battle.E )
						if(C.battle.first == A && C.battle.pmove.name == "SNATCH")
							return
					else
						if(C.battle.first == A && C.battle.emove.name == "SNATCH")
							return
				var/fact = 0.25
				if(A.ability != "Air Lock" && D.ability != "Air Lock" && A.ability != "Cloud Nine" && D.ability != "Cloud Nine")
					if(C.battle.sunny)fact = 0.5
				A.HP = min(A.HP + round(fact*A.MAX_HP),A.MAX_HP)
				if(A == C.battle.E)
					C.pack.draw_give_text(C,"Enemy [A.name] recovered.")
					C.battle.PVP_draw_text("[A.name] recovered.")
				else
					C.pack.draw_give_text(C,"[A.name] recovered.")
					C.battle.PVP_draw_text("Enemy [A.name] recovered.")
				C.battle.draw_hp(A)
				C.battle.PVP_draw_hp(A)


				sleep(10)

		endeavor
			name = "ENDEAVOR"
			power = 0
			accuracy = 100
			PP = 5
			max_PP = 5
			_type = NORMAL
			desc = "Foe' HP becomes*your HP."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				var/M = C.battle.type_matchup(src,D,A)
				if(!M)return
				if(!C.battle.accuracy_check(src,A,D))return
				if(A.HP >= D.HP)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
				else
					//Hrm...
					D.HP = A.HP
					//A.HP = D.HP
					C.battle.draw_hp(D)
					C.battle.PVP_draw_hp(D)


				sleep(10)
				if(touch_effect(C,A,D) && A.HP <= 0)return 2
				C.screen -= C.pack.text_window_text

		pain_split
			name = "PAIN SPLIT"
			power = 0
			accuracy = 100
			PP = 20
			max_PP = 20
			_type = NORMAL
			desc = "Adds user,foe'*HPs. Shares total."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				var/newhp = round((A.HP + D.HP)/2)
				A.HP = min(newhp,A.MAX_HP)
				D.HP = min(newhp,D.MAX_HP)

				if(A == C.battle.E)
					C.pack.draw_give_text(C,"Enemy [A.name] shared its pain.")
					C.battle.PVP_draw_text("[A.name] shared its pain.")
				else
					C.pack.draw_give_text(C,"[A.name] shared its pain.")
					C.battle.PVP_draw_text("Enemy [A.name] shared its pain.")

				C.battle.draw_hp(A)
				C.battle.draw_hp(D)
				C.battle.PVP_draw_hp(A)
				C.battle.PVP_draw_hp(D)

				sleep(10)

		perish_song
			name = "PERISH SONG"
			power = 0
			accuracy = 100
			PP = 5
			max_PP = 5
			_type = NORMAL
			desc = "Both user and foe*faint in 3 turns."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				//Checked at start of turn
				if(A.ability != "Soundproof")
					A.perish = 4
				if(D.ability != "Soundproof")
					D.perish = 4
				C.pack.draw_give_text(C,"Both POK@MON will faint in 3*turns!")
				C.battle.PVP_draw_text("Both POK@MON will faint in 3*turns!")
				sleep(10)


		protect
			name = "PROTECT"
			power = 0
			accuracy = 100
			PP = 10
			max_PP = 10
			_type = NORMAL
			desc = "Foils attack that*turn. It may fail."
			tmnumber = 17
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(A.detected)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
				else
					A.detected = 0
					var/list/accs = list("0"=100,"1"=49.6,"2"=24.6,"3"=12.1,"4"=5.9,"5"=2.7,"6"=1.2,"7"=0.4,"8"=0)
					var/acc = accs["[uses]"]
					uses++
					if(prob(acc))
						A.detected = 1
						if(A == C.battle.E)
							C.pack.draw_give_text(C,"Enemy [A.name]*PROTECTED itself!")
							C.battle.PVP_draw_text("[A.name]*PROTECTED itself!")
						else
							C.pack.draw_give_text(C,"[A.name]*PROTECTED itself!")
							C.battle.PVP_draw_text("Enemy [A.name]*PROTECTED itself!")

					else
						C.pack.draw_give_text(C,"But it failed.")
						C.battle.PVP_draw_text("But it failed!")

				sleep(10)
				C.screen -= C.pack.text_window_text

		psych_up
			name = "PSYCH UP"
			power = 0
			accuracy = 100
			PP = 10
			max_PP = 10
			_type = NORMAL
			desc = "Copies the foe'*stat changes."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				A.strmod = D.strmod
				A.defmod = D.defmod
				A.aglmod = D.aglmod
				A.satkmod = D.satkmod
				A.sdefmod = D.sdefmod
				A.emod = D.emod
				A.amod = D.amod
				//Need text
				C.pack.draw_give_text(C,"[A.name] copied stat changes!")
				C.battle.PVP_draw_text("[A.name] copied stat changes!")
				sleep(10)
				C.screen -= C.pack.text_window_text

		psywave
			name = "PSYWAVE"
			an_attack = 1
			power = 0
			accuracy = 80
			PP = 15
			max_PP = 15
			_type = PSYCHIC
			desc = "An attack with*variable power."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = C.battle.type_matchup(src,D,A)
				if(!M)return
				if(!C.battle.accuracy_check(src,A,D))return
				var/dmg = round(rand(1,1.5*A.level))
				C.battle.do_damage(A,D,dmg,SING,0,0,1,0)
				sleep(10)
				C.screen -= C.pack.text_window_text

		rain_dance
			name = "RAIN DANCE"
			power = 0
			accuracy = 90
			PP = 5
			max_PP = 5
			_type = WATER
			desc = "Boosts water-type*moves for 5 turns."
			tmnumber = 18
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return

				C.battle.rainy = 5
				C.battle.sunny = 0
				C.battle.sandstorm = 0
				C.battle.hail = 0
				C.pack.draw_give_text(C,"A downpour started.")
				C.battle.PVP_draw_text("A downpour started.")
				sleep(10)
				if(C.battle.E.pname == "CASTFORM" && C.battle.E.type1 != WATER)
					C.battle.E.type1 = WATER
					C.pack.draw_give_text(C,"Enemy CASTFORM' type is now WATER!")
					C.battle.PVP_draw_text("CASTFORM' type is now WATER!")
					C.battle.draw_enemy_pic()
					if(C.battle.pvp)C.battle.pvp.battle.draw_player_pic()
					sleep(10)

				if(C.battle.P.pname == "CASTFORM" && C.battle.P.type1 != WATER)
					C.battle.P.type1 = WATER
					C.pack.draw_give_text(C,"CASTFORM' type is now WATER!")
					C.battle.PVP_draw_text("Enemy CASTFORM' type is now WATER!")
					if(C.battle.pvp)C.battle.pvp.battle.draw_enemy_pic()
					C.battle.draw_player_pic()
					sleep(10)

				C.screen -= C.pack.text_window_text

		slack_off
			name = "SLACK OFF"
			power = 0
			accuracy = 100
			PP = 20
			max_PP = 20
			_type = NORMAL
			desc = "Restores HP by 1/2*the max HP."
			snatchable = 1
			effect(client/C,mob/pokemon/A,mob/pokemon/D,snatch)
				if(!snatch)
					if(..())return
				if(!snatch)PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting && !snatch)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(!snatch)
					if(A == C.battle.E )
						if(C.battle.first == A && C.battle.pmove.name == "SNATCH")
							return
					else
						if(C.battle.first == A && C.battle.emove.name == "SNATCH")
							return
				var/hpdif = A.MAX_HP - A.HP
				if(hpdif == 511 || hpdif == 255 || hpdif == 0)
					C.pack.draw_give_text(C,"But it failed.")
					C.battle.PVP_draw_text("But it failed!")
				else
					A.HP = min(A.HP+round(0.5*A.MAX_HP),A.MAX_HP)

					if(A == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [A.name] recovered HP.")
						C.battle.PVP_draw_text("[A.name] recovered HP.")
					else
						C.pack.draw_give_text(C,"[A.name] recovered HP.")
						C.battle.PVP_draw_text("Enemy [A.name] recovered HP.")
					C.battle.draw_hp(A)
					C.battle.PVP_draw_hp(A)

				sleep(10)
				C.screen -= C.pack.text_window_text

		recover
			name = "RECOVER"
			power = 0
			accuracy = 100
			PP = 20
			max_PP = 20
			_type = NORMAL
			desc = "Restores HP by 1/2*the max HP."
			snatchable = 1
			effect(client/C,mob/pokemon/A,mob/pokemon/D,snatch)
				if(!snatch)
					if(..())return

				if(!snatch)PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting && !snatch)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(!snatch)
					if(A == C.battle.E )
						if(C.battle.first == A && C.battle.pmove.name == "SNATCH")
							return
					else
						if(C.battle.first == A && C.battle.emove.name == "SNATCH")
							return
				var/hpdif = A.MAX_HP - A.HP
				if(hpdif == 511 || hpdif == 255 || hpdif == 0)
					C.pack.draw_give_text(C,"But it failed.")
					C.battle.PVP_draw_text("But it failed!")
				else
					A.HP = min(A.HP+round(0.5*A.MAX_HP),A.MAX_HP)

					if(A == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [A.name] recovered HP.")
						C.battle.PVP_draw_text("[A.name] recovered HP.")
					else
						C.pack.draw_give_text(C,"[A.name] recovered HP.")
						C.battle.PVP_draw_text("Enemy [A.name] recovered HP.")
					C.battle.draw_hp(A)
					C.battle.PVP_draw_hp(A)

				sleep(10)
				C.screen -= C.pack.text_window_text


		reflect
			name = "REFLECT"
			power = 0
			accuracy = 100
			PP = 20
			max_PP = 20
			_type = PSYCHIC
			desc = "Raises DEFENSE*with a barrier."
			tmnumber = 33
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(A == C.battle.E)
					if(C.battle.ereflect)
						C.pack.draw_give_text(C,"But it failed.")
						C.battle.PVP_draw_text("But it failed!")
					else
						C.battle.ereflect = 5
						C.pack.draw_give_text(C,"Enemy [A.name]' DEFENSE rose.")
						C.battle.PVP_draw_text("[A.name]' DEFENSE rose.")
				else
					if(C.battle.preflect)
						C.pack.draw_give_text(C,"But it failed.")
						C.battle.PVP_draw_text("But it failed!")
					else
						C.battle.preflect = 5
						C.pack.draw_give_text(C,"[A.name]' DEFENSE rose.")
						C.battle.PVP_draw_text("Enemy [A.name]' DEFENSE rose.")
				sleep(10)

		rest
			name = "REST"
			power = 0
			accuracy = 100
			PP = 10
			max_PP = 10
			_type = PSYCHIC
			desc = "Sleep for 2 turns*to fully recover."
			tmnumber = 44
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(A.ability == "Insomnia" || A.ability == "Vital Spirit")
					C.pack.draw_give_text(C,"[A.ability] prevents sleep!")
					C.battle.PVP_draw_text("[A.ability] prevents sleep!")
					sleep(10)
					return

				var/hpdif = A.MAX_HP - A.HP
				if(hpdif == 511 || hpdif == 255 || hpdif == 0)
					C.pack.draw_give_text(C,"But it failed.")
					C.battle.PVP_draw_text("But it failed!")
				else
					A.HP = A.MAX_HP
					A.status = SLEEP
					A.slpcount = 3
					if(A == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [A.name] went to sleep.")
						C.battle.PVP_draw_text("[A.name] went to sleep.")
					else
						C.pack.draw_give_text(C,"[A.name] went to sleep.")
						C.battle.PVP_draw_text("Enemy [A.name] went to sleep.")
					C.battle.draw_hp(A)
					C.battle.draw_level(A)
					C.battle.PVP_draw_hp(A)
					C.battle.PVP_draw_level(A)

				sleep(10)


		roar
			name = "ROAR"
			power = 0
			accuracy = 100
			PP = 20
			max_PP = 20
			_type = NORMAL
			desc = "Scares wild foes*to end battle."
			tmnumber = 5
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(D.ability == "Suction Cups")
					C.pack.draw_give_text(C,"Suction Cups prevents a switch!")
					C.battle.PVP_draw_text("Suction Cups prevents a switch!")
					sleep(10)
					return
				if(!C.battle.accuracy_check(src,A,D))return
				//Bleh, this is very confusing. Heh.
				if(A == C.battle.E)
					//Force a switch or nothing if only one pokemon
					if(!A.id)
						C.battle.end_battle()
					else
						var/mob/pokemon/new_P
						for(var/mob/pokemon/Pok in C.battle.owner.pokemon)
							if(Pok == C.battle.P)continue
							if(Pok.HP > 0)
								new_P = Pok
								break
						if(!new_P)
							C.pack.draw_give_text(C,"But it failed!")
							C.battle.PVP_draw_text("But it failed!")
						else
							C.battle.reset_stats(C.battle.P)
							C.battle.P = new_P
							C.battle.draw_player_pic()
							C.battle.draw_level(C.battle.P)
							C.battle.draw_hp(C.battle.P)
							C.battle.draw_exp_bar()
							C.battle.draw_player_name()
							if(C.battle.pvp)
								C.battle.pvp.battle.E = new_P
								C.battle.pvp.battle.draw_enemy_pic()
								C.battle.pvp.battle.draw_level(C.battle.P)
								C.battle.pvp.battle.draw_hp(C.battle.P)
								C.battle.pvp.battle.draw_enemy_name()
							//world << "Switch to new_P"
				else
					if(!D.id)
						//End the battle
						C.battle.end_battle()
					else
						//world << "HEREEEEEEE"
						if(!C.battle.get_next_trainer_pokemon(1))
							C.pack.draw_give_text(C,"But it failed!")
							C.battle.PVP_draw_text("But it failed!")
						else
							if(C.battle.pvp)
								C.battle.pvp.battle.P = C.battle.E
								C.battle.pvp.battle.draw_player_pic()
								C.battle.pvp.battle.draw_level(C.battle.E)
								C.battle.pvp.battle.draw_hp(C.battle.E)
								C.battle.pvp.battle.draw_exp_bar()
								C.battle.pvp.battle.draw_player_name()
				sleep(10)


		safeguard
			name = "SAFEGUARD"
			power = 0
			accuracy = 100
			PP = 25
			max_PP = 25
			_type = NORMAL
			desc = "Prevents all*status problems."
			tmnumber = 20
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(A == C.battle.E)
					if(C.battle.esafe)
						C.pack.draw_give_text(C,"But it failed.")
						C.battle.PVP_draw_text("But it failed!")
					else
						C.pack.draw_give_text(C,"Enemy [A.name]' covered by a*veil.")
						C.battle.PVP_draw_text("[A.name]' covered by a*veil.")
					C.battle.esafe = 5
				else
					if(C.battle.psafe)
						C.pack.draw_give_text(C,"But it failed.")
						C.battle.PVP_draw_text("But it failed!")
					else
						C.pack.draw_give_text(C,"[A.name]' covered by a*veil.")
						C.battle.PVP_draw_text("Enemy [A.name]' covered by a*veil.")
					C.battle.psafe = 5

				sleep(10)

		sand_attack
			name = "SAND-ATTACK"
			power = 0
			accuracy = 100
			PP = 15
			max_PP = 15
			_type = GROUND
			desc = "Reduces accuracy*by throwing sand."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(D.ability == "Keen Eye")

					C.pack.draw_give_text(C,"Keen Eye prevents accuracy loss!")
					C.battle.PVP_draw_text("Keen Eye prevents accuracy loss!")
					sleep(10)
					return
				if(!C.battle.accuracy_check(src,A,D))return
				if(D.mist)
					if(D == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [D.name]' protected by MIST.")
						C.battle.PVP_draw_text("[D.name]' protected by MIST.")
					else
						C.pack.draw_give_text(C,"[D.name]' protected by MIST.")
						C.battle.PVP_draw_text("Enemy [D.name]' protected by MIST.")
				else if((D.sub || D.subbroken) || D.sleuth)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
				else
					if(D.amod == -6)
						C.pack.draw_give_text(C,"It won# have any effect.")
						C.battle.PVP_draw_text("It won# have any effect.")
					else
						D.amod = max(D.amod-1,-6)
						if(D == C.battle.E)
							C.pack.draw_give_text(C,"Enemy [D.name]' ACCURACY fell.")
							C.battle.PVP_draw_text("[D.name]' ACCURACY fell.")
						else
							C.pack.draw_give_text(C,"[D.name]' ACCURACY fell.")
							C.battle.PVP_draw_text("Enemy [D.name]' ACCURACY fell.")
				sleep(10)
				C.screen -= C.pack.text_window_text

		featherdance
			name = "FEATHERDANCE"
			power = 0
			accuracy = 100
			PP = 15
			max_PP = 15
			_type = FLYING
			desc = "Sharply reduces*the foe' ATTACK."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(D.ability == "Clear Body" || D.ability == "White Smoke")
					C.pack.draw_give_text(C,"[D.ability] prevents stat loss!")
					C.battle.PVP_draw_text("[D.ability] prevents stat loss!")
					sleep(10)
					return
				if(D.ability == "Hyper Cutter")
					C.pack.draw_give_text(C,"[D.ability] prevents attack loss!")
					C.battle.PVP_draw_text("[D.ability] prevents attack loss!")
					sleep(10)
					return
				if(!C.battle.accuracy_check(src,A,D))return
				if(D.mist)
					if(D == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [D.name]' protected by MIST.")
						C.battle.PVP_draw_text("[D.name]' protected by MIST.")
					else
						C.pack.draw_give_text(C,"[D.name]' protected by MIST.")
						C.battle.PVP_draw_text("Enemy [D.name]' protected by MIST.")
				else if((D.sub || D.subbroken))
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
				else
					if(D.strmod == -6)
						C.pack.draw_give_text(C,"It won# have any effect.")
						C.battle.PVP_draw_text("It won# have any effect.")
					else
						D.strmod = max(D.strmod-2,-6)
						if(D == C.battle.E)
							C.pack.draw_give_text(C,"Enemy [D.name]' ATTACK fell*sharply!")
							C.battle.PVP_draw_text("[D.name]' ATTACK fell*sharply!")
						else
							C.pack.draw_give_text(C,"[D.name]' ATTACK fell*sharply!")
							C.battle.PVP_draw_text("Enemy [D.name]' ATTACK fell*sharply!")
				sleep(10)
				C.screen -= C.pack.text_window_text

		scary_face
			name = "SCARY FACE"
			power = 0
			accuracy = 90
			PP = 10
			max_PP = 10
			_type = NORMAL
			desc = "Sharply reduces*the foe' SPEED."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(D.ability == "Clear Body" || D.ability == "White Smoke")
					C.pack.draw_give_text(C,"[D.ability] prevents stat loss!")
					C.battle.PVP_draw_text("[D.ability] prevents stat loss!")
					sleep(10)
					return
				if(!C.battle.accuracy_check(src,A,D))return
				if(D.mist)
					if(D == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [D.name]' protected by MIST.")
						C.battle.PVP_draw_text("[D.name]' protected by MIST.")
					else
						C.pack.draw_give_text(C,"[D.name]' protected by MIST.")
						C.battle.PVP_draw_text("Enemy [D.name]' protected by MIST.")
				else if((D.sub || D.subbroken))
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
				else
					if(D.aglmod == -6)
						C.pack.draw_give_text(C,"It won# have any effect.")
						C.battle.PVP_draw_text("It won# have any effect.")
					else
						D.aglmod = max(D.aglmod-2,-6)
						if(D == C.battle.E)
							C.pack.draw_give_text(C,"Enemy [D.name]' SPEED fell*sharply!")
							C.battle.PVP_draw_text("[D.name]' SPEED fell*sharply!")
						else
							C.pack.draw_give_text(C,"[D.name]' SPEED fell*sharply!")
							C.battle.PVP_draw_text("Enemy [D.name]' SPEED fell*sharply!")
				sleep(10)
				C.screen -= C.pack.text_window_text









		tickle
			name = "TICKLE"
			power = 0
			accuracy = 100
			PP = 20
			max_PP = 20
			_type = NORMAL
			desc = "Lowers ATTACK*and DEFENSE."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(D.ability == "Clear Body" || D.ability == "White Smoke")
					C.pack.draw_give_text(C,"[D.ability] prevents stat loss!")
					C.battle.PVP_draw_text("[D.ability] prevents stat loss!")
					sleep(10)
					return
				if(!C.battle.accuracy_check(src,A,D))return
				if(D.mist)
					if(D == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [D.name]' protected by MIST.")
						C.battle.PVP_draw_text("[D.name]' protected by MIST.")
					else
						C.pack.draw_give_text(C,"[D.name]' protected by MIST.")
						C.battle.PVP_draw_text("Enemy [D.name]' protected by MIST.")
				else if((D.sub || D.subbroken))
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")

				else
					if(D.strmod == -6 && D.defmod == -6)
						C.pack.draw_give_text(C,"It won# have any effect.")
						C.battle.PVP_draw_text("It won# have any effect.")
					else
						if(D.ability != "Hyper Cutter")
							D.strmod = max(D.strmod-1,-6)
						D.defmod = max(D.defmod-1,-6)

						if(D == C.battle.E)
							C.pack.draw_give_text(C,"Enemy [D.name]' ATTACK and DEFENSE*fell!")
							C.battle.PVP_draw_text("[D.name]' ATTACK and DEFENSE*fell!")
						else
							C.pack.draw_give_text(C,"[D.name]' ATTACK and DEFENSE*fell!")
							C.battle.PVP_draw_text("Enemy [D.name]' ATTACK and DEFENSE*fell!")

					sleep(10)
					if(touch_effect(C,A,D) && A.HP <= 0)return 2
				sleep(10)
				C.screen -= C.pack.text_window_text



		imprison
			name = "IMPRISON"
			power = 0
			accuracy = 100
			PP = 15
			max_PP = 15
			_type = PSYCHIC
			desc = "Target can# use*user' moves."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				A.imprison = 1
				C.pack.draw_give_text(C,"[D.name] is imprisoned!")
				C.battle.PVP_draw_text("[D.name] is imprisoned!")
				sleep(10)
				C.screen -= C.pack.text_window_text

		ingrain
			name = "INGRAIN"
			power = 0
			accuracy = 100
			PP = 20
			max_PP = 20
			_type = GRASS
			desc = "Target can# escape*but regains HP."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(A.ingrain)
					C.pack.draw_give_text(C,"But it failed.")
					C.battle.PVP_draw_text("But it failed!")
				else
					A.ingrain = 1

					if(A == C.battle.E)
						C.pack.draw_give_text(C,"[A.name] can# escape now!")
						C.battle.PVP_draw_text("Enemy [A.name] can# escape now!")
					else
						C.pack.draw_give_text(C,"Enemy [A.name] can# escape now!")
						C.battle.PVP_draw_text("[A.name] can# escape now!")

				sleep(10)





		mud_sport
			name = "MUD SPORT"
			power = 0
			accuracy = 100
			PP = 15
			max_PP = 15
			_type = GROUND
			desc = "Lowers electric-*type move power."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				A.muddy = 1
				C.pack.draw_give_text(C,"Electric attacks are now weaker!")
				C.battle.PVP_draw_text("Electric attacks are now weaker!")
				sleep(10)

		water_sport
			name = "WATER SPORT"
			power = 0
			accuracy = 100
			PP = 15
			max_PP = 15
			_type = WATER
			desc = "Lowers fire-type*move power."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				A.wet = 1
				C.pack.draw_give_text(C,"Fire attacks are now weaker!")
				C.battle.PVP_draw_text("Fire attacks are now weaker!")
				sleep(10)

		fake_tears
			name = "FAKE TEARS"
			power = 0
			accuracy = 100
			PP = 25
			max_PP = 25
			_type = DARK
			desc = "Sharply reduces*the foe' SPCL.DEF."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(D.ability == "Clear Body" || D.ability == "White Smoke")
					C.pack.draw_give_text(C,"[D.ability] prevents stat loss!")
					C.battle.PVP_draw_text("[D.ability] prevents stat loss!")
					sleep(10)
					return
				if(!C.battle.accuracy_check(src,A,D))return
				if(D.mist)
					if(D == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [D.name]' protected by MIST.")
						C.battle.PVP_draw_text("[D.name]' protected by MIST.")
					else
						C.pack.draw_give_text(C,"[D.name]' protected by MIST.")
						C.battle.PVP_draw_text("Enemy [D.name]' protected by MIST.")
				else if((D.sub || D.subbroken))
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
				else
					if(D.sdefmod == -6)
						C.pack.draw_give_text(C,"It won# have any effect.")
						C.battle.PVP_draw_text("It won# have any effect.")
					else
						D.defmod = max(D.sdefmod-2,-6)
						if(D == C.battle.E)
							C.pack.draw_give_text(C,"Enemy [D.name]' SPECIAL DEFENSE*fell sharply!")
							C.battle.PVP_draw_text("[D.name]' SPECIAL DEFENSE*fell sharply!")
						else
							C.pack.draw_give_text(C,"[D.name]' SPECIAL DEFENSE*fell sharply!")
							C.battle.PVP_draw_text("Enemy [D.name]' SPECIAL DEFENSE*fell sharply!")
				sleep(10)
				C.screen -= C.pack.text_window_text

		screech
			name = "SCREECH"
			power = 0
			accuracy = 85
			PP = 40
			max_PP = 40
			_type = NORMAL
			desc = "Sharply reduces*the foe' DEFENSE."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(D.ability == "Clear Body" || D.ability == "White Smoke")
					C.pack.draw_give_text(C,"[D.ability] prevents stat loss!")
					C.battle.PVP_draw_text("[D.ability] prevents stat loss!")
					sleep(10)
					return
				if(D.ability == "Soundproof")
					C.pack.draw_give_text(C,"Soundproof prevents the attack!")
					C.battle.PVP_draw_text("Soundproof prevents the attack!")
					sleep(10)
					return
				if(!C.battle.accuracy_check(src,A,D))return
				if(D.mist)
					if(D == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [D.name]' protected by MIST.")
						C.battle.PVP_draw_text("[D.name]' protected by MIST.")
					else
						C.pack.draw_give_text(C,"[D.name]' protected by MIST.")
						C.battle.PVP_draw_text("Enemy [D.name]' protected by MIST.")
				else if((D.sub || D.subbroken))
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
				else
					if(D.defmod == -6)
						C.pack.draw_give_text(C,"It won# have any effect.")
						C.battle.PVP_draw_text("It won# have any effect.")
					else
						D.defmod = max(D.defmod-2,-6)
						if(D == C.battle.E)
							C.pack.draw_give_text(C,"Enemy [D.name]' DEFENSE fell*sharply!")
							C.battle.PVP_draw_text("[D.name]' DEFENSE fell*sharply!")
						else
							C.pack.draw_give_text(C,"[D.name]' DEFENSE fell*sharply!")
							C.battle.PVP_draw_text("Enemy [D.name]' DEFENSE fell*sharply!")
				sleep(10)
				C.screen -= C.pack.text_window_text
		metal_sound
			name = "METAL SOUND"
			power = 0
			accuracy = 85
			PP = 40
			max_PP = 40
			_type = STEEL
			desc = "Sharply reduces*the foe' SPCL.DEF."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(D.ability == "Clear Body" || D.ability == "White Smoke")
					C.pack.draw_give_text(C,"[D.ability] prevents stat loss!")
					C.battle.PVP_draw_text("[D.ability] prevents stat loss!")
					sleep(10)
					return
				if(D.ability == "Soundproof")
					C.pack.draw_give_text(C,"Soundproof prevents the attack!")
					C.battle.PVP_draw_text("Soundproof prevents the attack!")
					sleep(10)
					return
				if(!C.battle.accuracy_check(src,A,D))return
				if(D.mist)
					if(D == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [D.name]' protected by MIST.")
						C.battle.PVP_draw_text("[D.name]' protected by MIST.")
					else
						C.pack.draw_give_text(C,"[D.name]' protected by MIST.")
						C.battle.PVP_draw_text("Enemy [D.name]' protected by MIST.")
				else if((D.sub || D.subbroken))
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
				else
					if(D.sdefmod == -6)
						C.pack.draw_give_text(C,"It won# have any effect.")
						C.battle.PVP_draw_text("It won# have any effect.")
					else
						D.sdefmod = max(D.sdefmod-2,-6)
						if(D == C.battle.E)
							C.pack.draw_give_text(C,"Enemy [D.name]' SPECIAL DEFENSE*fell sharply!")
							C.battle.PVP_draw_text("[D.name]' SPECIAL DEFENSE*fell sharply!")
						else
							C.pack.draw_give_text(C,"[D.name]' SPECIAL DEFENSE*fell sharply!")
							C.battle.PVP_draw_text("Enemy [D.name]' SPECIAL DEFENSE*fell sharply!")
				sleep(10)
				C.screen -= C.pack.text_window_text

		iron_defense
			name = "IRON DEFENSE"
			power = 0
			accuracy = 100
			PP = 15
			max_PP = 15
			_type = NORMAL
			desc = "Sharply raises*user' DEFENSE."
			snatchable = 1
			effect(client/C,mob/pokemon/A,mob/pokemon/D,snatch)
				if(!snatch)
					if(..())return
				if(!snatch)PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting && !snatch)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(!snatch)
					if(A == C.battle.E )
						if(C.battle.first == A && C.battle.pmove.name == "SNATCH")
							return
					else
						if(C.battle.first == A && C.battle.emove.name == "SNATCH")
							return
				if(A.defmod == 6 || (A.def*stat_mod["[A.defmod]"] >= 999))
					C.pack.draw_give_text(C,"It won# have any effect.")
					C.battle.PVP_draw_text("It won# have any effect.")
				else
					A.defmod = min(A.defmod+2,6)
					if(A == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [A.name]' DEFENSE sharply*rose!")
						C.battle.PVP_draw_text("[A.name]' DEFENSE sharply*rose!")
					else
						C.pack.draw_give_text(C,"[A.name]' DEFENSE sharply*rose!")
						C.battle.PVP_draw_text("Enemy [A.name]' DEFENSE sharply*rose!")
				sleep(10)
				C.screen -= C.pack.text_window_text

		tail_glow
			name = "TAIL GLOW"
			_type = BUG
			power = 0
			accuracy = 100
			PP = 20
			max_PP = 20
			desc = "Raises the SPCL.*ATK rating."
			snatchable = 1
			effect(client/C,mob/pokemon/A,mob/pokemon/D,snatch)
				if(!snatch)
					if(..())return
				if(!snatch)PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting && !snatch)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(!snatch)
					if(A == C.battle.E )
						if(C.battle.first == A && C.battle.pmove.name == "SNATCH")
							return
					else
						if(C.battle.first == A && C.battle.emove.name == "SNATCH")
							return
				if(A.satkmod == 6 || (A.satk*stat_mod["[A.satkmod]"] >= 999))
					C.pack.draw_give_text(C,"It won# have any effect.")
					C.battle.PVP_draw_text("It won# have any effect.")
				else
					A.defmod = min(A.defmod+2,6)
					if(A == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [A.name]' SPECIAL ATTACK*sharply rose!")
						C.battle.PVP_draw_text("[A.name]' SPECIAL ATTACK*sharply rose!")
					else
						C.pack.draw_give_text(C,"[A.name]' SPECIAL ATTACK*sharply rose!")
						C.battle.PVP_draw_text("Enemy [A.name]' SPECIAL ATTACK*sharply rose!")
				sleep(10)
				C.screen -= C.pack.text_window_text

		sharpen
			name = "SHARPEN"
			power = 0
			accuracy = 100
			PP = 30
			max_PP = 30
			_type = NORMAL
			desc = "A move that raises*the user' ATTACK."
			snatchable = 1
			effect(client/C,mob/pokemon/A,mob/pokemon/D,snatch)
				if(!snatch)
					if(..())return
				if(!snatch)PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting && !snatch)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(!snatch)
					if(A == C.battle.E )
						if(C.battle.first == A && C.battle.pmove.name == "SNATCH")
							return
					else
						if(C.battle.first == A && C.battle.emove.name == "SNATCH")
							return
				if(A.strmod == 6 || (A.atk*stat_mod["[A.strmod]"] >= 999))
					C.pack.draw_give_text(C,"It won# have any effect.")
					C.battle.PVP_draw_text("It won# have any effect.")
				else
					A.strmod = min(A.strmod+1,6)
					if(A == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [A.name]' ATTACK rose.")
						C.battle.PVP_draw_text("[A.name]' ATTACK rose.")
					else
						C.pack.draw_give_text(C,"[A.name]' ATTACK rose.")
						C.battle.PVP_draw_text("Enemy [A.name]' ATTACK rose.")
				sleep(10)
				C.screen -= C.pack.text_window_text

		sing
			name = "SING"
			power = 0
			accuracy = 55
			PP = 15
			max_PP = 15
			_type = NORMAL
			desc = "May cause the foe*to fall asleep."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(D.ability == "Soundproof")
					C.pack.draw_give_text(C,"Soundproof prevents the attack!")
					C.battle.PVP_draw_text("Soundproof prevents the attack!")
					sleep(10)
					return
				if(!C.battle.accuracy_check(src,A,D))return
				//dmg mod checks for STAB and crit
				var/obj/attack/last = (D == C.battle.E)?(C.battle.lastemove):(C.battle.lastpmove)
				if(D == C.battle.first && istype(last,/obj/attack/magic_coat))
					C.pack.draw_give_text(C,"MAGIC COAT reflects the attack!")
					C.battle.PVP_draw_text("MAGIC COAT reflects the attack!")
					sleep(5)
					Sleep(C,A)
				else
					var/uproar = 0
					if(D == C.battle.E)
						if(C.battle.emove.name == "UPROAR" && C.battle.emove.turn_counter)
							uproar = 1
					else
						if(C.battle.pmove.name == "UPROAR" && C.battle.pmove.turn_counter)
							uproar = 1
					Sleep(C,D,uproar)

				sleep(10)
				C.screen -= C.pack.text_window_text

		sketch
			name = "SKETCH"
			power = 0
			accuracy = 100
			PP = 1
			max_PP = 1
			_type = NORMAL
			desc = "Copies the foe'*move permanently."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return

				var/obj/attack/nmove
				if(A == C.battle.E)
					if(!C.battle.lastpmove)
						C.pack.draw_give_text(C,"But it failed!")
						C.battle.PVP_draw_text("But it failed!")
					else
						nmove = new C.battle.lastpmove.type
						C.pack.draw_give_text(C,"Enemy [A.name] copied*[nmove.name].")
						C.battle.PVP_draw_text("[A.name] copied*[nmove.name].")
						sleep(10)
				else
					if(!C.battle.lastemove)
						C.pack.draw_give_text(C,"But it failed!")
						C.battle.PVP_draw_text("But it failed!")
					else
						nmove = new C.battle.lastemove.type
						C.pack.draw_give_text(C,"[A.name] copied*[nmove.name].")
						C.battle.PVP_draw_text("Enemy [A.name] copied*[nmove.name].")
						sleep(10)
				if(nmove)
					var/pos = A.moves.Find(src)
					A.moves.Insert(pos,nmove)
					A.moves.Cut(pos+1,pos+2)
					src = null
					del src


		sleep_powder
			name = "SLEEP POWDER"
			power = 0
			accuracy = 75
			PP = 15
			max_PP = 15
			_type = GRASS
			desc = "May cause the foe*to fall asleep."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(!C.battle.accuracy_check(src,A,D))return
				//dmg mod checks for STAB and crit
				var/obj/attack/last = (D == C.battle.E)?(C.battle.lastemove):(C.battle.lastpmove)
				if(D == C.battle.first && istype(last,/obj/attack/magic_coat))
					C.pack.draw_give_text(C,"MAGIC COAT reflects the attack!")
					C.battle.PVP_draw_text("MAGIC COAT reflects the attack!")
					sleep(5)
					Sleep(C,A)
				else
					var/uproar = 0
					if(D == C.battle.E)
						if(C.battle.emove.name == "UPROAR" && C.battle.emove.turn_counter)
							uproar = 1
					else
						if(C.battle.pmove.name == "UPROAR" && C.battle.pmove.turn_counter)
							uproar = 1
					Sleep(C,D,uproar)

				sleep(10)
				C.screen -= C.pack.text_window_text

		sleep_talk
			name = "SLEEP TALK"
			power = 0
			accuracy = 100
			PP = 10
			max_PP = 10
			_type = NORMAL
			desc = "Randomly attacks*while asleep."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				var/obj/attack/At = pick((A.moves-src))
				var/flinch
				if((A.status&SLEEP) && At)
					flinch = At.effect(C,A,D)
				else
					C.pack.draw_give_text(C,"But it failed.")
					C.battle.PVP_draw_text("But it failed!")

				sleep(10)
				return flinch



		smokescreen
			name = "SMOKESCREEN"
			power = 0
			accuracy = 100
			PP = 20
			max_PP = 20
			_type = NORMAL
			desc = "Lowers the foe'*accuracy."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(D.ability == "Keen Eye")
					C.pack.draw_give_text(C,"Keen Eye prevents accuracy loss!")
					C.battle.PVP_draw_text("Keen Eye prevents accuracy loss!")
					sleep(10)
					return
				if(!C.battle.accuracy_check(src,A,D))return
				if(D.mist)
					if(D == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [D.name]' protected by MIST.")
						C.battle.PVP_draw_text("[D.name]' protected by MIST.")
					else
						C.pack.draw_give_text(C,"[D.name]' protected by MIST.")
						C.battle.PVP_draw_text("Enemy [D.name]' protected by MIST.")
				else if((D.sub || D.subbroken) || D.sleuth)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
				else
					if(D.amod == -6)
						C.pack.draw_give_text(C,"It won# have any effect.")
						C.battle.PVP_draw_text("It won# have any effect.")
					else
						D.amod = max(D.amod-1,-6)
						if(D == C.battle.E)
							C.pack.draw_give_text(C,"Enemy [D.name]' ACCURACY fell.")
							C.battle.PVP_draw_text("[D.name]' ACCURACY fell.")
						else
							C.pack.draw_give_text(C,"[D.name]' ACCURACY fell.")
							C.battle.PVP_draw_text("Enemy [D.name]' ACCURACY fell.")
				sleep(10)
				C.screen -= C.pack.text_window_text

		softboiled
			name = "SOFTBOILED"
			power = 0
			accuracy = 100
			PP = 10
			max_PP = 10
			_type = NORMAL
			desc = "Restores HP by 1/2*the user' max HP."
			snatchable = 1
			effect(client/C,mob/pokemon/A,mob/pokemon/D,snatch)
				if(!snatch)
					if(..())return
				if(!snatch)PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting && !snatch)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(!snatch)
					if(A == C.battle.E )
						if(C.battle.first == A && C.battle.pmove.name == "SNATCH")
							return
					else
						if(C.battle.first == A && C.battle.emove.name == "SNATCH")
							return
				var/hpdif = A.MAX_HP - A.HP
				if(hpdif == 511 || hpdif == 255 || hpdif == 0)
					C.pack.draw_give_text(C,"But it failed.")
					C.battle.PVP_draw_text("But it failed!")
				else
					A.HP = min(A.HP+round(0.5*A.MAX_HP),A.MAX_HP)

					if(A == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [A.name] recovered HP.")
						C.battle.PVP_draw_text("[A.name] recovered HP.")
					else
						C.pack.draw_give_text(C,"[A.name] recovered HP.")
						C.battle.PVP_draw_text("Enemy [A.name] recovered HP.")
					C.battle.draw_hp(A)
					C.battle.PVP_draw_hp(A)

				sleep(10)
				C.screen -= C.pack.text_window_text

		sonic_boom
			name = "SONICBOOM"
			an_attack = 1
			power = 0
			accuracy = 90
			PP = 20
			max_PP = 20
			_type = NORMAL
			desc = "Always inflicts*20HP damage."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = C.battle.type_matchup(src,D,A)
				if(!M)return
				if(!C.battle.accuracy_check(src,A,D))return
				var/dmg = 20
				//Do damage
				C.battle.do_damage(A,D,dmg,SING,0,0,1,0)


				sleep(10)
				C.screen -= C.pack.text_window_text

		spiderweb
			name = "SPIDER WEB"
			power = 0
			accuracy = 100
			PP = 10
			max_PP = 10
			_type = BUG
			desc = "Prevents fleeing*or switching."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(A.meanlook)
					C.pack.draw_give_text(C,"But it failed.")
					C.battle.PVP_draw_text("But it failed!")
				else
					A.meanlook = 1

					if(A == C.battle.E)
						C.pack.draw_give_text(C,"[D.name] can# escape now!")
						C.battle.PVP_draw_text("Enemy [D.name] can# escape now!")
					else
						C.pack.draw_give_text(C,"Enemy [D.name] can# escape now!")
						C.battle.PVP_draw_text("[D.name] can# escape now!")

				sleep(10)

		spite
			name = "SPITE"
			power = 0
			accuracy = 100
			PP = 10
			max_PP = 10
			_type = GHOST
			desc = "Cuts the PP of the*foe' last move."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(A == C.battle.E)
					if(!C.battle.lastpmove)
						C.pack.draw_give_text(C,"It didn# affect [D.name].")
						C.battle.PVP_draw_text("It didn# affect Enemy [D.name].")
					else
						var/amt = rand(2,5)
						C.battle.lastpmove.PP = max(C.battle.lastpmove.PP-amt,0)
						C.pack.draw_give_text(C,"[C.battle.lastpmove.name]' PP fell by [amt]!")
						C.battle.PVP_draw_text("[C.battle.lastpmove.name]' PP fell by [amt]!")
				else
					if(!C.battle.lastemove)
						C.pack.draw_give_text(C,"It didn# affect Enemy [D.name].")
						C.battle.PVP_draw_text("It didn# affect [D.name].")
					else
						var/amt = rand(2,5)
						C.battle.lastemove.PP = max(C.battle.lastemove.PP-amt,0)
						C.pack.draw_give_text(C,"[C.battle.lastemove.name]' PP fell by [amt]!")
						C.battle.PVP_draw_text("[C.battle.lastemove.name]' PP fell by [amt]!")

				sleep(10)

		splash
			name = "SPLASH"
			power = 0
			accuracy = 100
			PP = 40
			max_PP = 40
			_type = NORMAL
			desc = "Has no effect*whatsoever."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				C.pack.draw_give_text(C,"But nothing happened.")
				C.battle.PVP_draw_text("But nothing happened.")
				sleep(10)

		spore
			name = "SPORE"
			power = 0
			accuracy = 100
			PP = 15
			max_PP = 15
			_type = GRASS
			desc = "A move that*induces sleep."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(!C.battle.accuracy_check(src,A,D))return
				//dmg mod checks for STAB and crit
				var/obj/attack/last = (D == C.battle.E)?(C.battle.lastemove):(C.battle.lastpmove)
				if(D == C.battle.first && istype(last,/obj/attack/magic_coat))
					C.pack.draw_give_text(C,"MAGIC COAT reflects the attack!")
					C.battle.PVP_draw_text("MAGIC COAT reflects the attack!")
					sleep(5)
					Sleep(C,A)
				else
					var/uproar = 0
					if(D == C.battle.E)
						if(C.battle.emove.name == "UPROAR" && C.battle.emove.turn_counter)
							uproar = 1
					else
						if(C.battle.pmove.name == "UPROAR" && C.battle.pmove.turn_counter)
							uproar = 1
					Sleep(C,D,uproar)

				sleep(10)
				C.screen -= C.pack.text_window_text


		string_shot
			name = "STRING SHOT"
			power = 0
			accuracy = 95
			PP = 40
			max_PP = 40
			_type = BUG
			desc = "A move that lowers*the foe' SPEED."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(D.ability == "Clear Body" || D.ability == "White Smoke")
					C.pack.draw_give_text(C,"[D.ability] prevents stat loss!")
					C.battle.PVP_draw_text("[D.ability] prevents stat loss!")
					sleep(10)
					return
				if(!C.battle.accuracy_check(src,A,D))return
				if(D.mist)
					if(D == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [D.name]' protected by MIST.")
						C.battle.PVP_draw_text("[D.name]' protected by MIST.")
					else
						C.pack.draw_give_text(C,"[D.name]' protected by MIST.")
						C.battle.PVP_draw_text("Enemy [D.name]' protected by MIST.")
				else if((D.sub || D.subbroken))
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
				else
					if(D.aglmod == -6)
						C.pack.draw_give_text(C,"It won# have any effect.")
						C.battle.PVP_draw_text("It won# have any effect.")
					else
						D.aglmod = max(D.aglmod-1,-6)
						if(D == C.battle.E)
							C.pack.draw_give_text(C,"Enemy [D.name]' SPEED fell.")
							C.battle.PVP_draw_text("[D.name]' SPEED fell")
						else
							C.pack.draw_give_text(C,"[D.name]' SPEED fell")
							C.battle.PVP_draw_text("Enemy [D.name]' SPEED fell")
				sleep(10)
				C.screen -= C.pack.text_window_text

		struggle
			name = "STRUGGLE"
			power = 50 //Not sure...
			accuracy = 100
			PP = 0
			max_PP = 0
			_type = NORMAL
			desc = "Used only if all*PP are exhausted."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				recoil(C,A,dmg[1])
				C.screen -= C.pack.text_window_text

		stun_spore
			name = "STUN SPORE"
			power = 0
			accuracy = 75
			PP = 30
			max_PP = 30
			_type = GRASS
			desc = "A move that may*paralyze the foe."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(!C.battle.accuracy_check(src,A,D))return
				//dmg mod checks for STAB and crit
				var/obj/attack/last = (D == C.battle.E)?(C.battle.lastemove):(C.battle.lastpmove)
				if(D == C.battle.first && istype(last,/obj/attack/magic_coat))
					C.pack.draw_give_text(C,"MAGIC COAT reflects the attack!")
					C.battle.PVP_draw_text("MAGIC COAT reflects the attack!")
					sleep(5)
					paralyze(C,A)
				else
					paralyze(C,D)

				sleep(10)
				C.screen -= C.pack.text_window_text

		//Substittue won't work when you're HP drops too low
		//Aha! Need HP > 1/4*MAX_HP
		substitute
			name = "SUBSTITUTE"
			power = 0
			accuracy = 100
			PP = 10
			max_PP = 10
			_type = NORMAL
			desc = "Makes a decoy with*1/4 user' max HP."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(A.sub)
					C.pack.draw_give_text(C,"But it failed.")
					C.battle.PVP_draw_text("But it failed!")
				else if(A.HP <= 0.25*A.MAX_HP)
					C.pack.draw_give_text(C,"But it failed.")
					C.battle.PVP_draw_text("But it failed!")
				else
					A.sub = new
					A.sub.type1 = A.type1
					A.sub.type2 = A.type2
					A.sub.HP = round(0.25*A.MAX_HP)
					A.HP -= A.sub.HP
					A.sub.def = A.def
					A.sub.sdef = A.sdef
					A.sub.defmod = A.defmod
					A.sub.sdefmod = A.sdefmod

					if(A == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [A.name] made a substitute!")
						C.battle.PVP_draw_text("[A.name]made a substitute!")
					else
						C.pack.draw_give_text(C,"[A.name] made a substitute!")
						C.battle.PVP_draw_text("Enemy [A.name] made a substitute!")
					C.battle.draw_hp(A)
					C.battle.PVP_draw_hp(A)
				sleep(10)


		sunny_day
			name = "SUNNY DAY"
			power = 0
			accuracy = 90
			PP = 5
			max_PP = 5
			_type = FIRE
			desc = "Boosts fire-type*moves for 5 turns."
			tmnumber = 11
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return

				C.battle.sunny = 5
				C.battle.rainy = 0
				C.battle.sandstorm = 0
				C.battle.hail = 0
				C.pack.draw_give_text(C,"The sunlight got bright!")
				C.battle.PVP_draw_text("The sunlight got bright!")
				sleep(10)
				if(C.battle.E.pname == "CASTFORM" && C.battle.E.type1 != FIRE)
					C.battle.E.type1 = FIRE
					C.pack.draw_give_text(C,"Enemy CASTFORM' type is now FIRE!")
					C.battle.PVP_draw_text("CASTFORM' type is now FIRE!")
					C.battle.draw_enemy_pic()
					if(C.battle.pvp)C.battle.pvp.battle.draw_player_pic()
					sleep(10)

				if(C.battle.P.pname == "CASTFORM" && C.battle.P.type1 != FIRE)
					C.battle.P.type1 = FIRE
					C.pack.draw_give_text(C,"CASTFORM' type is now FIRE!")
					C.battle.PVP_draw_text("Enemy CASTFORM' type is now FIRE!")
					if(C.battle.pvp)C.battle.pvp.battle.draw_enemy_pic()
					C.battle.draw_player_pic()
					sleep(10)

				C.screen -= C.pack.text_window_text

		super_fang
			name = "SUPER FANG"
			an_attack = 1
			power = 0
			accuracy = 90
			PP = 10
			max_PP = 10
			_type = NORMAL
			desc = "Cuts the foe' HP*by 1/2."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				var/M = C.battle.type_matchup(src,D,A)
				if(!M)return
				if(!C.battle.accuracy_check(src,A,D))return
				//Do damage
				var/dmg = max(round(D.HP/2),1)
				C.battle.do_damage(A,D,dmg,SING,0,0,1,0)

				sleep(10)
				C.screen -= C.pack.text_window_text

		supersonic
			name = "SUPERSONIC"
			power = 0
			accuracy = 55
			PP = 20
			max_PP = 20
			_type = NORMAL
			desc = "Sound waves that*cause confusion."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(D.ability == "Soundproof")
					C.pack.draw_give_text(C,"Soundproof prevents the attack!")
					C.battle.PVP_draw_text("Soundproof prevents the attack!")
					sleep(10)
					return
				if(!C.battle.accuracy_check(src,A,D))return
				//dmg mod checks for STAB and crit
				var/obj/attack/last = (D == C.battle.E)?(C.battle.lastemove):(C.battle.lastpmove)
				if(D == C.battle.first && istype(last,/obj/attack/magic_coat))
					C.pack.draw_give_text(C,"MAGIC COAT reflects the attack!")
					C.battle.PVP_draw_text("MAGIC COAT reflects the attack!")
					sleep(5)
					confuse(C,A)
				else
					confuse(C,D)

				sleep(10)
				C.screen -= C.pack.text_window_text

		flatter
			name = "FLATTER"
			power = 0
			accuracy = 100
			PP = 15
			max_PP = 15
			_type = DARK
			desc = "Causes confusion*+ raises SPCL.ATK."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(!C.battle.accuracy_check(src,A,D))return
				if(usage == 3)
					C.pack.draw_give_text(C,"It won# have any effect.")
					C.battle.PVP_draw_text("It won# have any effect.")
				else
					//dmg mod checks for STAB and crit
					var/obj/attack/last = (D == C.battle.E)?(C.battle.lastemove):(C.battle.lastpmove)
					if(D == C.battle.first && istype(last,/obj/attack/magic_coat))

						C.pack.draw_give_text(C,"MAGIC COAT reflects the attack!")
						C.battle.PVP_draw_text("MAGIC COAT reflects the attack!")
						sleep(5)
						if(!(A.sstatus&CONF) && !(A.sub || A.subbroken) && A.ability != "Own Tempo" && !safe(C,A))
							do_effect(C,A,"conf")

						A.satkmod = min(A.satkmod+2,6)
						sleep(10)
						if(D == C.battle.E)
							C.pack.draw_give_text(C,"Enemy [A.name]' SPECIAL ATTACK*sharply rose!")
							C.battle.PVP_draw_text("[A.name]' SPECIAL ATTACK*sharply rose!")
						else
							C.pack.draw_give_text(C,"[A.name]' SPECIAL ATTACK*sharply rose!")
							C.battle.PVP_draw_text("Enemy [A.name]' SPECIAL ATTACK*sharply rose!")

					else
						if(!(D.sstatus&CONF) && !(D.sub || D.subbroken) && D.ability != "Own Tempo" && !safe(C,D))
							do_effect(C,D,"conf")
						usage++
						D.satkmod = min(D.satkmod+2,6)
						sleep(10)
						if(D == C.battle.E)
							C.pack.draw_give_text(C,"Enemy [D.name]' SPECIAL ATTACK*sharply rose!")
							C.battle.PVP_draw_text("[D.name]' SPECIAL ATTACK*sharply rose!")
						else
							C.pack.draw_give_text(C,"[D.name]' SPECIAL ATTACK*sharply rose!")
							C.battle.PVP_draw_text("Enemy [D.name]' SPECIAL ATTACK*sharply rose!")


					sleep(10)
					C.screen -= C.pack.text_window_text

		swagger
			name = "SWAGGER"
			power = 0
			accuracy = 90
			PP = 15
			max_PP = 15
			_type = NORMAL
			desc = "Causes confusion*and raises ATTACK."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(!C.battle.accuracy_check(src,A,D))return
				if(usage == 3)
					C.pack.draw_give_text(C,"It won# have any effect.")
					C.battle.PVP_draw_text("It won# have any effect.")
				else
					//dmg mod checks for STAB and crit
					var/obj/attack/last = (D == C.battle.E)?(C.battle.lastemove):(C.battle.lastpmove)
					if(D == C.battle.first && istype(last,/obj/attack/magic_coat))

						C.pack.draw_give_text(C,"MAGIC COAT reflects the attack!")
						C.battle.PVP_draw_text("MAGIC COAT reflects the attack!")
						sleep(5)
						if(!(A.sstatus&CONF) && !(A.sub || A.subbroken) && A.ability != "Own Tempo" && !safe(C,A))
							//Turn on confusion bit
							do_effect(C,A,"conf")

						A.strmod = min(A.strmod+2,6)
						sleep(10)
						if(D == C.battle.E)
							C.pack.draw_give_text(C,"Enemy [A.name]' ATTACK sharply*rose!")
							C.battle.PVP_draw_text("[A.name]' ATTACK sharply*rose!")
						else
							C.pack.draw_give_text(C,"[A.name]' ATTACK sharply*rose!")
							C.battle.PVP_draw_text("Enemy [A.name]' ATTACK sharply*rose!")

					else
						if(!(D.sstatus&CONF) && !(D.sub || D.subbroken) && D.ability != "Own Tempo" && !safe(C,D))
							do_effect(C,D,"conf")
						usage++
						D.strmod = min(D.strmod+2,6)
						sleep(10)
						if(D == C.battle.E)
							C.pack.draw_give_text(C,"Enemy [D.name]' ATTACK sharply*rose!")
							C.battle.PVP_draw_text("[D.name]' ATTACK sharply*rose!")
						else
							C.pack.draw_give_text(C,"[D.name]' ATTACK sharply*rose!")
							C.battle.PVP_draw_text("Enemy [D.name]' ATTACK sharply*rose!")

					sleep(10)
					C.screen -= C.pack.text_window_text

		sweet_kiss
			name = "SWEET KISS"
			power = 0
			accuracy = 75
			PP = 10
			max_PP = 10
			_type = NORMAL
			desc = "A move that causes*confusion."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(!C.battle.accuracy_check(src,A,D))return
				//dmg mod checks for STAB and crit
				var/obj/attack/last = (D == C.battle.E)?(C.battle.lastemove):(C.battle.lastpmove)
				if(D == C.battle.first && istype(last,/obj/attack/magic_coat))
					C.pack.draw_give_text(C,"MAGIC COAT reflects the attack!")
					C.battle.PVP_draw_text("MAGIC COAT reflects the attack!")
					sleep(5)
					confuse(C,A)
				else
					confuse(C,D)

				sleep(10)
				C.screen -= C.pack.text_window_text

		sweet_scent
			name = "SWEET SCENT"
			power = 0
			accuracy = 100
			PP = 20
			max_PP = 20
			_type = NORMAL
			desc = "Reduces the foe'*evasiveness."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(!C.battle.accuracy_check(src,A,D))return
				if(D.mist)
					if(D == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [D.name]' protected by MIST.")
						C.battle.PVP_draw_text("[D.name]' protected by MIST.")
					else
						C.pack.draw_give_text(C,"[D.name]' protected by MIST.")
						C.battle.PVP_draw_text("Enemy [D.name]' protected by MIST.")
				else if((D.sub || D.subbroken))
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
				else
					if(D.emod == 0)
						C.pack.draw_give_text(C,"It won# have any effect.")
						C.battle.PVP_draw_text("It won# have any effect.")
					else
						D.emod = max(D.emod-1,0)
						if(D == C.battle.E)
							C.pack.draw_give_text(C,"Enemy [D.name]' less evasive.")
							C.battle.PVP_draw_text("[D.name]' less evasive.")
						else
							C.pack.draw_give_text(C,"[D.name]' less evasive.")
							C.battle.PVP_draw_text("Enemy [D.name]' less evasive.")
				sleep(10)
				C.screen -= C.pack.text_window_text

		swords_dance
			name = "SWORDS DANCE"
			power = 0
			accuracy = 100
			PP = 30
			max_PP = 30
			_type = NORMAL
			desc = "A dance that in-*creases ATTACK."
			snatchable = 1
			effect(client/C,mob/pokemon/A,mob/pokemon/D,snatch)
				if(!snatch)
					if(..())return
				if(!snatch)PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting && !snatch)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(!snatch)
					if(A == C.battle.E )
						if(C.battle.first == A && C.battle.pmove.name == "SNATCH")
							return
					else
						if(C.battle.first == A && C.battle.emove.name == "SNATCH")
							return
				if(A.strmod == 6 || (A.atk*stat_mod["[A.strmod]"] >= 999))
					C.pack.draw_give_text(C,"It won# have any effect.")
					C.battle.PVP_draw_text("It won# have any effect.")
				else
					A.strmod = min(A.strmod+2,6)
					if(A == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [A.name]' ATTACK sharply*rose!")
						C.battle.PVP_draw_text("[A.name]' ATTACK sharply*rose!")
					else
						C.pack.draw_give_text(C,"[A.name]' ATTACK sharply*rose!")
						C.battle.PVP_draw_text("Enemy [A.name]' ATTACK sharply*rose!")
				sleep(10)
				C.screen -= C.pack.text_window_text



		synthesis
			name = "SYNTHESIS"
			power = 0
			accuracy = 100
			PP = 5
			max_PP = 5
			_type = GRASS
			desc = "Restores HP*(varies by time)."
			snatchable = 1
			effect(client/C,mob/pokemon/A,mob/pokemon/D,snatch)
				if(!snatch)
					if(..())return
				if(!snatch)PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting && !snatch)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(!snatch)
					if(A == C.battle.E )
						if(C.battle.first == A && C.battle.pmove.name == "SNATCH")
							return
					else
						if(C.battle.first == A && C.battle.emove.name == "SNATCH")
							return
				var/fact = 0.25
				if(A.ability != "Air Lock" && D.ability != "Air Lock" && A.ability != "Cloud Nine" && D.ability != "Cloud Nine")
					if(C.battle.sunny)fact = 0.5
				A.HP = min(A.HP + round(fact*A.MAX_HP),A.MAX_HP)
				if(A == C.battle.E)
					C.pack.draw_give_text(C,"Enemy [A.name] recovered.")
					C.battle.PVP_draw_text("[A.name] recovered.")
				else
					C.pack.draw_give_text(C,"[A.name] recovered.")
					C.battle.PVP_draw_text("Enemy [A.name] recovered.")
				C.battle.draw_hp(A)
				C.battle.PVP_draw_hp(A)
				sleep(10)

		tail_whip
			name = "TAIL WHIP"
			power = 0
			accuracy = 100
			PP = 30
			max_PP = 30
			_type = NORMAL
			desc = "Lowers the foe'*DEFENSE."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(D.ability == "Clear Body" || D.ability == "White Smoke")
					C.pack.draw_give_text(C,"[D.ability] prevents stat loss!")
					C.battle.PVP_draw_text("[D.ability] prevents stat loss!")
					sleep(10)
					return
				if(!C.battle.accuracy_check(src,A,D))return
				if(D.mist)
					if(D == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [D.name]' protected by MIST.")
						C.battle.PVP_draw_text("[D.name]' protected by MIST.")
					else
						C.pack.draw_give_text(C,"[D.name]' protected by MIST.")
						C.battle.PVP_draw_text("Enemy [D.name]' protected by MIST.")
				else if((D.sub || D.subbroken))
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
				else
					if(D.defmod == -6)
						C.pack.draw_give_text(C,"It won# have any effect.")
						C.battle.PVP_draw_text("It won# have any effect.")
					else
						D.defmod = max(D.defmod-1,-6)
						if(D == C.battle.E)
							C.pack.draw_give_text(C,"Enemy [D.name]' DEFENSE fell.")
							C.battle.PVP_draw_text("[D.name]' DEFENSE fell.")
						else
							C.pack.draw_give_text(C,"[D.name]' DEFENSE fell.")
							C.battle.PVP_draw_text("Enemy [D.name]' DEFENSE fell.")
				sleep(10)
				C.screen -= C.pack.text_window_text

		teleport
			name = "TELEPORT"
			power = 0
			accuracy = 100
			PP = 20
			max_PP = 20
			_type = PSYCHIC
			desc = "A move for fleeing*from battle."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(A == C.battle.E && !A.id)
					//Run
					C.battle.end_battle()

				else if(A == C.battle.P && !D.id)
					C.battle.end_battle()

				else
					C.pack.draw_give_text(C,"But it failed.")
					C.battle.PVP_draw_text("But it failed!")

				sleep(10)
				C.screen -= C.pack.text_window_text


		transform
			name = "TRANSFORM"
			power = 0
			accuracy = 100
			PP = 10
			max_PP = 10
			_type = NORMAL
			desc = "The user assumes*the foe' guise."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				//If D is transformed, it's just us again
				if(A.transformed || D.transformed)
					C.pack.draw_give_text(C,"It won# have any effect.")
					C.battle.PVP_draw_text("It won# have any effect.")
					sleep(10)
					return

				A.transformed = 1
				//Store original stats
				A.istr = A.atk
				A.idef = A.def
				A.ispd = A.speed
				A.isatk = A.satk
				A.isdef = A.sdef
				A.itype = A.type1

				//Transfer over stats and modifiers
				A.atk = D.atk
				A.def = D.def
				A.speed = D.speed
				A.satk = D.satk
				A.sdef = D.sdef
				A.type1 = D.type1
				A.type2 = D.type2
				A.strmod = D.strmod
				A.aglmod = D.aglmod
				A.defmod = D.defmod
				A.satkmod = D.satkmod
				A.sdefmod = D.sdefmod
				A.emod = D.emod
				A.amod = D.amod
				A.ability = D.ability
				src = null
				//Move transfer
				A.imoves = A.moves.Copy()
				A.moves.Cut()
				//A.moves = //D.moves.Copy()
				for(var/obj/attack/At in D.moves)
					var/obj/attack/P = new At.type
					P.PP = 5
					A.moves += P

				if(A == C.battle.E)
					A.ioff = A.pic_offset
					A.iicon = A.pic_icon
					A.pic_offset = D.pic_offset
					A.pic_icon = D.pic_icon
					C.battle.draw_enemy_pic()
					if(C.battle.pvp)C.battle.pvp.battle.draw_player_pic()
					C.pack.draw_give_text(C,"Enemy [A.name] transformed!")
					C.battle.PVP_draw_text("[A.name] transformed!")
				else
					A.ioff = A.boff
					A.iicon = A.bicon
					A.boff = D.boff
					A.bicon = D.bicon
					C.screen -= C.battle.ppic
					C.battle.draw_player_pic()
					if(C.battle.pvp)C.battle.pvp.battle.draw_enemy_pic()
					C.pack.draw_give_text(C,"[A.name] transformed!")
					C.battle.PVP_draw_text("Enemy [A.name] transformed!")

				sleep(10)



		whirlwind
			name = "WHIRLWIND"
			power = 0
			accuracy = 85
			PP = 20
			max_PP = 20
			_type = NORMAL
			desc = "Blows away the foe*to end battle."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(D.ability == "Suction Cups")
					C.pack.draw_give_text(C,"Suction Cups prevents a switch!")
					C.battle.PVP_draw_text("Suction Cups prevents a switch!")
					sleep(10)
					return
				if(!C.battle.accuracy_check(src,A,D))return
				//Bleh, this is very confusing. Heh.
				if(A == C.battle.E)
					//Force a switch or nothing if only one pokemon
					if(!A.id)
						C.battle.end_battle()
					else
						var/mob/pokemon/new_P
						for(var/mob/pokemon/Pok in C.battle.owner.pokemon)
							if(Pok == C.battle.P)continue
							if(Pok.HP > 0)
								new_P = Pok
								break
						if(!new_P)
							C.pack.draw_give_text(C,"But it failed!")
							C.battle.PVP_draw_text("But it failed!")
						else
							C.battle.reset_stats(C.battle.P)
							C.battle.P = new_P
							C.battle.draw_player_pic()
							C.battle.draw_level(C.battle.P)
							C.battle.draw_hp(C.battle.P)
							C.battle.draw_exp_bar()
							C.battle.draw_player_name()
							if(C.battle.pvp)
								C.battle.pvp.battle.E = new_P
								C.battle.pvp.battle.draw_enemy_pic()
								C.battle.pvp.battle.draw_level(C.battle.P)
								C.battle.pvp.battle.draw_hp(C.battle.P)
								C.battle.pvp.battle.draw_enemy_name()
							//world << "Switch to new_P"
				else
					if(!D.id)
						//End the battle
						C.battle.end_battle()
					else
						//world << "HEREEEEEEE"
						if(!C.battle.get_next_trainer_pokemon(1))
							C.pack.draw_give_text(C,"But it failed!")
							C.battle.PVP_draw_text("But it failed!")
						else
							if(C.battle.pvp)
								C.battle.pvp.battle.P = C.battle.E
								C.battle.pvp.battle.draw_player_pic()
								C.battle.pvp.battle.draw_level(C.battle.E)
								C.battle.pvp.battle.draw_hp(C.battle.E)
								C.battle.pvp.battle.draw_exp_bar()
								C.battle.pvp.battle.draw_player_name()
				sleep(10)


		withdraw
			name = "WITHDRAW"
			power = 0
			accuracy = 100
			PP = 40
			max_PP = 40
			_type = WATER
			desc = "Heightens the*user' DEFENSE."
			snatchable = 1
			effect(client/C,mob/pokemon/A,mob/pokemon/D,snatch)
				if(!snatch)
					if(..())return
				if(!snatch)PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting && !snatch)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(!snatch)
					if(A == C.battle.E )
						if(C.battle.first == A && C.battle.pmove.name == "SNATCH")
							return
					else
						if(C.battle.first == A && C.battle.emove.name == "SNATCH")
							return
				if(A.defmod == 6 || (A.def*stat_mod["[A.defmod]"] >= 999))
					C.pack.draw_give_text(C,"It won# have any effect.")
					C.battle.PVP_draw_text("It won# have any effect.")
				else
					A.defmod = min(A.defmod+1,6)
					if(A == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [A.name]' DEFENSE rose.")
						C.battle.PVP_draw_text("[A.name]' DEFENSE rose.")
					else
						C.pack.draw_give_text(C,"[A.name]' DEFENSE rose.")
						C.battle.PVP_draw_text("Enemy [A.name]' DEFENSE rose.")
				sleep(10)
				C.screen -= C.pack.text_window_text

		odor_sleuth
			name = "ODOR SLEUTH"
			power = 0
			accuracy = 100
			PP = 40
			max_PP = 40
			_type = NORMAL
			desc = "Resets acc. +*prevents acc redu."

			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				//WOrks like a super-foresight
				//Accuracy can no longer be lowered and normal/fight hit ghosts
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				A.foresight = 1
				A.sleuth = 1
				A.accuracy = 100
				A.amod = 0
				if(A == C.battle.E)
					C.pack.draw_give_text(C,"Enemy [A.name] got the scent!")
					C.battle.PVP_draw_text("[A.name] got the scent!")
				else
					C.pack.draw_give_text(C,"[A.name] got the scent!")
					C.battle.PVP_draw_text("Enemy [A.name] got the scent!")
				sleep(10)

		refresh
			name = "REFRESH"
			power = 0
			accuracy = 100
			PP = 20
			max_PP = 20
			_type = NORMAL

			desc = "Heals psn, para*and burn."
			snatchable = 1
			effect(client/C,mob/pokemon/A,mob/pokemon/D,snatch)
				if(!snatch)
					if(..())return
				if(!snatch)PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting && !snatch)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(!snatch)
					if(A == C.battle.E )
						if(C.battle.first == A && C.battle.pmove.name == "SNATCH")
							return
					else
						if(C.battle.first == A && C.battle.emove.name == "SNATCH")
							return
				if(!(A.status&(PARA|POIS|BURN)))
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
				else
					A.status = 0
					C.battle.draw_level(A)
					C.battle.PVP_draw_level(A)
					if(A == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [A.name] feels refreshed!")
						C.battle.PVP_draw_text("[A.name] feels refreshed!")
					else
						C.pack.draw_give_text(C,"[A.name] feels refreshed!")
						C.battle.PVP_draw_text("Enemy [A.name] feels refreshed!")

				sleep(10)
				C.screen -= C.pack.text_window_text

		stockpile
			name = "STOCKPILE"
			power = 0
			PP = 10
			max_PP = 10
			_type = NORMAL
			accuracy = 100
			desc = "Store for SPIT UP*and STOCKPILE."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(usage == 3)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
				else
					usage++
					if(A == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [A.name] stored up!")
						C.battle.PVP_draw_text("[A.name] stored up!")
					else
						C.pack.draw_give_text(C,"[A.name] stored up!")
						C.battle.PVP_draw_text("Enemy [A.name] stored up!")

				sleep(10)
				C.screen -= C.pack.text_window_text

		spit_up
			name = "SPIT UP"
			an_attack = 1
			power = 0
			PP = 10
			max_PP = 10
			_type = NORMAL
			accuracy = 100
			desc = "Deal dmg. Depends*on STOCKPILE."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				//0 is 20
				//1 is 40
				//2 is 80
				//3 is 100
				power = 20
				var/obj/attack/S = locate(/obj/attack/stockpile) in A.moves
				if(S)
					switch(S.usage)
						if(1)
							power = 40
						if(2)
							power = 80
						if(3)
							power = 100

					S.usage = 0

				var/M = type_acc(C,A,D)
				if(!M)return
				var/list/dmg = dmg(C,A,D,ATK,M)
				C.battle.do_damage(A,D,dmg[1],SING,ATK,dmg[2],M,1)
				//If target is alive and can lower, do it
				sleep(10)
				C.screen -= C.pack.text_window_text
		swallow
			name = "SWALLOW"
			power = 0
			PP = 10
			max_PP = 10
			_type = NORMAL
			accuracy = 100
			desc = "Regain HP. Depends*on STOCKPILE."
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				//0 is 1/8
				//1 stock is 1/4
				//2 is 1/3
				//3 is half
				var/fact = 0.125
				var/obj/attack/S = locate(/obj/attack/stockpile) in A.moves
				if(S)
					switch(S.usage)
						if(1)
							fact = 0.25
						if(2)
							fact = 0.333
						if(3)
							fact = 0.5

					S.usage = 0

				A.HP = min(A.HP + round(A.MAX_HP*fact),A.MAX_HP)
				C.battle.draw_hp(A)
				C.battle.PVP_draw_hp(A)
				if(A == C.battle.E)
					C.pack.draw_give_text(C,"Enemy [A.name] recovered!")
					C.battle.PVP_draw_text("[A.name] recovered!")
				else
					C.pack.draw_give_text(C,"[A.name] recovered!")
					C.battle.PVP_draw_text("Enemy [A.name] recovered!")

				sleep(10)
				C.screen -= C.pack.text_window_text




		taunt
			name = "TAUNT"
			power = 0
			accuracy = 100
			PP = 20
			max_PP = 20
			_type = DARK
			desc = "Force the target*to attack."
			tmnumber = 12
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(A.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
				else
					A.taunting = 3
					if(A == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [A.name] is taunting!")
						C.battle.PVP_draw_text("[A.name] is taunting!")
					else
						C.pack.draw_give_text(C,"[A.name] is taunting!")
						C.battle.PVP_draw_text("Enemy [A.name] is taunting!")

				sleep(10)
				C.screen -= C.pack.text_window_text
		snatch
			name = "SNATCH"
			power = 0
			accuracy = 100
			PP = 10
			max_PP = 10
			_type = DARK

			desc = "Steals healing*or status effects."
			tmnumber = 49
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(C.battle.first == A)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
				else
					//This is triggered by a snatchable move...
					//If not snatch-able, fail
					if(A == C.battle.first)
						C.pack.draw_give_text(C,"But it failed!")
						C.battle.PVP_draw_text("But it failed!")
					else
						var/obj/attack/nmove
						if(A == C.battle.E)
							if(!C.battle.emove.snatchable)
								C.pack.draw_give_text(C,"But it failed!")
								C.battle.PVP_draw_text("But it failed!")
								sleep(10)
								C.screen -= C.pack.text_window_text
								return
							else
								nmove = new C.battle.emove.type
						else
							if(!C.battle.pmove.snatchable)
								C.pack.draw_give_text(C,"But it failed!")
								C.battle.PVP_draw_text("But it failed!")
								sleep(10)
								C.screen -= C.pack.text_window_text
								return
							else
								nmove = new C.battle.pmove.type

						nmove.effect(C,A,D,1)
				sleep(10)
				C.screen -= C.pack.text_window_text
		wish
			name = "WISH"
			power = 0
			accuracy = 100
			PP = 10
			max_PP = 10
			_type = NORMAL

			desc = "Heals a POK@MON*a turn later."

			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(A == C.battle.E)
					if(C.battle.ewish)
						C.pack.draw_give_text(C,"But it failed!")
						C.battle.PVP_draw_text("But it failed!")
					else
						C.battle.ewish = 2
						C.pack.draw_give_text(C,"Enemy [A.name] made a wish!")
						C.battle.PVP_draw_text("[A.name] made a wish!")
				else
					if(C.battle.pwish)
						C.pack.draw_give_text(C,"But it failed!")
						C.battle.PVP_draw_text("But it failed!")
					else
						C.battle.pwish = 2
						C.pack.draw_give_text(C,"[A.name] made a wish!")
						C.battle.PVP_draw_text("Enemy [A.name] made a wish!")

				sleep(10)
				C.screen -= C.pack.text_window_text

		trick
			name = "TRICK"
			power = 0
			accuracy = 100
			PP = 10
			max_PP = 10
			_type = PSYCHIC

			desc = "Swaps held items."

			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(D.ability == "Sticky Hold")
					C.pack.draw_give_text(C,"Sticky Hold prevents item loss!")
					C.battle.PVP_draw_text("Sticky Hold prevents item loss!")
					sleep(10)
					return
				C.pack.draw_give_text(C,"[A.name] and [D.name]*swapped items!")
				C.battle.PVP_draw_text("[A.name] and [D.name]*swapped items!")

				var/obj/items/Aitem = A.held
				var/obj/items/Ditem = D.held
				if(Ditem)
					if(D.held.knockedoff)
						A.held = null
					else
						A.held = Ditem
				else
					A.held = null

				if(Aitem)
					if(A.held.knockedoff)
						D.held = null
					else
						D.held = Aitem
				else
					D.held = null

				sleep(10)

		yawn
			name = "YAWN"
			power = 0
			PP = 10
			max_PP = 10
			accuracy = 100
			_type = NORMAL
			desc = "Puts a POK@MON to*sleep turn later."

			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return

				if(A.yawn)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
				else
					A.yawn = 2
					if(A == C.battle.E)
						C.pack.draw_give_text(C,"Enemy [A.name] yawned!")
						C.battle.PVP_draw_text("[A.name] yawned!")
					else
						C.pack.draw_give_text(C,"[A.name] yawned!")
						C.battle.PVP_draw_text("Enemy [A.name] yawned!")

				sleep(10)
				C.screen -= C.pack.text_window_text

		skill_swap
			name = "SKILL SWAP"
			power = 0
			PP = 10
			max_PP = 10
			_type = PSYCHIC
			desc = "Swaps user' and*target' ability."
			//Swap abilities
			effect(client/C,mob/pokemon/A,mob/pokemon/D)
				if(..())return
				PP = max(PP-((D.ability=="Pressure")?(2):(1)),0)
				if(D.taunting)
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				if(D.ability == "Truant" || D.ability == "Forecast" || D.ability == "Wonder Guard")
					C.pack.draw_give_text(C,"But it failed!")
					C.battle.PVP_draw_text("But it failed!")
					sleep(10)
					return
				var/tabil = A.ability
				A.ability = D.ability
				D.ability = tabil

				C.pack.draw_give_text(C,"Abilities were swapped!")
				C.battle.PVP_draw_text("Abilities were swapped!")

				sleep(10)

		role_play
			name = "ROLE PLAY"
			power = 0








