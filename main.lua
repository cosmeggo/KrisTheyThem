KrisThem = SMODS.current_mod

--ATLASES
SMODS.Atlas({
    key = "modicon",
    path = "ModIcon.png",
    px = 34,
    py = 34,
    atlas_table = "ASSET_ATLAS"
})

SMODS.Atlas({
    key = "balatro",
    path = "balatro.png",
    px = 333,
    py = 216,
    prefix_config = { key = false },
    atlas_table = "ASSET_ATLAS"
})


SMODS.Atlas({
    key = "KrisJokers",
    path = "KrisJokers.png",
    px = 71,
    py = 95,
    atlas_table = "ASSET_ATLAS"
})

local https = require"SMODS.https"

KrisThem.count_citations = function ()
    local time = os.time()
    local time_since = time - (KrisThem.config.last_check or 0)
    if time_since < 60 then --Don't accidentally DDoS the wiki, limit rate to 1 check per minute max
        return KrisThem.config.citation_count
    end
    KrisThem.config.last_check = time

    local url = "https://deltarune.wiki/w/Kris"
    local code,page = https.request(url)


    if tostring(code) == "200" then
        local _,count = string.gsub(page, '"cite_ref[^"]-pronoun[^"]-%-0"', "%0")
        KrisThem.config.citation_count = count
    end
    return KrisThem.config.citation_count
end

--loading src files
assert(SMODS.load_file("src/challenges.lua"))()
assert(SMODS.load_file("src/jokers.lua"))()

--- Main Menu Colours (Credit to Cryptid and JoyousSpring)
local game_main_menu_ref = Game.main_menu
function Game:main_menu(change_context)
    local ret = game_main_menu_ref(self, change_context)

    local colours = { c1 = HEX("f7c757"), c2 = HEX("502885") }
    G.SPLASH_BACK:define_draw_steps({
        {
            shader = "splash",
            send = {
                { name = "time",       ref_table = G.TIMERS, ref_value = "REAL_SHADER" },
                { name = "vort_speed", val = 0.4 },
                { name = "colour_1",   ref_table = colours,  ref_value = "c1" },
                { name = "colour_2",   ref_table = colours,  ref_value = "c2" },
            },
        },
    })
    return ret
end

-- Credit to NopeTooFast
SMODS.current_mod.menu_cards = function()
    return {
        { key = 'j_kris_kris' },
        remove_original = true
    }
end