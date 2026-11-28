local materials = xcompat.materials

pipeworks.bm_compat = {}

if core.get_modpath("basic_materials") then
	-- Prefer basic_materials.
	pipeworks.bm_compat.sheet = "basic_materials:plastic_sheet"
	pipeworks.bm_compat.gear = "basic_materials:gear_steel"
else
	-- Use alternative materials.
	-- We use Glass Pane instead of plastic sheet.
	if core.get_modpath("xpanes") then
		pipeworks.bm_compat.sheet = "xpanes:pane_flat"
	elseif core.get_modpath("mcl_panes") then
		pipeworks.bm_compat.sheet = "mcl_panes:pane_natural_flat"
	else
		-- For unknown games, we just use Glass from xcompat.
		pipeworks.bm_compat.sheet = materials.glass
	end
	-- Use diamond as alternative grinding component.
	pipeworks.bm_compat.gear = materials.diamond
end

core.debug("[pipeworks] sheet:", pipeworks.bm_compat.sheet, "gear:", pipeworks.bm_compat.gear)
