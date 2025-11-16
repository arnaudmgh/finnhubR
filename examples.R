library(finnhubR)

# Initialize client with your API key
# Get a free API key at https://finnhub.io/register
client <- Client$new(api_key = "YOUR_API_KEY_HERE")

# Example 1: Get real-time quote
quote_data <- client$quote("AAPL")
cat("\n=== Real-time Quote for AAPL ===\n")
print(quote_data)

# Example 2: Get company profile
profile <- client$company_profile2(symbol = "AAPL")
cat("\n=== Company Profile for AAPL ===\n")
print(profile)

# Example 3: Get stock candles (daily OHLC data)
# Using UNIX timestamps: from 2020-06-01 to 2020-06-10
candles <- client$stock_candles("AAPL", "D", 1590988249, 1591852249)
cat("\n=== Stock Candles for AAPL ===\n")
print(candles)

# Convert candles to data frame for easier analysis
if (!is.null(candles$t)) {
  candle_df <- data.frame(
    timestamp = as.POSIXct(candles$t, origin = "1970-01-01"),
    open = candles$o,
    high = candles$h,
    low = candles$l,
    close = candles$c,
    volume = candles$v
  )
  cat("\n=== Candles as Data Frame ===\n")
  print(candle_df)
}

# Example 4: Get company news
news <- client$company_news("AAPL", from = "2024-11-01", to = "2024-11-15")
cat("\n=== Recent News for AAPL ===\n")
if (length(news) > 0) {
  cat(sprintf("Found %d news articles\n", length(news)))
  # Print first article
  if (length(news) >= 1) {
    cat("\nFirst article:\n")
    print(news[[1]])
  }
} else {
  cat("No news found\n")
}

# Example 5: Get company earnings
earnings <- client$company_earnings("TSLA", limit = 5)
cat("\n=== Recent Earnings for TSLA ===\n")
print(earnings)

# Example 6: Get recommendation trends
recommendations <- client$recommendation_trends("AAPL")
cat("\n=== Recommendation Trends for AAPL ===\n")
print(recommendations)

# Example 7: Get crypto data
crypto_symbols <- client$crypto_symbols("BINANCE")
cat("\n=== Crypto Symbols on BINANCE (first 5) ===\n")
if (length(crypto_symbols) > 0) {
  print(crypto_symbols[1:min(5, length(crypto_symbols))])
}

# Example 8: Get forex rates
forex_rates <- client$forex_rates(base = "USD")
cat("\n=== Forex Rates (USD base) ===\n")
print(forex_rates)

# Example 9: Get economic calendar
econ_calendar <- client$calendar_economic(from = "2024-11-01", to = "2024-11-15")
cat("\n=== Economic Calendar ===\n")
if (length(econ_calendar$economicCalendar) > 0) {
  cat(sprintf("Found %d economic events\n", length(econ_calendar$economicCalendar)))
} else {
  cat("No economic events found\n")
}

# Example 10: Get ETF profile
etf_profile <- client$etfs_profile("SPY")
cat("\n=== ETF Profile for SPY ===\n")
print(etf_profile)

cat("\n=== Examples completed ===\n")
