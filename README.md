## Flipkart homebrew taps

This repository maintains all official homebrew taps available in flipkart. 

#### Installing a formula

> Name of the formula will be the same as the ruby file name for it 

```bash
brew tap flipkart-incubator/taps
brew trust --formula flipkart-incubator/taps/jumphost   # Homebrew >= 7 requires tap trust
brew install flipkart-incubator/taps/jumphost
```

See [Tap Trust](https://docs.brew.sh/Tap-Trust) for details.