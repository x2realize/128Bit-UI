-- // CONFIG
local FONT      = Font.new("rbxassetid://12187360881", Enum.FontWeight.Regular)
local FONT_BOLD = Font.new("rbxassetid://12187360881", Enum.FontWeight.Bold)

-- Constants.
local BASE_URL = "https://128bit.online/main/eiei/"
local ICON_URL = "rbxthumb://type=GameIcon&id=%s&w=256&h=256"

local CONFIG = {
	TITLE       = "128B!t OFFICIAL",
	LOGO_ID     = "rbxassetid://97177675697505",
	WINDOW_SIZE = UDim2.new(0, 580, 0, 360),
	WINDOW_POS  = UDim2.new(0.5, -290, 0.5, -180),
	SCRIPTS = {
		{ name = "Murder Mystery 2", id = 66654135, file = "MM2.lua", funcs = {"Silent Aim", "Kill All", "Teleport", "ESP Players", "Auto farm", "And more"} },
		{ name = "RUNAWAY", id = 7585140258, file = "Runaway.lua", funcs = {"Auto Farm", "Auto Loot", "Auto Sell", "Kill Aura", "Esp", "Silent Aim", "And more"} },
		{ name = "Survivor The Killer", id = 1489026993, file = "STK.lua", funcs = {"Auto Kill", "Auto Heal", "Auto Gate", "Auto Farm", "Esp", "Speed hack", "And more"} },
		{ name = "Hunting Together", id = 10769401924, file = "HTGT.lua", funcs = {"Auto Farm", "Auto Skill", "Auto College", "Auto Sell", "And more"} },
		{ name = "[FPS]ONE TAB", id = 9294074907, file = "ONETAB.lua", funcs = {"Aim", "ESP", "Movement"} },
    { name = "Prison Life", id = 9294074907, file = "PSL.lua", funcs = {"Silent Aim", "Invisible", "ESP", "andmore"} },
	}
}

-- Build a loader that fetches the file from BASE_URL and runs it.
local function makeExec(file)
	return function()
		local response = request({ Url = BASE_URL .. file, Method = "GET" })
		assert(response.Success, "HTTP " .. tostring(response.StatusCode))
		assert(loadstring(response.Body))()
	end
end

-- Fill icon and exec from id and file.
for _, data in ipairs(CONFIG.SCRIPTS) do
	data.icon = ICON_URL:format(data.id)
	data.exec = makeExec(data.file)
end
