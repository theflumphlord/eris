--[[pod_format="raw",created="2026-08-21 06:23:04",modified="2026-12-01 01:50:12",revision=212]]
function load_code(path)
	if fstat(loading.."/"..path)=="file" then include(loading.."/"..path)end
end

err = ""

loading = "server"
foreach(ls("server"),load_code)

function _init()
	S_init()
end

function _update()
	handle_Ssock()
	Scmdhandler()
end

on_event("close",function()for i in all(Sbuffers)do i.client:close()end Ssock:close()end)