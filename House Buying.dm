mob/var
	house/house


atom/proc/Bumped(movable/M)
mob/Bump(atom/A)
	A.Bumped(src)

obj/door
	density = 1
	var
		house/house=new
		dx
		dy
		dz
		price
	New()
		..()
		house.number="[x],[y],[z]"
		house.load()
	Bumped(mob/M)
		if(house.Enter(M))
			M.loc=locate(dx,dy,dz)
		house.save()

house
	var
		mob/owner
		invited=list()
		price
		number="0"
		name=""
	proc
		Enter(mob/M)
			if(owner)
				if(owner==M.ckey||(M.ckey in invited))
					M<<"Welcome to [name]"
					return 1
				else
					usr<<"This is not your house."
					return 0
			else
				switch(alert("This house is for sale, do you want to buy it for $10000 ?",,"Yes","No"))
					if("Yes")
						if(usr.gold>=10000) //How ever much you want the tempary house to sell for.
							usr.gold-=10000 //How ever much you want the tempary house to sell for.
							M.house=src
							name=input(M,"What do you want to call your house?","Call") as text
							if(!name) name="House"
							owner=M.ckey
							usr.verbs+=/mob/proc/invite
							usr.verbs+=/mob/proc/un_invite

						else
							usr<<"You dont have enough money!"
			return 0
		save()
			var/savefile/S=new("Houses/[number].sav")
			S["owner"]<<owner
			S["name"]<<name

		load()
			if(!fexists("Houses/[number].sav")) return
			var/savefile/S=new("Houses/[number].sav")
			S["owner"]>>owner
			S["name"]>>name


	Del()
		save()
		sleep(1)
		..()




mob
	proc
		invite()
			set category="House"
			var/mlist=list()
			for(var/mob/M in world) if(M.client) mlist+=M
			var/mob/M=input(usr, "Whom do you want to invite?","Invite") in mlist-usr||null
			house.invited+=M.ckey
			M<<"You have been invited into [src]'s home"
			src<<"You have invited [M] into your home"
		un_invite()
			set category="House"
			var/mlist=list()
			for(var/mob/M2 in world) if(M2.client) mlist+=M2
			var/mob/M=input(usr, "Whom do you want to invite?","Invite") in mlist-usr||null
			house.invited-=M.ckey
			M<<"You have been un-invited from [src]'s home"
			src<<"You have un-invited [M] from your home"