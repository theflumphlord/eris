--[[pod_format="raw",created="2026-08-23 04:37:28",modified="2026-11-29 04:36:08",revision=6]]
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
end

function _draw()
	cls()
	drawGUI()
end