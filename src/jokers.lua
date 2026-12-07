-- Kris
local init_amt = KrisThem.count_citations() or 74
SMODS.Joker {
    key = "kris",
    config = { extra = { chips = 2, citations = init_amt, old_amt = init_amt} },
    pos = { x = 0, y = 0 },
    pronouns = "they_them",
    cost = 5,
    rarity = 1,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'KrisJokers',

    loc_vars = function(self, info_queue, card)
        card.ability.extra.citations = KrisThem.count_citations()

        return { vars = { card.ability.extra.chips, card.ability.extra.citations, card.ability.extra.chips * card.ability.extra.citations } }
    end,

    calculate = function(self, card, context)
        if context.before then
            local new_amt = KrisThem.count_citations()
            card.ability.extra.citations = new_amt
            if card.ability.extra.old_amt < new_amt then
                card.ability.extra.old_amt = new_amt
                return {
                    message = localize("k_upgrade_ex")
                }
            elseif card.ability.extra.old_amt > new_amt then
                card.ability.extra.old_amt = new_amt
                return {
                    message = localize("k_downgrade_ex")
                }
            end
        end

        if context.joker_main then
            return {
                chips = card.ability.extra.chips * card.ability.extra.citations
            }
        end
    end,
}