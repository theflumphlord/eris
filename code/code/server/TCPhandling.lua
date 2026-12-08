--[[pod_format="raw",created="2026-11-25 23:11:04",modified="2026-12-07 21:37:38",revision=100]]
--server

function S_init()
	Ssock,err = socket("tcp://*:8899")
	if not Ssock then error(err)end
end

delimiter="|"
Sbuffers = {}
cmdbufferS = {}

Schannels = {
	[":main:"] = ""
}

function handle_Ssock()
	if Ssock then
		local new_client = Ssock:accept()
		while new_client do
			add(Sbuffers,{send={pod({typ="chtpsh",msg=Schannels[":main:"]},0x6)..delimiter},receive="",client=new_client,addr=new_client.addr,channel=":main:"})
			new_client = Ssock:accept()
		end
		for _,client in pairs(Sbuffers) do
			local success,err = client.client:read()
			if type(err)=="string"and err!="WSAGetLastError 10035"then return err end
			success = (success)or("")
			client.receive = client.receive..success
			for i in all(client.send) do
				local success,err = client.client:write(i)
				if err then deli(Sbuffer,find_indexs("client",client,Sbuffer)[1])end
			end
			client.send={}
			local split_buffer = split(client.receive,delimiter)
			for i=1,#split_buffer-1 do
				add(cmdbufferS,{msg=split_buffer[i],addr=client.addr})
			end
			client.receive = split_buffer[#split_buffer]
		end
	end
end

cmd_functionsS = {
	["chtmsg"] = function(msg)
		Schannels[":main:"]=Schannels[":main:"]..msg
		for i in all(find_indexs("channel",":main:",Sbuffers))do
			add(Sbuffers[i].send,pod({typ="chtpsh",msg=Schannels[":main:"]},0x6)..delimiter)
		end
	end
}

function Scmdhandler()
	for _,i in pairs(cmdbufferS)do
		local cmd = unpod(i.msg)
		cmd_functionsS[cmd.typ](cmd.msg)
	end
	cmdbufferS = {}
end

function find_indexs(val_name,val,tbl)
	local results = {}
	for _,i in pairs(tbl)do
		if i[val_name]==val then add(results,_)end
	end
	return results
end

