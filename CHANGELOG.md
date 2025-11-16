# Changelog

All notable changes to this project will be documented in this file.

## [0.1.0] - 2025-11-16

### Added
- Initial release of finnhubR package
- R6-based Client class for Finnhub Stock API
- Support for all major Finnhub API endpoints:
  - Stock data (quotes, candles, profiles, financials)
  - Company information (earnings, executives, peers)
  - News and sentiment analysis
  - Crypto data
  - Forex data
  - ETF and mutual fund data
  - Economic calendars and data
  - Technical indicators
  - Ownership and insider trading
  - SEC filings and sentiment
  - Institutional holdings
  - Bond data
  - Market status and holidays
- Exception handling with FinnhubAPIException and FinnhubRequestException
- Comprehensive documentation with examples
- Test suite

### Notes
- This package is based on the official finnhub-python client (v2.4.25)
- API version: 1.0.0
