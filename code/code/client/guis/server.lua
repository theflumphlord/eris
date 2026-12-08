--[[pod_format="raw",created="2026-11-23 05:30:54",modified="2026-12-04 07:00:09",revision=127]]
chat = [[]]

function get_height(txt,w)
	local draw_target = get_draw_target()
	local u = userdata("u8",w,1)
	set_draw_target(u)
	local W,H = print("\^$"..txt,0,0)
	set_draw_target(draw_target)
	return H
end

chatwindowframer = servergui:attach{x=10,y=10,width=servergui.width-20,height=servergui.height-60,draw=function(self,msg)rrect(0,0,self.width,self.height,3,7)end,ghost=false}
chatwindow = chatwindowframer:attach{x=4,y=3,width=servergui.width-28,height=servergui.height-66}
chattext = chatwindow:attach{x=0,y=0,width=chatwindow.width,height=10,update=function(self,msg)if self.prevchat!=chat then local chat=(Csock)and(chat)or("could not connect")self.width=(chatscroll.hidden)and(chatwindow.width)or(chatwindow.width-8)self.height=max(get_height(chat,self.width),10)end  end,draw=function(self,msg)local chat=(Csock)and(chat)or("could not connect")print("\^$"..chat,0,0,7)end,prevchat=""}
chatscroll = chatwindow:attach_scrollbars{autohide=true,ghost=false}
chattextboxframer = servergui:attach{x=10,y=servergui.height-40,width=servergui.width-20,height=30,draw=function(self,msg)rrectfill(0,0,self.width,self.height,7,19)end}
chattextbox = chattextboxframer:attach_text_editor{x=4,y=4,width=chattextboxframer.width-8,height=chattextboxframer.height-8,ghost=false,key_callback={["enter"]=function(self,txt)if not key("shift")then if Csock then add(Cbuffer.send,pod({typ="chtmsg",msg=table.concat(self:get_text(),"\n").."\n"},0x6)..delimiter)end self:set_text("")return false end return true end},bgcol=19}