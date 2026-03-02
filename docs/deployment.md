# SUISAZ Deployment Guide (Sui Mainnet)

## 1) Prerequisites
- Sui CLI installed
- Mainnet selected
- Sufficient SUI gas in deployer wallet

## 2) Verify environment
```bash
sui --version
sui client envs
sui client switch --env mainnet
sui client active-env
sui client active-address
sui client balance
```

## 3) Build package
```bash
cd suisaz-contract
sui move build
```

## 4) Publish package
```bash
sui client publish --gas-budget 200000000
```

Record from output:
- `PACKAGE_ID`
- Currency object ID created by `init`
- MetadataCap object ID

## 5) Finalize coin registry registration (OTW flow)
```bash
sui client ptb \
  --assign @<CURRENCY_OBJECT_ID> currency \
  --move-call 0x2::coin_registry::finalize_registration <PACKAGE_ID>::suisaz::SUISAZ @0xc currency \
  --gas-budget 200000000
```

## 6) Post-deploy checks
```bash
sui client balance
sui client coins
```

## 7) Public metadata hosting
- Upload `metadata/metadata.json` to:
  - `https://suisaz.com/metadata.json`
- Verify:
```bash
curl -I https://suisaz.com/logo.png
curl -I https://suisaz.com/metadata.json
```
