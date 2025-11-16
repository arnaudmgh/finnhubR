#' Finnhub API Exception
#'
#' @description
#' Exception class for Finnhub API errors.
#'
#' @export
FinnhubAPIException <- R6::R6Class(
  "FinnhubAPIException",
  public = list(
    #' @field code Error code
    code = NULL,
    
    #' @field message Error message
    message = NULL,
    
    #' @field status_code HTTP status code
    status_code = NULL,
    
    #' @field response The response object
    response = NULL,
    
    #' @description
    #' Create a new FinnhubAPIException
    #' @param response The httr response object
    initialize = function(response) {
      self$code <- 0
      self$status_code <- httr::status_code(response)
      self$response <- response
      
      tryCatch({
        json_response <- httr::content(response, as = "parsed", type = "application/json")
        if (is.null(json_response$error)) {
          self$message <- "Wrong json format from FinnhubAPI"
        } else {
          self$message <- json_response$error
        }
      }, error = function(e) {
        self$message <- sprintf("JSON error message from Finnhub: %s", 
                               httr::content(response, as = "text", encoding = "UTF-8"))
      })
    },
    
    #' @description
    #' Print method for the exception
    print = function() {
      cat(sprintf("FinnhubAPIException(status_code: %s): %s\n", 
                  self$status_code, self$message))
      invisible(self)
    }
  )
)

#' Finnhub Request Exception
#'
#' @description
#' Exception class for Finnhub request errors.
#'
#' @export
FinnhubRequestException <- R6::R6Class(
  "FinnhubRequestException",
  public = list(
    #' @field message Error message
    message = NULL,
    
    #' @description
    #' Create a new FinnhubRequestException
    #' @param message The error message
    initialize = function(message) {
      self$message <- message
    },
    
    #' @description
    #' Print method for the exception
    print = function() {
      cat(sprintf("FinnhubRequestException: %s\n", self$message))
      invisible(self)
    }
  )
)
