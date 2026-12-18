mob/Admin/verb
	Reboot()
		set category="Admin"
		set desc="Reboot the server."
		world<<"<font color=green><B> *The world will reboot in 1 minute. Everyone Save!*"
		sleep(300)
		world<<"<font color=green><B> *The world will reboot in 30 seconds. Everyone Save!*"
		sleep(290)
		world<<"<font color=green><B> *World will reboot now!*"
		sleep(10)
		world.Reboot()
	Teleport(mob/P in world)
		set category="Admin"
		set desc="Teleport to a players current location."
		src.loc=P.loc
	Set_Name(mob/M in world)
		set category = "Admin"
		var/msg = input("What is [M]'s new name?")as null|text
		if(isnull(msg))
			return
		M.name = msg
	Mute(mob/M in world)
		set category="Admin"
		set desc="Make it so the chosen player cannot speak."
		if(!M.client)
			src<<"This isn't a player."
			return
		if(M.Mute)
			src<<"This player is already muted."
			return
		world<<"<font color=green><B> *[M.name] has been muted.*"
		M.Mute=1
		M<<"Character Saved."
		client.Save()
	Unmute(mob/M in world)
		set category="Admin"
		set desc="If the chosen player cannot speak, let them speak again."
		if(!M.client)
			src<<"This isn't a player."
			return
		if(!M.Mute)
			src<<"This player isn't muted."
			return
		world<<"<font color=green><B> *[M.name] has been unmuted.*"
		M.Mute=0
		M<<"Character Saved."
		client.Save()
	Boot(mob/M in world)
		set category="Admin"
		set desc="Boot a player out of the server."
		if(!M.client)
			src<<"This isn't a player."
			return
		if(src==M)
			src<<"You cannot boot yourself!"
			return
		world<<"<font color=green><B> *[M.name] has been booted.*"
		M<<"You have been booted. Character Saved."
		client.Save()
		del(M)


	Announce(msg as message)
		set category="Admin"
		set desc="Announce something to the world."
		world<<"<center>#####"
		world<<"\n"
		world<<"<center><B>Announcement</B>:[usr]"
		world<<"\n"
		world<<"<center>[msg]"
		world<<"\n"
		world<<"<center>#####"

	Save_World()
		set category="Admin"
		set desc="Manually save each players file."
		world<<"<font color=green><B> *The world has been saved.*"
		for(var/mob/M in world)
			M<<"Character Saved."
			client.Save()
	Close_Server()
		set category="Admin"
		set desc="Close the server."
		var/time=input("Please set the timer.")in list("30 seconds","1 minute","2 minutes","5 minutes","10 minutes","30 minutes","Cancel")
		if(time=="Cancel")
			src<<"Shutdown aborted."
		world<<"<font color=green><B> *The world will shut down in [time]. Everyone Save!*"
		if(time=="30 seconds")
			sleep(300)
			world<<"<font color=green><B> *The world will shut down now.*"
			del(world)
		if(time=="1 minute")
			sleep(600)
			world<<"<font color=green><B> *The world will shut down now.*"
			del(world)
		if(time=="2 minutes")
			sleep(1200)
			world<<"<font color=green><B> *The world will shut down now.*"
			del(world)
		if(time=="5 minutes")
			sleep(3000)
			world<<"<font color=green><B> *The world will shut down now.*"
			del(world)
		if(time=="10 minutes")
			sleep(6000)
			world<<"<font color=green><B> *The world will shut down now.*"
			del(world)
	GM_Ghost_Form()
		set category = "Admin"
		var/choice = input("On or off") in list("On","Off")
		if(choice == "On")
			usr.invisibility = 1
			usr.density = 0
			usr.sight |= (SEE_SELF|SEE_MOBS)
			usr.see_invisible = 1
			view() << "\cyan [usr] vanishes..."
			usr.ghost = 1

		else
			usr.invisibility = 0
			usr.density = 1
			view() << "\cyan [usr] appears...."
			usr.sight = 0
			usr.see_invisible = 0
			usr.ghost = 0

mob/Admin2/verb



/*	List_Key_Bans()
		set category="Admin"
		src << "Banned Keys:"
		var/key_bans[] = BannedKeyList()
		for(var/key in key_bans)
			src << " -[key]"
	List_IP_Bans()
		set category="Admin"
		src << "Banned IPs:"
		var/ip_bans[] = BannedIPList()
		for(var/ip in ip_bans)
			src << " -[ip]"
	List_Paired_Bans()
		set category="Admin"
		src << "Banned IP/Key pairs:"
		var/pairs[] = BannedPairList()
		for(var/ip in pairs)
			src << " -[ip]:[pairs[ip]]"
	Ban_Mob(var/mob/M in world)
		set category="Admin"
		if(!M.client)
			src << "You can't ban a NPC!"
			return

		switch(alert("Are you sure you want to ban [M]?", "Kobata's Ban System Demo", "Yes", "No"))
			if("Yes")
				var/reason = input("Why is [M] being banned?", "Kobata's Ban System Demo") as text|null
				AddBan(M.key, M.client.address, reason)

	Ban_Key(key as null|text)
		set category="Admin"
		if(!key) return
		switch(alert("Are you sure you want to ban [key]?", "Kobata's Ban System Demo", "Yes", "No"))
			if("Yes")
				var/reason = input("Why is [key] being banned?", "Kobata's Ban System Demo") as text|null
				AddKeyBan(key, reason)
	Ban_IP(ip as null|text)
		set category="Admin"
		if(!ip) return
		switch(alert("Are you sure you want to ban [ip]?", "Kobata's Ban System Demo", "Yes", "No"))
			if("Yes")
				var/reason = input("Why is [ip] being banned?", "Kobata's Ban System Demo") as text|null
				AddIPBan(ip, reason)
	Unban_Key(key as null|anything in BannedKeyList())
		set category="Admin"
		if(!key) return
		switch(alert("Are you sure you want to unban [key]?", "Kobata's Ban System Demo", "Yes", "No"))
			if("Yes")
				RemoveKeyBan(key)
	Unban_IP(ip as null|anything in BannedIPList())
		set category="Admin"
		if(!ip) return
		switch(alert("Are you sure you want to unban [ip]?", "Kobata's Ban System Demo", "Yes", "No"))
			if("Yes")
				RemoveIPBan(ip)
	Unban_Pair()
		set category="Admin"
		var/pairs[] = BannedPairList()
		if(!pairs || !pairs.len) return
		var/input[0]
		for(var/ip in pairs)
			input["[ip] - [pairs[ip]]"] = ip
		var/chosen = input("What pair do you want to unban", "Kobata's Ban System Demo") as null|anything in input
		var/ip = input[chosen]
		var/key = pairs[ip]
		switch(alert("Are you sure you want to unban [ip]/[key]?", "Kobata's Ban System Demo", "Yes", "No"))
			if("Yes")
				RemoveBan(key, ip)*/

	Edit(O as mob|obj|turf)
		set category = "Admin"
		var/varo = O:vars

		var/variable = input("Which var?","Var") in varo
		if(O:vars[variable] == "Key")
			src << "cant edit keys."
		else
			var/default
			var/class = input("What kind of variable?","Variable Type",default) in list("text","num","icon","file","restore to default","cancel")
			switch(class)
				if("cancel")
					return

				if("restore to default")
					O:vars[variable] = initial(O:vars[variable])

				if("text")
					O:vars[variable] = input("Enter new text:","Text",\
						O:vars[variable]) as text

				if("num")
					O:vars[variable] = input("Enter new number:","Num",\
						O:vars[variable]) as num

				if("file")
					O:vars[variable] = input("Pick file:","File",O:vars[variable]) \
						as file

				if("icon")
					O:vars[variable] = input("Pick icon:","Icon",O:vars[variable]) \
						as icon
	GM_World_Say(msg as text)
		set category="Admin"
		if(!msg)return
		if(src.Mute)
			src<<"You are muted.";return
		world<< "<font color = blue><B>(<font color = green>Main Staff<font color = blue><B>)</b><font color = red>{{<font color = white>[usr]<font color = red>}}<font color = aqua>:<font color = silver> [html_encode(msg)]"
		return

	GM_Summon(M as mob in world)
		set category = "Admin"
		M:loc = usr.loc
	GM_ChangeIcon()
		set category = "Admin"
		switch(alert("What would you like to do","Server Info","Preset Icon","Custom Icon"))
			if("Preset Icon")
				switch(input("What icon would you like?","Server Info") in list("Gogeta","Vaidro","Gary","","","Cancel"))
					if("Gogeta")
						icon = 'Gm.dmi'
						icon_state = "gogeta"
						overlays -= new/obj/heads/male
						overlays -= new/obj/heads/SpikyRed
						overlays -= new/obj/heads/MainBlond
						overlays += new/obj/heads/GogetaHair
					if("Vaidro")
						icon = 'Gm.dmi'
						icon_state = "vaidro"
						overlays -= new/obj/heads/male
						overlays -= new/obj/heads/SpikyRed
						overlays -= new/obj/heads/MainBlond
						overlays -= new/obj/heads/GogetaHair
						overlays += new/obj/heads/VaidroHair
					if("Gary")
						icon = 'Gm.dmi'
						icon_state = "gary"
						usr.overlays=0
						overlays += new/obj/heads/GaryHair
					if("Vaidro")
						icon = 'Peeps.dmi'
						icon_state = "flamesage"
						overlays -= new/obj/heads/male
						overlays -= new/obj/heads/SpikyRed
						overlays -= new/obj/heads/MainBlond
						overlays -= new/obj/heads/GogetaHair

mob/GM/verb

	GM_World_Say(msg as text)
		set category="Admin"
		if(!msg)return
		if(src.Mute)
			src<<"You are muted.";return
		world<< "<font color = blue><B>(<font color = green>GM<font color = blue><B>)</b><font color = red>{{<font color = white>[usr]<font color = red>}}<font color = aqua>:<font color = silver> [html_encode(msg)]"
		return


/*var/list{ban=list();banlist=list()}//Vars used for the code.

proc
	AddBan(key, ip, reason)
		if(key)
			AddKeyBan(key, reason, ip)
		if(ip)
			AddIPBan(ip, reason, key)

	AddKeyBan(key, reason, linked_ip)
		if(!key) return
		var/params[0]
		if(linked_ip) params["reason"] = linked_ip //the "reason" parameter is used becuse it is for internal information
		if(reason) params["desc"] = "You have been banned from [world.name]: [reason]" //"desc" is displayed to the user
		else params["desc"] = "You have been banned from [world.name]."

		world.SetConfig("APP/keyban", key, list2params(params))

	AddIPBan(ip, reason, linked_key)
		if(!ip) return
		var/params[0]
		if(linked_key) params["reason"] = linked_key //the "reason" parameter is used becuse it is for internal information
		if(reason) params["desc"] = "You have been banned from [world.name]: [reason]" //"desc" is displayed to the user
		else params["desc"] = "You have been banned from [world.name]."

		world.SetConfig("APP/ipban", ip, list2params(params))

	RemoveBan(key, ip)
		if(key)
			RemoveKeyBan(key)
		if(ip)
			RemoveIPBan(ip)

	RemoveKeyBan(key)
		if(!key) return
		world.SetConfig("APP/keyban", key, null)
		if(world.GetConfig("keyban", key))
			world.SetConfig("HOME/keyban", key, null)
			world.log << "Warning: Had to remove [key] from HOME-level keyban list"
		if(world.GetConfig("keyban", key))
			world.SetConfig("USER/keyban", key, null)
			world.log << "Warning: Had to remove [key] from USER-level keyban list"
		if(world.GetConfig("keyban", key))
			world.SetConfig("SYSTEM/keyban", key, null)
			world.log << "Warning: Had to remove [key] from SYSTEM-level keyban list"

	RemoveIPBan(ip)
		if(!ip) return
		world.SetConfig("APP/ipban", ip, null)
		if(world.GetConfig("ipban", ip))
			world.SetConfig("HOME/ipban", ip, null)
			world.log << "Warning: Had to remove [ip] from HOME-level ipban list"
		if(world.GetConfig("ipban", ip))
			world.SetConfig("USER/ipban", ip, null)
			world.log << "Warning: Had to remove [ip] from USER-level ipban list"
		if(world.GetConfig("ipban", ip))
			world.SetConfig("SYSTEM/ipban", ip, null)
			world.log << "Warning: Had to remove [ip] from SYSTEM-level ipban list"

	BannedKeyList()
		var/keys = world.GetConfig("keyban")
		for(var/key in keys)
			var/params = world.GetConfig("keyban", key)
			var/params_list[] = params2list(params)
			if(params_list["reason"] == "pager ban") keys -= key
		return keys

	BannedIPList()
		return world.GetConfig("ipban")

	BannedPairList()
		var
			pairs[0]
			keys[] = BannedKeyList()
			ips[] = BannedIPList()
		for(var/ip in ips)
			var/params = world.GetConfig("ipban", ip)
			var/params_list[] = params2list(params)
			if(params_list["reason"] && (params_list["reason"] in keys))
				pairs[ip] = params_list["reason"]
		return pairs*/