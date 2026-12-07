-- Kris
SMODS.Joker {
    key = "kris",
    config = { extra = { chips = 2, citations = KrisThem.count_citations() or 74} },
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
        if context.joker_main then
            card.ability.extra.citations = KrisThem.count_citations()

            return {
                chips = card.ability.extra.chips * card.ability.extra.citations
            }
        end
    end,
}