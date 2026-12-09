--[[pod_format="raw",created="2026-12-02 23:49:12",modified="2026-12-03 02:30:26",revision=3]]
DTvals = {LT=t(),DT=0}

function updateDT()
	DTvals.DT=t()-DTvals.LT
	DTvals.LT=t()
end