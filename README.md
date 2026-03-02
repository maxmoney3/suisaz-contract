# SUISAZ Contract (SAZ)

Official Sui Move package for **SUISAZ (SAZ)**.

## Token Spec
- Name: `SUISAZ`
- Symbol: `SAZ`
- Chain: `Sui Mainnet`
- Decimals: `6`
- Total Supply: `1,000,000,000 SAZ`
- Supply Model: `Fixed` (mint once, TreasuryCap consumed)
- Icon URL: `https://suisaz.com/logo.png`

## Repository Structure
```
suisaz-contract/
├── Move.toml
├── README.md
├── LICENSE
├── .gitignore
├── sources/
│   └── suisaz.move
├── metadata/
│   └── metadata.json
└── docs/
    └── deployment.md
```

## Build
```bash
sui move build
```

## Security Notes
- Do not store mnemonic/private key in this repo.
- Signing should be done via local Sui keystore / wallet.

## License
MIT
