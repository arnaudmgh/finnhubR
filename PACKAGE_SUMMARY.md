# finnhubR Package Summary

## Overview
This is a complete R implementation of the finnhub-python package, providing access to the Finnhub Stock API.

## Package Structure

```
finnhubR/
├── DESCRIPTION              # Package metadata and dependencies
├── NAMESPACE               # Exported functions and imports
├── LICENSE                 # Apache License 2.0
├── README.md              # Main documentation
├── CHANGELOG.md           # Version history
├── QUICK_START.md         # Quick start guide
├── examples.R             # Usage examples
├── R/
│   ├── finnhubR-package.R # Package documentation
│   ├── exceptions.R       # Exception classes
│   └── finnhub-client.R   # Main Client class
└── tests/
    ├── testthat.R
    └── testthat/
        └── test-client.R  # Unit tests
```

## Key Components

### 1. Client Class (R6)
Main interface to the Finnhub API with 100+ methods covering:
- Stock data and quotes
- Company information
- Financial statements
- News and sentiment
- Crypto and forex
- ETFs and mutual funds
- Economic data
- Technical analysis
- And much more...

### 2. Exception Classes
- `FinnhubAPIException`: For API errors
- `FinnhubRequestException`: For request errors

### 3. Documentation
- Comprehensive README with examples
- Quick start guide
- API method documentation
- Example scripts

## Key Differences from Python Version

1. **R6 Classes**: Uses R6 instead of Python classes
2. **httr**: Uses httr package instead of requests
3. **Parameter Names**: Uses `from` instead of `_from` (R doesn't require the underscore)
4. **Return Values**: Returns R lists instead of Python dicts
5. **Boolean Handling**: Converts R logicals to JSON-compatible strings

## Installation

```r
# Install dependencies
install.packages(c("R6", "httr", "jsonlite"))

# Install from source
install.packages(".", repos = NULL, type = "source")
```

## Basic Usage

```r
library(finnhubR)

# Create client
client <- Client$new(api_key = "your_api_key")

# Get quote
quote <- client$quote("AAPL")

# Get company profile
profile <- client$company_profile2(symbol = "AAPL")

# Get stock candles
candles <- client$stock_candles("AAPL", "D", 1590988249, 1591852249)
```

## API Coverage

The package implements all major endpoints from the Python version:

### Stock Market Data (40+ methods)
- Quotes, candles, splits, dividends
- Company profiles, peers, executives
- Financials, earnings, estimates
- Recommendations, targets
- Ownership, insider trading
- And more...

### Alternative Assets (10+ methods)
- Crypto exchanges, symbols, candles
- Forex rates, symbols, candles

### Funds (10+ methods)
- ETF profiles, holdings, exposures
- Mutual fund profiles, holdings, exposures

### Economic & Calendar (8+ methods)
- Economic data and codes
- Earnings calendar
- IPO calendar
- Economic calendar

### News & Sentiment (5+ methods)
- General news
- Company news
- News sentiment

### Technical Analysis (4+ methods)
- Pattern recognition
- Support/resistance
- Technical indicators
- Aggregate indicators

### Filings & Documents (10+ methods)
- SEC filings
- International filings
- Transcripts
- SEC sentiment and similarity

### Indices & Constituents (2+ methods)
- Current constituents
- Historical constituents

### Additional Data (20+ methods)
- ESG scores
- Social sentiment
- Supply chain
- Patents, visas
- Lobbying, government spending
- Congressional trading
- Institutional holdings
- Bonds
- Market status

## Testing

Run tests with:

```r
devtools::test()
# or
testthat::test_dir("tests/testthat")
```

## Version Info
- Package version: 0.1.0
- API version: 1.0.0
- Based on: finnhub-python v2.4.25

## License
Apache License 2.0

## Resources
- API Documentation: https://finnhub.io/docs/api
- Get API Key: https://finnhub.io/register
- Python Version: https://github.com/Finnhub-Stock-API/finnhub-python
