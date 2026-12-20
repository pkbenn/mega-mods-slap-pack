// Mega-Mods-Slap-Pack server tweaks (added 2026-12-20).

// FTB Ultimine breaks every block after the first one instantly, so one swing could chew through 64 blocks of
// base armor. Defensive blocks must be broken one at a time.
ServerEvents.tags('block', event => {
    event.add('ftbultimine:excluded_blocks', /^securitycraft:/)
    event.add('ftbultimine:excluded_blocks', [
        'middlemanagement:company_alloy_block',
        'middlemanagement:enriched_company_alloy_block',
        'middlemanagement:company_alloy_glass',
        'middlemanagement:enriched_company_alloy_glass',
        'middlemanagement:company_door'
    ])
})
