
local S = logistica.TRANSLATOR
local function L(s) return "elepower_dynamics:"..S end

local itemstrings = logistica.itemstrings
local elepower = minetest.get_modpath("elepower_dynamics")

assert(type(itemstrings) == "table")



local etching_acid_texture = "elepower_etching_acid.png"


local liq = logistica.liquids
liq.etching_acid = "etching_acid"


liq.name_to_description = {
  [liq.etching_acid] = "Etching Acid",
}
liq.name_to_texture = {
  [liq.etching_acid] = etching_acid_texture
}
liq.name_to_light = {
 [liq.etching_acid] = 0
}
liq.name_to_source_block = {
  [liq.etching_acid] = "elepower_dynamics:etching_acid_source"
}

function logistica.compat_register_elepower_acid()
    if elepower then
        logistica.register_reservoir(liq.etching_acid,S("Etching Acid"),"elepower_dynamics:bucket_etching_acid",etching_acid_texture,liq.name_to_source_block["etching_acid"])
        logistica.reservoir_register_names(liq.etching_acid, "elepower_dynamics:bucket_etching_acid",logistica.itemstrings.empty_bucket,S("Etching Acid"),etching_acid_texture,liq.name_to_source_block["etching_acid"])
    end
end


