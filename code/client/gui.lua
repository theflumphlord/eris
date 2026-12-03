--[[pod_format="raw",created="2026-11-10 03:37:23",modified="2026-12-01 20:11:11",revision=105]]
--**create all gui interactions**--

window{pauseable=false}

function updateGUI()
	gui:update_all()
end

function drawGUI()
	gui:draw_all()
end

sidebaritems = {"notifications","server","config","serverlist"}
sidebarGFX = fetch("client/gfx/sidebar.gfx")
gui_page = "server"

gui = create_gui()

windowframer = gui:attach{x=20,y=0,width=460,height=270}
sidebarframer = gui:attach{x=0,y=0,width=20,height=270,draw=function(self,msg)rrectfill(0,0,self.width,self.height,3,1)end}
for _,i in pairs(sidebaritems)do
	load("sidebar"..i.."icon = sidebarframer:attach{x=2,y="..((_-1)*20+2)..",width=16,height=16,icon=".._..",draw=function(self,msg)if msg.has_pointer then rrectfill(0,0,self.width,self.height,3,13)end spr(sidebarGFX[self.icon].bmp,0,0)end,tap=function(self,msg)gui_page='"..i.."' end}")()
	load(i.."gui = windowframer:attach{x=0,y=0,width=460,height=270,update=function(self,msg)self.ghost=(gui_page!='"..i.."') return(gui_page!='"..i.."')end,draw=function(self,msg)return(gui_page!='"..i.."')end,ghost=true}")()
	include("client/guis/"..i..".lua")
end