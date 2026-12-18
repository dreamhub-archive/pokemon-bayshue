atom
	movable
		var/const/LOCK = 1 as num
		var/const/STRAFE = 2 as num
		var/const/FACING = 3 as num
		var/const/DELAY = 4 as num

		var/const/CONST = 5 as num
		var/MODE = NORMAL as num
		var/DELAYTIME = 0 as num

		proc/ISMODE(atom/movable/a, mode)
			if(a.MODE == mode)
				return TRUE

		Move(New,Dir = 0)
			if(ISMODE(src, NORMAL))
				return ..(New, Dir)
			if(ISMODE(src,LOCK))
				return TRUE
			if(ISMODE(src, STRAFE))
				return ..(New,dir)
			if(ISMODE(src, FACING))
				dir = Dir
				return TRUE
			if(ISMODE(src, DELAY))
				sleep(DELAYTIME)
				return ..(New, Dir)
			if(ISMODE(src, CONST))
				dir = Dir
				walk(src, dir)
				return ..(New, Dir)
			return TRUE