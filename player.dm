/*mob/verb/write()
	var/savefile/F = new("[client.ckey]player.sav")
	var/txtfile = file("[client.ckey]player.txt")

	//F[ckey] << usr

	fdel(txtfile)
	F.ExportText("/",txtfile)



mob/verb/add_poke()
	var/list/P = list(set_pokemon("moltres",5),set_pokemon("articuno",5),set_pokemon("zapdos",5),set_pokemon("tropius",5),set_pokemon("lapras",5),set_pokemon("wigglytuff",5),set_pokemon("moltres",5),set_pokemon("articuno",5),set_pokemon("zapdos",5),set_pokemon("tropius",5),set_pokemon("lapras",5),set_pokemon("wigglytuff",5),set_pokemon("moltres",5),set_pokemon("articuno",5),set_pokemon("zapdos",5),set_pokemon("tropius",5),set_pokemon("lapras",5),set_pokemon("wigglytuff",5),set_pokemon("moltres",5),set_pokemon("articuno",5))
	var/savefile/F = new("Save Files/[client.ckey]storage.sav")
	F["box1"] << P
mob/verb/testingadd()
	src:pokemon += set_pokemon("nincada",19)

mob/verb/add_eevee()
	src:pokemon += set_pokemon("eevee",5)*/
client
	var
		tmp/statmenu/statm
		backpack/pack
		pkmnmenu/pkmn
		tmp/battlehandler/battle
		noinput = 0
		noclose = 0
		noscroll = 0
		evostop = 0
		can_stop_evo = 0
		questhandler/quests
		tmp/computer/comp
		tmp/curbox = 1


client
	edge_limit = "SOUTHWEST to NORTHEAST"
	perspective = EDGE_PERSPECTIVE
	/********Note, this is probably a good idea**********/
	//That's a HUGE download
	//It's also the only way I can test this
	//preload_rsc = 0
	Del()
		//Reset pokemon and save
		//POssibly other stuff too
		/*
		var/mob/player/P = mob
		if(battle)
			for(var/mob/pokemon/Pok in P.pokemon)
				battle.reset_stats(Pok)
		P.save()*/
		if(battle && battle.pvp)
			del battle.pvp.battle
		..()
	New()
		var/psave = "[ckey]player.sav"
		//var/isave = "[ckey]items.sav"
		//var/qsave = "[ckey]quests.sav"
		//var/savefile/H = new("[ckey]hashes.sav")
		if(length(file(psave)))
			//var/phash
			//var/ihash
			//var/qhash
			//H["player"] >> phash
			//H["items"] >> ihash
			//H["quests"] >> qhash

			if(1)//phash == md5(file(psave)))// && ihash == md5(file(isave)) && qhash == md5(file(qsave)))
				world << "Good save!"
				var/savefile/F = new(psave)
				F >> usr
			else
				world << "Cheater!"
				return ..()
		else
			return ..()

		return ..()
mob
	trainer
	Logout()
		world<<"<font color=red>[src] has logged out."
		del(src)
		..()
	player
		//verb
			//restore_hp()
				//set name = "Restore Pokemon"
				//set desc = "Works like a pokemon center"
			//	if(client.battle)return
			//	for(var/mob/pokemon/P in pokemon)
			//		P.status = 0
			//		P.sstatus = 0
			//		P.HP = P.MAX_HP
			//		for(var/obj/attack/A in P.moves)
			//			A.reset()
			//			A.PP = A.max_PP
		Write()
			lx = x
			ly = y
			lz = z
			..()

		Read()
			..()
			if(lx)
				loc = locate(lx,ly,lz)
		var/mob/pokemon/list/pokemon = list()
		var/dex[386]
		var/id
		var/money
		var/lx
		var/ly
		var/lz
		var/lastpcenter
		var/curbox = 1
		density = 1
			//Current party pokemon
			//This will be the list displayed in menu
			//mob/pokemon/list/pokemon = list()



		Del()
			..()
		New()
			..()
			for(var/i=1;i<=386;i++)
				dex[i] = 0
		Login()
			..()
			invisibility = 0
			density = 1
			loc = locate(6,34,10)
		//	if(ban.Find(src.client.address))//Searches the ban list, then matches it to the persons client
		//		src << "You are ban."//If found, tells them there banned.
		//		del..()
			/var/list/gender1 = list(MALE,FEMALE,MALE)
			client.pkmn = new(src)
			client.statm = new(src)
			client.pack = new
			client.quests = new(src)
			var/save = "[client.ckey]player.sav"
			if(length(file(save)))
				var/savefile/F = new(save)
				world << "polp"
				F["items"] >> client.pack
				F["quests"] >> client.quests
				client.pack = new
				client.quests = new
				var/savefile/F2 = new("[client.ckey]items.sav")
				var/savefile/F3 = new("[client.ckey]quests.sav")
				if(!client.pack)world << "no pack"
				if(!client.quests)world << "no quest"
				F2 >> client.pack
				F3 >> client.quests
				client.quests.C = client
				client.quests.owner = src
				if(client.pack)world << "pack"
				if(client.quests)world << "quest"
				//for(var/obj/items/O in (client.pack.items+client.pack.TMs+client.pack.pokeballs+client.pack.key_items))
					//O.update_amt()
				//F >> src
				//for(var/mob/pokemon/P in pokemon)
					//P.pic_icon = get_icon(P.pic_icon)
					//P.bicon = get_bicon(P.bicon)
				world << "--------------"


				for(var/mob/pokemon/X in pokemon)
					if(!X.type1)
						world << "*******WARNING**********"
						world << "[X]'s TYPES ARE NULL!"
					X.type1 = X.itype1
					X.type2 = X.itype2

			//else
			id = "[rand(10000,99999)]"
			//world << "no save"
			client.pack = new
			client.quests = new
			client.quests.C = client
			client.quests.owner = src
			src.id = id
			//Get_Pokemon()
			src << "Center(5) does all of your input for you"
			src << "Northwest(7) cancels any menu that can be cancelled"
			src << "Bug reports and whatever else on the forum please"
			src << "To get your first Pokemon Speak to Oak"
			src << "To talk to Oak and Joy DBL Click Them"
			//Need a random team
			/*var/list/names1 = list("banette","charizard","medicham","gengar","snorlax","lapras")
			var/list/names2 = list("BANETTE","CHARIZARD","MEDICHAM","GENGAR","SNORLAX","LAPRAS")
			var/list/levels = list(55,40,40,40,40,40)
			for(var/i=1;i<=names1.len;i++)
				var/mob/pokemon/P = set_pokemon(names1[i],levels[i])
				P.id = "54214"
				P.ot = "GOLD"
				//P.HP = 1
				P.exp = get_nextlev_exp(P.growth,P.level)
				//P.HP = 1
				//P.moves.Add(new/obj/attack/strength,new/obj/attack/surf,new/obj/attack/whirlpool,new/obj/attack/waterfall)
				//P.moves.Add(new/obj/attack/strength,new/obj/attack/surf,new/obj/attack/whirlpool,new/obj/attack/tackle)
				//P.moves.Add(new/obj/attack/strength,new/obj/attack/surf,new/obj/attack/ice_beam,new/obj/attack/tackle)
				//P.moves.Add(new/obj/attack/strength,new/obj/attack/aurora_beam,new/obj/attack/ice_beam,new/obj/attack/tackle)
				//P.moves.Add(new/obj/attack/conversion,new/obj/attack/karate_chop,new/obj/attack/hydro_pump,new/obj/attack/double_kick)
				//if(i == 1)
					//P.moves += new/obj/attack/baton_pass
				//P.gender = gender1[i]

				P.name = names2[i]
				P.pname = P.name
				pokemon += P*/


			//client.pack = new
			//client.quests = new(src)

			/*var/_type
			var/count
			var/obj/items/I
			for(_type in client.pack.items)
				I = new _type(null,client,++count)
				I.draw_name(I.name)
				if(I.name != "CANCEL")I.draw_amt()
				client.pack.items += I
				client.pack.items -= _type


			count = 0
			for(_type in client.pack.pokeballs)
				I = new _type(null,client,++count)
				I.draw_name(I.name)
				if(I.name != "CANCEL")I.draw_amt()
				client.pack.pokeballs += I
				client.pack.pokeballs -= _type
			count = 0
			var/obj/attack/A = new/obj/attack/hyper_beam
			var/_num = 15
			for(_type in client.pack.TMs)
				I = new _type(null,client,++count,_num++,A.name,A.desc,A.type)
				if(I.name == "CANCEL")
					I.draw_name(I.name)
				else
					I.draw_name(I:move_name)
				if(istype(I,/obj/items/tms/tm))
					I.draw_tm()
					I.draw_amt()
				else if(istype(I,/obj/items/tms/hm))
					I.draw_hm()
				client.pack.TMs += I
				client.pack.TMs -= _type

			count = 0
			for(_type in client.pack.key_items)
				I = new _type(null,client,++count)
				I.draw_name(I.name)
				client.pack.key_items += I
				client.pack.key_items -= _type*/

		//	var/savefile/F = new("Save Files/[client.ckey]storage.sav")
		//	for(var/i = 1;i<=20;i++)
		//		F["box[i]"] << list()


mob/Stat()
	..()
	statpanel("Status")
	stat(src)
	stat("Gender:",gender)
	stat("Money:",gold)
	stat("Rating:",rating)
	stat("Cell #:","[usr.number1]")
	stat(" ")
	stat("Total Pokemon:",ownpoke)
	statpanel("Backpack",contents)
	statpanel("Badges",badges)