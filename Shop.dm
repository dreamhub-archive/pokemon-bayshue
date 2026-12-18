mob/proc/shop()
	src.Paused=1
	switch(input("What would you like to buy?","Shopkeeper")in list("Potion","Pokeball","","","","Cancel"))
		if("Potion")
			var/obj/ITEMS/a=new/obj/ITEMS/potion
			var/some=input("How many will you buy?","Potion --- 300 each")as num
			if(some<=0)
				src.shop()
				return
			a.amt=some
			var/s=300*some
			if(src.gold<s)
				alert("You can't afford that many!","Shopkeeper")
				src.shop()
				return
			else
				src.gold-=s
				a.loc=src
				call(/obj/ITEMS/proc/GroupItems)(src, a.type, a.max_group)
				alert("Here you go! Please come again!","Shopkeeper")
				src.shop()
		if("Pokeball")
			var/obj/ITEMS/a=new/obj/ITEMS/pokeball
			var/some=input("How many will you buy?","Pokeball --- 200 each")as num
			if(some<=0)
				src.shop()
				return
			a.amt=some
			var/s=200*some
			if(src.gold<s)
				alert("You can't afford that many!","Shopkeeper")
				src.shop()
				return
			else
				src.gold-=s
				a.loc=src
				call(/obj/ITEMS/proc/GroupItems)(src, a.type, a.max_group)
				alert("Here you go! Please come again!","Shopkeeper")
				src.shop()
		if("Cancel")
			alert("Please come again!","Shopkeeper")
			src.Paused=0
			return

			return
		if("Antidote")
			alert("We don't have those in stock, sorry.","Shopkeeper")
			src.shop()
			return