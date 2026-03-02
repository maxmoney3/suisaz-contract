module suisaz::suisaz {
    use std::string::String;
    use sui::coin_registry;
    use sui::transfer;
    use sui::tx_context::TxContext;

    /// One-Time Witness for coin initialization
    public struct SUISAZ has drop {}

    /// 6 decimals
    const DECIMALS: u8 = 6;

    /// 1,000,000,000 SAZ * 10^6 = 1,000,000,000,000,000
    const TOTAL_SUPPLY: u64 = 1_000_000_000_000_000;

    fun init(witness: SUISAZ, ctx: &mut TxContext) {
        let (mut currency, mut treasury_cap) = coin_registry::new_currency_with_otw(
            witness,
            DECIMALS,
            b"SAZ".to_string(),
            b"SUISAZ".to_string(),
            b"SUISAZ (SAZ) is a fixed-supply digital asset deployed on the Sui blockchain. The total supply is permanently capped at 1,000,000,000 SAZ with no minting or burning functionality. Designed as a transparent and utility-driven ecosystem token within the Sui network.".to_string(),
            b"https://suisaz.com/logo.png".to_string(),
            ctx,
        );

        // Mint once
        let minted = treasury_cap.mint(TOTAL_SUPPLY, ctx);

        // Lock supply permanently
        currency.make_supply_fixed(treasury_cap);

        // Finalize registration object (MetadataCap)
        let metadata_cap = currency.finalize(ctx);

        let sender = ctx.sender();
        transfer::public_transfer(minted, sender);
        transfer::public_transfer(metadata_cap, sender);
    }
}
