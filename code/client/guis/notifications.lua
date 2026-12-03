--[[pod_format="raw",created="2026-11-23 05:29:54",modified="2026-12-03 02:46:25",revision=194]]
ntfframer = notificationsgui:attach{x=0,y=0,width=notificationsgui.width,height=60,update=function(self,msg)local targetH=10 for i in all(notifications)do i.y=lerp(i.y,targetH,0.2)targetH+=i.height+2 end self.height=targetH+((notifications[1])or({height=0})).height end}
ntfscroll = notificationsgui:attach_scrollbars{autohide=true}

notifications = {}
notificationsGFX = fetch("client/gfx/notifications.gfx")

function update_ntfpopups()
	local targetH = 271
	local show_closer = false
	local deltbl = {}
	for i in all(ntfpopups)do
		if i.closing then
			if i.y>271 then
				add(deltbl,i)
			else
				i.y = lerp(i.y,271,0.3)
			end
		else
			targetH-=i.height+2
			i.y = lerp(i.y,targetH,0.2)
			show_closer = true
		end
		i.timer-=DTvals.DT
		if i.timer<0 then i.closing=true end
	end
	targetH-=tonum(show_closer)*18
	ntfpopupcloser.y = lerp(ntfpopupcloser.y,targetH,0.2)
	for i in all(deltbl)do
		del(ntfpopups,i)
		i:detach()
	end
	for i in all(ntfpopupqueue)do
		local h,j = popup_user(i)
		targetH+=h
		if targetH<190 then del(ntfpopups,j)j:detach()end
	end
	ntfpopupqueue = {}
end

ntfpopups = {}
ntfpopupframer = gui:attach{x=0,y=0,width=0,height=0,update=update_ntfpopups}
ntfpopupcloser = ntfpopupframer:attach{x=454,y=271,clip_to_parent=false,confine_to_parent=false,width=16,height=16,draw=function(self,msg)rrectfill(0,0,self.width,self.height,3,(msg.has_pointer)and(5)or(1))rrect(0,0,self.width,self.height,3,13)line(3,6,7,10,7)line(12,6,8,10,7)end,tap=function(msg,self)for i in all(ntfpopups)do i.closing=true end end}
ntfpopupqueue = {}

function popup_user(ntfmsg)
	local height = ceil((get_height(ntfmsg,460)+4)/2)*2
	local popupframer = ntfpopupframer:attach{x=0,y=260,width=470,height=height,draw=function(self,msg)rrectfill(0,0,self.width,self.height,3,1)rrect(0,0,self.width,self.height,3,13)end,clip_to_parent=false,confine_to_parent=false,closing=false,timer=10}
	local delbtn = popupframer:attach{x=popupframer.width-14,y=flr(popupframer.height/2)-6,width=12,height=12,draw=function(self,msg)rrectfill(0,0,self.width,self.height,3,(msg.has_pointer)and(13)or(5))spr(notificationsGFX[2].bmp,0,0)end,tap=function(self,msg)self.parent.closing=true end}
	local popuptext = popupframer:attach{x=2,y=2,width=popupframer.width-20,height=popupframer.height-4,draw=function(self,msg)print(self.ntfmsg,0,2)end,ntfmsg=ntfmsg}
	add(ntfpopups,popupframer)
	return height,popupframer
end

function get_height(txt,w)
	local draw_target = get_draw_target()
	local u = userdata("u8",w,1)
	set_draw_target(u)
	local W,H = print("\^$"..txt,0,0)
	set_draw_target(draw_target)
	return H
end

function notify_user(ntfmsg)
	local wrap = ntfframer.width-38
	local ntf_body = ntfframer:attach{x=10,y=(notifications[#notifications])and(notifications[#notifications].y+notifications[#notifications].height+2)or(10),width=ntfframer.width-20,height=max(get_height(ntfmsg,wrap)+8,18),col=1,wrap=wrap,draw=function(self,msg)rrectfill(0,0,self.width,self.height,3,self.col)print("\^r\190"..ntfmsg,5,5,7) end,update=function(self,msg)if msg.has_pointer then self.col=19 else self.col=1 end end}
	local delete_ntf = ntf_body:attach{x=423,y=flr(ntf_body.height/2)-8,width=16,height=16,draw=function(self,msg)rrectfill(0,0,self.width,self.height,3,(msg.has_pointer)and(13)or(5))spr(notificationsGFX[1].bmp,0,0)end,tap=function(self,msg)del(notifications,self.parent)self.parent:detach()end}
	add(notifications,ntf_body)
	add(ntfpopupqueue,ntfmsg)
end

function lerp(a,b,t)
	return a+t*(b-a)
end