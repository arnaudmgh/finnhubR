# finnhubR

R client for [Finnhub Stock API](https://finnhub.io/docs/api)

## Installation

You can install the development version from GitHub:

```r
# install.packages("devtools")
devtools::install_github("yourusername/finnhubR")
```

## Getting Started

```r
library(finnhubR)

# Setup client
client <- Client$new(api_key = "YOUR_API_KEY")

# Get real-time quote
quote_data <- client$quote("AAPL")
print(quote_data)

# Get company profile
profile <- client$company_profile2(symbol = "AAPL")
print(profile)

# Get stock candles/OHLC data
candles <- client$stock_candles("AAPL", "D", 1590988249, 1591852249)
print(candles)

# Convert to data frame (if needed)
library(dplyr)
library(tidyr)

candle_df <- as.data.frame(candles)
# Or manually construct:
# candle_df <- data.frame(
#   timestamp = candles$t,
#   open = candles$o,
#   high = candles$h,
#   low = candles$l,
#   close = candles$c,
#   volume = candles$v
# )
```

## Examples

### Stock Data

```r
# Company basics
client$aggregate_indicator("AAPL", "D")
client$company_basic_financials("AAPL", "all")
client$company_earnings("TSLA", limit = 5)
client$company_eps_estimates("AMZN", freq = "quarterly")
client$company_executive("AAPL")

# Company news and analysis
client$company_news("AAPL", from = "2020-06-01", to = "2020-06-10")
client$company_peers("AAPL")
client$news_sentiment("AAPL")

# Financial data
client$financials("AAPL", "bs", "annual")
client$financials_reported(symbol = "AAPL", freq = "annual")
client$company_revenue_estimates("TSLA", freq = "quarterly")

# Ownership and insider data
client$fund_ownership("AMZN", limit = 5)
client$ownership("AAPL", limit = 5)
client$stock_insider_transactions("AAPL", "2021-01-01", "2021-03-01")
client$stock_insider_sentiment("AAPL", "2021-01-01", "2022-03-01")

# Stock lists and symbols
stock_symbols <- client$stock_symbols("US")
head(stock_symbols, 5)
```

### Market Data and Technical Analysis

```r
# Price targets and recommendations
client$price_target("AAPL")
client$recommendation_trends("AAPL")
client$upgrade_downgrade(symbol = "AAPL", from = "2020-01-01", to = "2020-06-30")

# Technical indicators
client$pattern_recognition("AAPL", "D")
client$support_resistance("AAPL", "D")
client$technical_indicator(
  symbol = "AAPL",
  resolution = "D",
  from = 1583098857,
  to = 1584308457,
  indicator = "rsi",
  indicator_fields = list(timeperiod = 3)
)

# Dividends and splits
client$stock_dividends("KO", from = "2019-01-01", to = "2020-01-01")
client$stock_basic_dividends("KO")
client$stock_splits("AAPL", from = "2000-01-01", to = "2020-01-01")
```

### Alternative Assets

```r
# Crypto
client$crypto_exchanges()
client$crypto_symbols("BINANCE")
client$crypto_candles("BINANCE:BTCUSDT", "D", 1590988249, 1591852249)
client$crypto_profile("BTC")

# Forex
client$forex_exchanges()
client$forex_rates(base = "USD")
client$forex_symbols("OANDA")
client$forex_candles("OANDA:EUR_USD", "D", 1590988249, 1591852249)
```

### ETFs and Mutual Funds

```r
# ETFs
client$etfs_profile("SPY")
client$etfs_profile(isin = "US78462F1030")
client$etfs_holdings("SPY")
client$etfs_sector_exp("SPY")
client$etfs_country_exp("SPY")

# Mutual Funds
client$mutual_fund_profile("VTSAX")
client$mutual_fund_profile(isin = "US9229087286")
client$mutual_fund_holdings("VTSAX")
client$mutual_fund_sector_exp("VTSAX")
client$mutual_fund_country_exp("VTSAX")
```

### Economic Data and Calendars

```r
# Economic data
client$country()
client$economic_code()
client$economic_data("MA-USA-656880")
client$calendar_economic("2021-01-01", "2021-01-07")

# Event calendars
client$earnings_calendar(from = "2020-06-10", to = "2020-06-30", 
                        symbol = "", international = FALSE)
client$ipo_calendar(from = "2020-05-01", to = "2020-06-01")
client$fda_calendar()

# COVID-19
client$covid19()
```

### Filings and Documents

```r
# SEC filings
client$filings(symbol = "AAPL", from = "2020-01-01", to = "2020-06-11")
client$sec_sentiment_analysis("0000320193-20-000052")
client$sec_similarity_index("AAPL")

# International filings
client$international_filings("RY.TO")
client$international_filings(country = "GB")

# Transcripts
client$transcripts_list("AAPL")
client$transcripts("AAPL_162777")
```

### Indices and Constituents

```r
# Index data
client$indices_const(symbol = "^GSPC")
client$indices_hist_const(symbol = "^GSPC")
```

### Additional Data

```r
# Social and alternative data
client$stock_social_sentiment("GME")
client$stock_investment_theme("financialExchangesData")
client$stock_supply_chain("AAPL")
client$stock_revenue_breakdown("AAPL")

# ESG and quality scores
client$company_esg_score("AAPL")
client$company_earnings_quality_score("AAPL", "quarterly")

# Government data
client$stock_uspto_patent("AAPL", "2021-01-01", "2021-12-31")
client$stock_visa_application("AAPL", "2021-01-01", "2022-06-15")
client$stock_lobbying("AAPL", "2021-01-01", "2022-06-15")
client$stock_usa_spending("LMT", "2021-01-01", "2022-06-15")
client$congressional_trading("AAPL", "2020-01-01", "2023-03-31")

# Institutional data
client$institutional_profile()
client$institutional_portfolio(cik = "1000097", from = "2022-01-01", to = "2022-10-07")
client$institutional_ownership("TSLA", "", from = "2022-01-01", to = "2022-10-07")

# Bonds
client$bond_profile(isin = "US912810TD00")
client$bond_price("US912810TD00", 1590988249, 1649099548)
client$bond_yield_curve("10y")

# Market status
client$market_holiday(exchange = "US")
client$market_status(exchange = "US")

# Other
client$symbol_lookup("apple")
client$last_bid_ask("AAPL")
client$sector_metric("NA")
client$price_metrics(symbol = "AAPL", date = "2022-01-01")
```

## API Documentation

For detailed API documentation, visit: https://finnhub.io/docs/api

## License

Apache License 2.0

## Version

- API version: 1.0.0
- Package version: 0.1.0

This R package is based on the official [finnhub-python](https://github.com/Finnhub-Stock-API/finnhub-python) client.
