--[[pod_format="raw",created="2026-11-25 23:11:11",modified="2026-12-07 02:48:36",revision=83]]
--client

delimiter="|"

function C_init(ip,port)
	if Csock then Csock:close()end
	Csock,err = socket("tcp://"..ip..":"..port)
	if Csock then notify_user("\fbconnected to server!")else notify_user("\f8could not connect to server: \f7"..err)end
end

Cbuffer = {send={},receive=""}
cmdbufferC = {}

function handle_Csock()
	if Csock then
		local success,err = Csock:read()
		if type(err)=="string"and err!="WSAGetLastError 10035"then notify_user(err)return err end
		if (Csock:status()!="ready")and(Csock:status()!="closed")then notify_user("session forcibly ended. status: "..Csock:status())Csock:close()end
		success = (success)or("")
		Cbuffer.receive = Cbuffer.receive..success
		for i in all(Cbuffer.send) do
			local success,err = Csock:write(i)
			if err then return err end
		end
		Cbuffer.send = {}
		local split_buffer = split(Cbuffer.receive,delimiter)
		for i=1,#split_buffer-1 do
			add(cmdbufferC,{msg=split_buffer[i]})
		end
		Cbuffer.receive = split_buffer[#split_buffer]
	end
end

cmd_functionsC = {
	["chtpsh"] = function(msg)
		chat = msg
	end
}

function Ccmdhandler()
	for _,i in pairs(cmdbufferC)do
		local cmd = unpod(i.msg)
		cmd_functionsC[cmd.typ](cmd.msg)
	end
	cmdbufferC = {}
end