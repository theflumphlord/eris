--[[pod_format="raw",created="2026-11-23 05:31:48",modified="2026-12-06 23:25:25",revision=44]]
configframer = configgui:attach{x=0,y=0,width=configgui.width,height=400}
iptextboxframer = configframer:attach{x=10,y=10,width=configframer.width-28,height=14,draw=function(self,msg)local width=print("IPv4 address",0,2,7)rrectfill(width+8,0,self.width-width-8,self.height,3,19)end}
iptextbox = iptextboxframer:attach_text_editor{x=70,y=1,width=359,height=12,bgcol=19,max_lines=1}
porttextboxframer = configframer:attach{x=10,y=25,width=configframer.width-28,height=14,draw=function(self,msg)local width=print("port number",0,2,7)rrectfill(width+8,0,self.width-width-8,self.height,3,19)end}
porttextbox = porttextboxframer:attach_text_editor{x=67,y=1,width=362,height=12,bgcol=19,max_lines=1}
serverconnectbutton = configframer:attach_button{x=10,y=40,label="connect",tap=function(self,msg)C_init(iptextbox:get_text()[1],porttextbox:get_text()[1])end}
configscroll = configgui:attach_scrollbars{}