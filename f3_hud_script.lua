-- Payday 2 BLT script: press F3 to show green HUD text "Script".
local F3_KEY = Idstring("f3")
local HUD_TEXT_NAME = "f3_script_hud_text"

local function ensure_hud_text()
	if not managers.hud then
		return nil
	end

	local hud = managers.hud:script(PlayerBase.PLAYER_INFO_HUD_PD2)

	if not hud or not hud.panel then
		return nil
	end

	local panel = hud.panel
	local text = panel:child(HUD_TEXT_NAME)

	if not text then
		text = panel:text({
			name = HUD_TEXT_NAME,
			text = "Script",
			font = tweak_data.hud.medium_font_noshadow,
			font_size = 28,
			color = Color.green,
			align = "center",
			vertical = "center",
			layer = 100
		})
		text:set_center_x(panel:w() / 2)
		text:set_center_y(panel:h() / 3.2)
		text:set_visible(false)
	end

	return text
end

local function show_hud_text()
	local text = ensure_hud_text()

	if not text then
		return
	end

	text:set_visible(true)
	text:set_alpha(1)
	text:stop()
	text:animate(function(o)
		local duration = 2
		local t = 0

		while t < duration do
			local dt = coroutine.yield()
			t = t + dt
		end

		o:set_visible(false)
	end)
end

Hooks:Add("GameSetupUpdate", "F3HudScriptUpdate", function(t, dt)
	if Input:keyboard():pressed(F3_KEY) then
		show_hud_text()
	end
end)
