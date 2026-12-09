--[[pod_format="raw",created="2026-08-23 04:37:28",modified="2026-12-08 23:32:16",revision=9]]
function load_code(path)
	if fstat(loading.."/"..path)=="file" then include(loading.."/"..path)end
end

err = ""

loading = "client"
foreach(ls("client"),load_code)

function _init()
end

function _update()
	updateGUI()
	handle_Csock()
	Ccmdhandler()
	updateDT()
end

function _draw()
	cls()
	drawGUI()
end