#' Finnhub API Client
#'
#' @description
#' R6 class for interacting with the Finnhub Stock API.
#'
#' @export
#' @examples
#' \dontrun{
#' client <- Client$new(api_key = "your_api_key")
#' quote_data <- client$quote("AAPL")
#' profile <- client$company_profile2(symbol = "AAPL")
#' candles <- client$stock_candles("AAPL", "D", 1590988249, 1591852249)
#' }
Client <- R6::R6Class(
  "Client",
  public = list(
    #' @field api_url Base API URL
    api_url = "https://api.finnhub.io/api/v1",
    
    #' @field default_timeout Default timeout for requests
    default_timeout = 10,
    
    #' @description
    #' Create a new Finnhub API client
    #' @param api_key Your Finnhub API key
    #' @param proxies Optional proxy configuration (currently not implemented)
    initialize = function(api_key, proxies = NULL) {
      private$api_key_value <- api_key
      if (!is.null(proxies)) {
        warning("Proxy support not yet implemented in R client")
      }
    },
    
    #' @description
    #' Get the current API key
    get_api_key = function() {
      private$api_key_value
    },
    
    #' @description
    #' Set a new API key
    #' @param token New API key
    set_api_key = function(token) {
      private$api_key_value <- token
      invisible(self)
    },
    
    # Stock Endpoints
    
    #' @description
    #' Get real-time quote data for a symbol
    #' @param symbol Stock symbol
    quote = function(symbol) {
      private$get_request("quote", list(symbol = symbol))
    },
    
    #' @description
    #' Get company profile (legacy)
    #' @param ... Additional parameters (symbol, isin, cusip)
    company_profile = function(...) {
      params <- list(...)
      private$get_request("stock/profile", params)
    },
    
    #' @description
    #' Get company profile 2
    #' @param ... Additional parameters (symbol, isin, cusip)
    company_profile2 = function(...) {
      params <- list(...)
      private$get_request("stock/profile2", params)
    },
    
    #' @description
    #' Get aggregate indicators
    #' @param symbol Stock symbol
    #' @param resolution Supported resolution includes 1, 5, 15, 30, 60, D, W, M
    aggregate_indicator = function(symbol, resolution) {
      private$get_request("scan/technical-indicator", 
                         list(symbol = symbol, resolution = resolution))
    },
    
    #' @description
    #' Get stock candles/OHLC data
    #' @param symbol Stock symbol
    #' @param resolution Supported resolution includes 1, 5, 15, 30, 60, D, W, M
    #' @param from UNIX timestamp (from date)
    #' @param to UNIX timestamp (to date)
    #' @param ... Additional parameters
    stock_candles = function(symbol, resolution, from, to, ...) {
      params <- c(list(symbol = symbol, resolution = resolution, 
                      from = from, to = to), list(...))
      private$get_request("stock/candle", params)
    },
    
    #' @description
    #' Get company peers
    #' @param symbol Stock symbol
    company_peers = function(symbol) {
      private$get_request("stock/peers", list(symbol = symbol))
    },
    
    #' @description
    #' Get company basic financials
    #' @param symbol Stock symbol
    #' @param metric Metric type (all, margin, etc.)
    company_basic_financials = function(symbol, metric) {
      private$get_request("stock/metric", list(symbol = symbol, metric = metric))
    },
    
    #' @description
    #' Get financial statements
    #' @param symbol Stock symbol
    #' @param statement Statement type (bs, ic, cf)
    #' @param freq Frequency (annual, quarterly)
    #' @param preliminary Include preliminary data
    financials = function(symbol, statement, freq, preliminary = "") {
      private$get_request("stock/financials", 
                         list(symbol = symbol, statement = statement, 
                              freq = freq, preliminary = preliminary))
    },
    
    #' @description
    #' Get financials as reported
    #' @param ... Additional parameters
    financials_reported = function(...) {
      params <- list(...)
      private$get_request("stock/financials-reported", params)
    },
    
    #' @description
    #' Get company earnings
    #' @param symbol Stock symbol
    #' @param limit Limit number of results
    company_earnings = function(symbol, limit = NULL) {
      private$get_request("stock/earnings", list(symbol = symbol, limit = limit))
    },
    
    #' @description
    #' Get company revenue estimates
    #' @param symbol Stock symbol
    #' @param freq Frequency (annual, quarterly)
    company_revenue_estimates = function(symbol, freq = NULL) {
      private$get_request("stock/revenue-estimate", 
                         list(symbol = symbol, freq = freq))
    },
    
    #' @description
    #' Get company EBITDA estimates
    #' @param symbol Stock symbol
    #' @param freq Frequency (annual, quarterly)
    company_ebitda_estimates = function(symbol, freq = NULL) {
      private$get_request("stock/ebitda-estimate", 
                         list(symbol = symbol, freq = freq))
    },
    
    #' @description
    #' Get company EBIT estimates
    #' @param symbol Stock symbol
    #' @param freq Frequency (annual, quarterly)
    company_ebit_estimates = function(symbol, freq = NULL) {
      private$get_request("stock/ebit-estimate", 
                         list(symbol = symbol, freq = freq))
    },
    
    #' @description
    #' Get company EPS estimates
    #' @param symbol Stock symbol
    #' @param freq Frequency (annual, quarterly)
    company_eps_estimates = function(symbol, freq = NULL) {
      private$get_request("stock/eps-estimate", 
                         list(symbol = symbol, freq = freq))
    },
    
    #' @description
    #' Get company executive information
    #' @param symbol Stock symbol
    company_executive = function(symbol) {
      private$get_request("stock/executive", list(symbol = symbol))
    },
    
    #' @description
    #' Get company news
    #' @param symbol Stock symbol
    #' @param from Start date (YYYY-MM-DD)
    #' @param to End date (YYYY-MM-DD)
    company_news = function(symbol, from, to) {
      private$get_request("company-news", 
                         list(symbol = symbol, from = from, to = to))
    },
    
    #' @description
    #' Get stock dividends
    #' @param symbol Stock symbol
    #' @param from Start date (YYYY-MM-DD)
    #' @param to End date (YYYY-MM-DD)
    stock_dividends = function(symbol, from = NULL, to = NULL) {
      private$get_request("stock/dividend", 
                         list(symbol = symbol, from = from, to = to))
    },
    
    #' @description
    #' Get stock basic dividends
    #' @param symbol Stock symbol
    stock_basic_dividends = function(symbol) {
      private$get_request("stock/dividend2", list(symbol = symbol))
    },
    
    #' @description
    #' Get stock symbols for an exchange
    #' @param exchange Exchange code
    #' @param mic Market Identifier Code
    #' @param security_type Security type
    #' @param currency Currency
    stock_symbols = function(exchange, mic = NULL, security_type = NULL, currency = NULL) {
      private$get_request("stock/symbol", 
                         list(exchange = exchange, mic = mic, 
                              securityType = security_type, currency = currency))
    },
    
    #' @description
    #' Get recommendation trends
    #' @param symbol Stock symbol
    recommendation_trends = function(symbol) {
      private$get_request("stock/recommendation", list(symbol = symbol))
    },
    
    #' @description
    #' Get price target
    #' @param symbol Stock symbol
    price_target = function(symbol) {
      private$get_request("stock/price-target", list(symbol = symbol))
    },
    
    #' @description
    #' Get upgrade/downgrade data
    #' @param symbol Stock symbol
    #' @param from Start date (YYYY-MM-DD)
    #' @param to End date (YYYY-MM-DD)
    upgrade_downgrade = function(symbol = NULL, from = NULL, to = NULL) {
      private$get_request("stock/upgrade-downgrade", 
                         list(symbol = symbol, from = from, to = to))
    },
    
    #' @description
    #' Get fund ownership
    #' @param symbol Stock symbol
    #' @param limit Limit number of results
    fund_ownership = function(symbol, limit = NULL) {
      private$get_request("stock/fund-ownership", 
                         list(symbol = symbol, limit = limit))
    },
    
    #' @description
    #' Get investors ownership
    #' @param symbol Stock symbol
    #' @param limit Limit number of results
    ownership = function(symbol, limit = NULL) {
      private$get_request("stock/ownership", 
                         list(symbol = symbol, limit = limit))
    },
    
    #' @description
    #' Get stock splits
    #' @param symbol Stock symbol
    #' @param from Start date (YYYY-MM-DD)
    #' @param to End date (YYYY-MM-DD)
    stock_splits = function(symbol, from, to) {
      private$get_request("stock/split", 
                         list(symbol = symbol, from = from, to = to))
    },
    
    #' @description
    #' Get press releases
    #' @param symbol Stock symbol
    #' @param from Start date (YYYY-MM-DD)
    #' @param to End date (YYYY-MM-DD)
    press_releases = function(symbol, from = NULL, to = NULL) {
      private$get_request("press-releases", 
                         list(symbol = symbol, from = from, to = to))
    },
    
    #' @description
    #' Get filings
    #' @param symbol Stock symbol
    #' @param cik CIK number
    #' @param access_number Access number
    #' @param form Form type
    #' @param from Start date (YYYY-MM-DD)
    #' @param to End date (YYYY-MM-DD)
    filings = function(symbol = "", cik = "", access_number = "", 
                      form = "", from = "", to = "") {
      private$get_request("stock/filings", 
                         list(symbol = symbol, cik = cik, 
                              accessNumber = access_number, form = form,
                              from = from, to = to))
    },
    
    #' @description
    #' Get stock tick data
    #' @param symbol Stock symbol
    #' @param date Date (YYYY-MM-DD)
    #' @param limit Limit
    #' @param skip Skip
    #' @param format Format (json or csv)
    #' @param ... Additional parameters
    stock_tick = function(symbol, date, limit, skip, format = "json", ...) {
      params <- c(list(symbol = symbol, date = date, limit = limit, 
                      skip = skip, format = format), list(...))
      private$get_request("stock/tick", params)
    },
    
    #' @description
    #' Get stock NBBO data
    #' @param symbol Stock symbol
    #' @param date Date (YYYY-MM-DD)
    #' @param limit Limit
    #' @param skip Skip
    #' @param format Format (json or csv)
    #' @param ... Additional parameters
    stock_nbbo = function(symbol, date, limit, skip, format = "json", ...) {
      params <- c(list(symbol = symbol, date = date, limit = limit, 
                      skip = skip, format = format), list(...))
      private$get_request("stock/bbo", params)
    },
    
    #' @description
    #' Get transcripts
    #' @param id Transcript ID
    transcripts = function(id) {
      private$get_request("stock/transcripts", list(id = id))
    },
    
    #' @description
    #' Get transcripts list
    #' @param symbol Stock symbol
    transcripts_list = function(symbol) {
      private$get_request("stock/transcripts/list", list(symbol = symbol))
    },
    
    # Market Data Endpoints
    
    #' @description
    #' Get list of exchanges
    exchange = function() {
      private$get_request("stock/exchange", list())
    },
    
    #' @description
    #' Get pattern recognition
    #' @param symbol Stock symbol
    #' @param resolution Resolution
    pattern_recognition = function(symbol, resolution) {
      private$get_request("scan/pattern", 
                         list(symbol = symbol, resolution = resolution))
    },
    
    #' @description
    #' Get support resistance levels
    #' @param symbol Stock symbol
    #' @param resolution Resolution
    support_resistance = function(symbol, resolution) {
      private$get_request("scan/support-resistance", 
                         list(symbol = symbol, resolution = resolution))
    },
    
    #' @description
    #' Get technical indicators
    #' @param symbol Stock symbol
    #' @param resolution Resolution
    #' @param from UNIX timestamp (from date)
    #' @param to UNIX timestamp (to date)
    #' @param indicator Indicator name
    #' @param indicator_fields Additional indicator fields
    technical_indicator = function(symbol, resolution, from, to, 
                                  indicator, indicator_fields = NULL) {
      params <- list(symbol = symbol, resolution = resolution, 
                    from = from, to = to, indicator = indicator)
      if (!is.null(indicator_fields)) {
        params <- c(params, indicator_fields)
      }
      private$get_request("indicator", params)
    },
    
    # News Endpoints
    
    #' @description
    #' Get general news
    #' @param category News category
    #' @param min_id Minimum ID
    general_news = function(category, min_id = 0) {
      private$get_request("news", list(category = category, minId = min_id))
    },
    
    #' @description
    #' Get news sentiment
    #' @param symbol Stock symbol
    news_sentiment = function(symbol) {
      private$get_request("news-sentiment", list(symbol = symbol))
    },
    
    # Crypto Endpoints
    
    #' @description
    #' Get crypto exchanges
    crypto_exchanges = function() {
      private$get_request("crypto/exchange", list())
    },
    
    #' @description
    #' Get crypto symbols
    #' @param exchange Exchange name
    crypto_symbols = function(exchange) {
      private$get_request("crypto/symbol", list(exchange = exchange))
    },
    
    #' @description
    #' Get crypto candles
    #' @param symbol Crypto symbol
    #' @param resolution Resolution
    #' @param from UNIX timestamp (from date)
    #' @param to UNIX timestamp (to date)
    #' @param format Format (json or csv)
    crypto_candles = function(symbol, resolution, from, to, format = "json") {
      private$get_request("crypto/candle", 
                         list(symbol = symbol, resolution = resolution, 
                              from = from, to = to, format = format))
    },
    
    #' @description
    #' Get crypto profile
    #' @param symbol Crypto symbol
    crypto_profile = function(symbol) {
      private$get_request("crypto/profile", list(symbol = symbol))
    },
    
    # Forex Endpoints
    
    #' @description
    #' Get forex exchanges
    forex_exchanges = function() {
      private$get_request("forex/exchange", list())
    },
    
    #' @description
    #' Get forex symbols
    #' @param exchange Exchange name
    forex_symbols = function(exchange) {
      private$get_request("forex/symbol", list(exchange = exchange))
    },
    
    #' @description
    #' Get forex rates
    #' @param ... Additional parameters
    forex_rates = function(...) {
      params <- list(...)
      private$get_request("forex/rates", params)
    },
    
    #' @description
    #' Get forex candles
    #' @param symbol Forex symbol
    #' @param resolution Resolution
    #' @param from UNIX timestamp (from date)
    #' @param to UNIX timestamp (to date)
    #' @param format Format (json or csv)
    forex_candles = function(symbol, resolution, from, to, format = "json") {
      private$get_request("forex/candle", 
                         list(symbol = symbol, resolution = resolution, 
                              from = from, to = to, format = format))
    },
    
    # Calendar Endpoints
    
    #' @description
    #' Get economic calendar
    #' @param from Start date (YYYY-MM-DD)
    #' @param to End date (YYYY-MM-DD)
    calendar_economic = function(from = NULL, to = NULL) {
      private$get_request("calendar/economic", list(from = from, to = to))
    },
    
    #' @description
    #' Get earnings calendar
    #' @param from Start date (YYYY-MM-DD)
    #' @param to End date (YYYY-MM-DD)
    #' @param symbol Stock symbol
    #' @param international Include international
    earnings_calendar = function(from, to, symbol, international = FALSE) {
      private$get_request("calendar/earnings", 
                         list(from = from, to = to, symbol = symbol, 
                              international = international))
    },
    
    #' @description
    #' Get IPO calendar
    #' @param from Start date (YYYY-MM-DD)
    #' @param to End date (YYYY-MM-DD)
    ipo_calendar = function(from, to) {
      private$get_request("calendar/ipo", list(from = from, to = to))
    },
    
    # Economic Data
    
    #' @description
    #' Get country list
    country = function() {
      private$get_request("country", list())
    },
    
    #' @description
    #' Get economic codes
    economic_code = function() {
      private$get_request("economic/code", list())
    },
    
    #' @description
    #' Get economic data
    #' @param code Economic code
    economic_data = function(code) {
      private$get_request("economic", list(code = code))
    },
    
    # COVID-19
    
    #' @description
    #' Get COVID-19 data
    covid19 = function() {
      private$get_request("covid19/us", list())
    },
    
    # ETF Endpoints
    
    #' @description
    #' Get ETF profile
    #' @param symbol ETF symbol
    #' @param isin ISIN
    etfs_profile = function(symbol = NULL, isin = NULL) {
      private$get_request("etf/profile", list(symbol = symbol, isin = isin))
    },
    
    #' @description
    #' Get ETF holdings
    #' @param symbol ETF symbol
    #' @param isin ISIN
    #' @param skip Skip
    #' @param date Date (YYYY-MM-DD)
    etfs_holdings = function(symbol = NULL, isin = NULL, skip = NULL, date = NULL) {
      private$get_request("etf/holdings", 
                         list(symbol = symbol, isin = isin, skip = skip, date = date))
    },
    
    #' @description
    #' Get ETF sector exposure
    #' @param symbol ETF symbol
    etfs_sector_exp = function(symbol) {
      private$get_request("etf/sector", list(symbol = symbol))
    },
    
    #' @description
    #' Get ETF country exposure
    #' @param symbol ETF symbol
    etfs_country_exp = function(symbol) {
      private$get_request("etf/country", list(symbol = symbol))
    },
    
    # Mutual Fund Endpoints
    
    #' @description
    #' Get mutual fund profile
    #' @param symbol Fund symbol
    #' @param isin ISIN
    mutual_fund_profile = function(symbol = NULL, isin = NULL) {
      private$get_request("mutual-fund/profile", list(symbol = symbol, isin = isin))
    },
    
    #' @description
    #' Get mutual fund holdings
    #' @param symbol Fund symbol
    #' @param isin ISIN
    #' @param skip Skip
    mutual_fund_holdings = function(symbol = NULL, isin = NULL, skip = NULL) {
      private$get_request("mutual-fund/holdings", 
                         list(symbol = symbol, isin = isin, skip = skip))
    },
    
    #' @description
    #' Get mutual fund sector exposure
    #' @param symbol Fund symbol
    mutual_fund_sector_exp = function(symbol) {
      private$get_request("mutual-fund/sector", list(symbol = symbol))
    },
    
    #' @description
    #' Get mutual fund country exposure
    #' @param symbol Fund symbol
    mutual_fund_country_exp = function(symbol) {
      private$get_request("mutual-fund/country", list(symbol = symbol))
    },
    
    #' @description
    #' Get mutual fund EET
    #' @param isin ISIN
    mutual_fund_eet = function(isin) {
      private$get_request("mutual-fund/eet", list(isin = isin))
    },
    
    #' @description
    #' Get mutual fund EET PAI
    #' @param isin ISIN
    mutual_fund_eet_pai = function(isin) {
      private$get_request("mutual-fund/eet-pai", list(isin = isin))
    },
    
    # Index Endpoints
    
    #' @description
    #' Get index constituents
    #' @param ... Additional parameters
    indices_const = function(...) {
      params <- list(...)
      private$get_request("index/constituents", params)
    },
    
    #' @description
    #' Get historical index constituents
    #' @param ... Additional parameters
    indices_hist_const = function(...) {
      params <- list(...)
      private$get_request("index/historical-constituents", params)
    },
    
    # SEC and International Filings
    
    #' @description
    #' Get international filings
    #' @param symbol Stock symbol
    #' @param country Country code
    international_filings = function(symbol = "", country = "") {
      private$get_request("stock/international-filings", 
                         list(symbol = symbol, country = country))
    },
    
    #' @description
    #' Get SEC sentiment analysis
    #' @param access_number Access number
    sec_sentiment_analysis = function(access_number) {
      private$get_request("stock/filings-sentiment", 
                         list(accessNumber = access_number))
    },
    
    #' @description
    #' Get SEC similarity index
    #' @param symbol Stock symbol
    #' @param cik CIK
    #' @param freq Frequency
    sec_similarity_index = function(symbol = "", cik = "", freq = "annual") {
      private$get_request("stock/similarity-index", 
                         list(symbol = symbol, cik = cik, freq = freq))
    },
    
    # Additional Endpoints
    
    #' @description
    #' Get last bid/ask
    #' @param symbol Stock symbol
    last_bid_ask = function(symbol) {
      private$get_request("stock/bidask", list(symbol = symbol))
    },
    
    #' @description
    #' Get FDA calendar
    fda_calendar = function() {
      private$get_request("fda-advisory-committee-calendar", list())
    },
    
    #' @description
    #' Symbol lookup
    #' @param query Search query
    symbol_lookup = function(query) {
      private$get_request("search", list(q = query))
    },
    
    #' @description
    #' Get stock insider transactions
    #' @param symbol Stock symbol
    #' @param from Start date (YYYY-MM-DD)
    #' @param to End date (YYYY-MM-DD)
    stock_insider_transactions = function(symbol, from = NULL, to = NULL) {
      private$get_request("stock/insider-transactions", 
                         list(symbol = symbol, from = from, to = to))
    },
    
    #' @description
    #' Get stock revenue breakdown
    #' @param symbol Stock symbol
    #' @param cik CIK
    stock_revenue_breakdown = function(symbol, cik = "") {
      private$get_request("stock/revenue-breakdown", 
                         list(symbol = symbol, cik = cik))
    },
    
    #' @description
    #' Get stock social sentiment
    #' @param symbol Stock symbol
    #' @param from Start date (YYYY-MM-DD)
    #' @param to End date (YYYY-MM-DD)
    stock_social_sentiment = function(symbol, from = NULL, to = NULL) {
      private$get_request("stock/social-sentiment", 
                         list(symbol = symbol, from = from, to = to))
    },
    
    #' @description
    #' Get stock investment theme
    #' @param theme Theme name
    stock_investment_theme = function(theme) {
      private$get_request("stock/investment-theme", list(theme = theme))
    },
    
    #' @description
    #' Get stock supply chain
    #' @param symbol Stock symbol
    stock_supply_chain = function(symbol) {
      private$get_request("stock/supply-chain", list(symbol = symbol))
    },
    
    #' @description
    #' Get company ESG score
    #' @param symbol Stock symbol
    company_esg_score = function(symbol) {
      private$get_request("stock/esg", list(symbol = symbol))
    },
    
    #' @description
    #' Get company earnings quality score
    #' @param symbol Stock symbol
    #' @param freq Frequency
    company_earnings_quality_score = function(symbol, freq) {
      private$get_request("stock/earnings-quality-score", 
                         list(symbol = symbol, freq = freq))
    },
    
    #' @description
    #' Get USPTO patents
    #' @param symbol Stock symbol
    #' @param from Start date (YYYY-MM-DD)
    #' @param to End date (YYYY-MM-DD)
    stock_uspto_patent = function(symbol, from = NULL, to = NULL) {
      private$get_request("stock/uspto-patent", 
                         list(symbol = symbol, from = from, to = to))
    },
    
    #' @description
    #' Get visa applications
    #' @param symbol Stock symbol
    #' @param from Start date (YYYY-MM-DD)
    #' @param to End date (YYYY-MM-DD)
    stock_visa_application = function(symbol, from = NULL, to = NULL) {
      private$get_request("stock/visa-application", 
                         list(symbol = symbol, from = from, to = to))
    },
    
    #' @description
    #' Get stock insider sentiment
    #' @param symbol Stock symbol
    #' @param from Start date (YYYY-MM-DD)
    #' @param to End date (YYYY-MM-DD)
    stock_insider_sentiment = function(symbol, from, to) {
      private$get_request("stock/insider-sentiment", 
                         list(symbol = symbol, from = from, to = to))
    },
    
    #' @description
    #' Get bond profile
    #' @param ... Additional parameters
    bond_profile = function(...) {
      params <- list(...)
      private$get_request("bond/profile", params)
    },
    
    #' @description
    #' Get bond price
    #' @param isin ISIN
    #' @param from UNIX timestamp
    #' @param to UNIX timestamp
    bond_price = function(isin, from, to) {
      private$get_request("bond/price", list(isin = isin, from = from, to = to))
    },
    
    #' @description
    #' Get stock lobbying
    #' @param symbol Stock symbol
    #' @param from Start date (YYYY-MM-DD)
    #' @param to End date (YYYY-MM-DD)
    stock_lobbying = function(symbol, from, to) {
      private$get_request("stock/lobbying", 
                         list(symbol = symbol, from = from, to = to))
    },
    
    #' @description
    #' Get USA spending
    #' @param symbol Stock symbol
    #' @param from Start date (YYYY-MM-DD)
    #' @param to End date (YYYY-MM-DD)
    stock_usa_spending = function(symbol, from, to) {
      private$get_request("stock/usa-spending", 
                         list(symbol = symbol, from = from, to = to))
    },
    
    #' @description
    #' Get sector metrics
    #' @param region Region code
    sector_metric = function(region) {
      private$get_request("sector/metrics", list(region = region))
    },
    
    #' @description
    #' Get price metrics
    #' @param symbol Stock symbol
    #' @param date Date (YYYY-MM-DD)
    price_metrics = function(symbol, date = "") {
      private$get_request("stock/price-metric", 
                         list(symbol = symbol, date = date))
    },
    
    #' @description
    #' Get symbol changes
    #' @param from Start date (YYYY-MM-DD)
    #' @param to End date (YYYY-MM-DD)
    symbol_change = function(from, to) {
      private$get_request("ca/symbol-change", list(from = from, to = to))
    },
    
    #' @description
    #' Get ISIN changes
    #' @param from Start date (YYYY-MM-DD)
    #' @param to End date (YYYY-MM-DD)
    isin_change = function(from, to) {
      private$get_request("ca/isin-change", list(from = from, to = to))
    },
    
    #' @description
    #' Get institutional profile
    #' @param cik CIK number
    institutional_profile = function(cik = "") {
      private$get_request("institutional/profile", list(cik = cik))
    },
    
    #' @description
    #' Get institutional portfolio
    #' @param cik CIK number
    #' @param from Start date (YYYY-MM-DD)
    #' @param to End date (YYYY-MM-DD)
    institutional_portfolio = function(cik, from, to) {
      private$get_request("institutional/portfolio", 
                         list(cik = cik, from = from, to = to))
    },
    
    #' @description
    #' Get institutional ownership
    #' @param symbol Stock symbol
    #' @param cusip CUSIP
    #' @param from Start date (YYYY-MM-DD)
    #' @param to End date (YYYY-MM-DD)
    institutional_ownership = function(symbol, cusip, from, to) {
      private$get_request("institutional/ownership", 
                         list(symbol = symbol, cusip = cusip, from = from, to = to))
    },
    
    #' @description
    #' Get congressional trading
    #' @param symbol Stock symbol
    #' @param from Start date (YYYY-MM-DD)
    #' @param to End date (YYYY-MM-DD)
    congressional_trading = function(symbol, from, to) {
      private$get_request("stock/congressional-trading", 
                         list(symbol = symbol, from = from, to = to))
    },
    
    #' @description
    #' Get bond tick data
    #' @param isin ISIN
    #' @param date Date (YYYY-MM-DD)
    #' @param limit Limit
    #' @param skip Skip
    #' @param exchange Exchange
    #' @param format Format
    #' @param ... Additional parameters
    bond_tick = function(isin, date, limit, skip, exchange = "trace", 
                        format = "json", ...) {
      params <- c(list(isin = isin, date = date, limit = limit, skip = skip,
                      exchange = exchange, format = format), list(...))
      private$get_request("bond/tick", params)
    },
    
    #' @description
    #' Get bond yield curve
    #' @param code Bond code
    bond_yield_curve = function(code) {
      private$get_request("bond/yield-curve", list(code = code))
    },
    
    #' @description
    #' Get market status
    #' @param exchange Exchange code
    market_status = function(exchange) {
      private$get_request("stock/market-status", list(exchange = exchange))
    },
    
    #' @description
    #' Get market holiday
    #' @param exchange Exchange code
    market_holiday = function(exchange) {
      private$get_request("stock/market-holiday", list(exchange = exchange))
    },
    
    #' @description
    #' Get bank branch information
    #' @param symbol Bank symbol
    bank_branch = function(symbol) {
      private$get_request("bank-branch", list(symbol = symbol))
    }
  ),
  
  private = list(
    api_key_value = NULL,
    
    # Format parameters - convert booleans to JSON strings
    format_params = function(params) {
      params <- Filter(Negate(is.null), params)
      lapply(params, function(x) {
        if (is.logical(x)) {
          tolower(as.character(x))
        } else {
          x
        }
      })
    },
    
    # Make GET request
    get_request = function(path, params = list()) {
      uri <- sprintf("%s/%s", self$api_url, path)
      params <- private$format_params(params)
      params$token <- private$api_key_value
      
      response <- httr::GET(
        url = uri,
        query = params,
        httr::timeout(self$default_timeout),
        httr::add_headers(
          "Accept" = "application/json",
          "User-Agent" = "finnhub/r"
        )
      )
      
      private$handle_response(response)
    },
    
    # Handle API response
    handle_response = function(response) {
      if (!httr::http_error(response)) {
        content_type <- httr::headers(response)$`content-type`
        
        if (grepl("application/json", content_type, fixed = TRUE)) {
          return(httr::content(response, as = "parsed", type = "application/json"))
        } else if (grepl("text/csv", content_type, fixed = TRUE)) {
          return(httr::content(response, as = "text", encoding = "UTF-8"))
        } else if (grepl("text/plain", content_type, fixed = TRUE)) {
          return(httr::content(response, as = "text", encoding = "UTF-8"))
        } else {
          error_msg <- sprintf("Invalid Response: %s", 
                             httr::content(response, as = "text", encoding = "UTF-8"))
          stop(FinnhubRequestException$new(error_msg))
        }
      } else {
        stop(FinnhubAPIException$new(response))
      }
    }
  )
)

