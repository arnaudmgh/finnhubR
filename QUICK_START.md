# Quick Start Guide

## Installation

1. Make sure you have R (>= 4.0) installed
2. Install required dependencies:

```r
install.packages(c("R6", "httr", "jsonlite"))
```

3. Install finnhubR from source:

```r
# From within the package directory
install.packages(".", repos = NULL, type = "source")

# Or using devtools
devtools::install()
```

## Get Your API Key

1. Sign up for a free account at [Finnhub.io](https://finnhub.io/register)
2. Get your API key from the [dashboard](https://finnhub.io/dashboard)

## Basic Usage

### Initialize the Client

```r
library(finnhubR)

client <- Client$new(api_key = "your_api_key_here")
```

### Get Stock Quote

```r
# Real-time quote for Apple
quote <- client$quote("AAPL")
print(quote)
# Output: List with c (current price), h (high), l (low), o (open), pc (previous close), t (timestamp)
```

### Get Historical Data

```r
# Get daily candles for the last 10 days
# Note: Convert dates to UNIX timestamps
from_date <- as.numeric(as.POSIXct("2024-11-01"))
to_date <- as.numeric(as.POSIXct("2024-11-10"))

candles <- client$stock_candles("AAPL", "D", from_date, to_date)

# Convert to data frame
df <- data.frame(
  date = as.POSIXct(candles$t, origin = "1970-01-01"),
  open = candles$o,
  high = candles$h,
  low = candles$l,
  close = candles$c,
  volume = candles$v
)
print(df)
```

### Get Company Information

```r
# Company profile
profile <- client$company_profile2(symbol = "AAPL")
print(profile)

# Company peers
peers <- client$company_peers("AAPL")
print(peers)

# Company news
news <- client$company_news("AAPL", from = "2024-11-01", to = "2024-11-10")
print(length(news))  # Number of articles
```

### Get Financial Data

```r
# Basic financials
financials <- client$company_basic_financials("AAPL", "all")
print(names(financials))

# Earnings
earnings <- client$company_earnings("AAPL", limit = 5)
print(earnings)

# Revenue estimates
revenue_est <- client$company_revenue_estimates("AAPL", freq = "quarterly")
print(revenue_est)
```

### Working with Crypto and Forex

```r
# Crypto exchanges
exchanges <- client$crypto_exchanges()
print(exchanges)

# Crypto symbols on Binance
symbols <- client$crypto_symbols("BINANCE")
print(head(symbols, 5))

# Forex rates
rates <- client$forex_rates(base = "USD")
print(rates)
```

## Error Handling

```r
# The client will raise exceptions for API errors
tryCatch({
  client <- Client$new(api_key = "invalid_key")
  data <- client$quote("AAPL")
}, error = function(e) {
  cat("Error:", conditionMessage(e), "\n")
})
```

## Tips

1. **Rate Limits**: Free accounts have rate limits. Check [Finnhub pricing](https://finnhub.io/pricing) for details.

2. **Date Formats**: Most date parameters use "YYYY-MM-DD" format, but candle data uses UNIX timestamps.

3. **Parameter Names**: Parameters with "from" use `from` (not `_from` like in Python).

4. **Data Conversion**: API responses are R lists. Convert to data frames for easier analysis:

```r
# Using base R
df <- do.call(rbind, lapply(response, as.data.frame))

# Using tidyverse
library(dplyr)
library(purrr)
df <- map_dfr(response, as_tibble)
```

## Next Steps

- Check `examples.R` for more comprehensive examples
- Read the full API documentation at https://finnhub.io/docs/api
- Explore the package documentation with `?Client`

## Support

- API issues: https://finnhub.io/docs/api
- Package issues: Create an issue on GitHub
