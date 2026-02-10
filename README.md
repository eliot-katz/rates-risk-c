# rates-risk-c

Fixed income mini-engine in C:
- build discount curve from nodes (zero rates / discount factors)
- price bonds
- compute DV01, modified duration, convexity
- portfolio aggregation + hedging

## Build
```bash
make
./build/rates --help
