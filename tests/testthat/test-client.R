test_that("Client can be instantiated", {
  client <- Client$new(api_key = "test_key")
  expect_s3_class(client, "Client")
  expect_equal(client$get_api_key(), "test_key")
})

test_that("API key can be set and retrieved", {
  client <- Client$new(api_key = "initial_key")
  expect_equal(client$get_api_key(), "initial_key")
  
  client$set_api_key("new_key")
  expect_equal(client$get_api_key(), "new_key")
})

test_that("Exception classes work", {
  # Test FinnhubRequestException
  req_exception <- FinnhubRequestException$new("Test error message")
  expect_s3_class(req_exception, "FinnhubRequestException")
  expect_equal(req_exception$message, "Test error message")
  
  # Test that printing works without error
  expect_output(req_exception$print(), "FinnhubRequestException")
})
