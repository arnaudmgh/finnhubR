#' finnhubR: R Client for Finnhub Stock API
#'
#' @description
#' The finnhubR package provides a comprehensive R interface to the Finnhub Stock API.
#' Access real-time stock market data, company fundamentals, financial statements,
#' news, and other market data through the Finnhub API.
#'
#' @section Main Features:
#' \itemize{
#'   \item Real-time stock quotes and historical OHLC data
#'   \item Company profiles, financials, and fundamental data
#'   \item News and sentiment analysis
#'   \item Technical indicators and pattern recognition
#'   \item Crypto and forex data
#'   \item ETF and mutual fund information
#'   \item Economic calendars and data
#'   \item Insider trading and ownership data
#'   \item SEC filings and sentiment analysis
#' }
#'
#' @section Usage:
#' To use the package, first create a client with your API key:
#'
#' \code{client <- Client$new(api_key = "your_api_key")}
#'
#' Then call methods on the client to retrieve data:
#'
#' \code{quote <- client$quote("AAPL")}
#'
#' @section API Documentation:
#' For detailed API documentation, visit: \url{https://finnhub.io/docs/api}
#'
#' @section Get API Key:
#' Sign up for a free API key at: \url{https://finnhub.io/register}
#'
#' @keywords internal
"_PACKAGE"
