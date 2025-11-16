# Documentation Guide for finnhubR

## ✅ Documentation Successfully Generated!

The help files have been created in the `man/` directory using roxygen2.

## Generated Files

```
man/
├── Client.Rd                    # Main Client class (62KB - all 103 methods!)
├── FinnhubAPIException.Rd       # API exception class
├── FinnhubRequestException.Rd   # Request exception class
└── finnhubR-package.Rd          # Package overview
```

## How to Generate Documentation

Run this command whenever you update roxygen2 comments in the code:

```r
devtools::document()
```

This will:
- Parse all `#'` roxygen2 comments in R files
- Generate .Rd files in the `man/` directory
- Update the NAMESPACE file with exports/imports

## Viewing Documentation

Once the package is loaded, you can access help using:

```r
library(devtools)
load_all()

# Package overview
?finnhubR

# Client class documentation (includes all methods)
?Client

# Exception classes
?FinnhubAPIException
?FinnhubRequestException

# Or after installation
library(finnhubR)
?finnhubR
```

## In RStudio

You can also use:
- Press F1 while cursor is on a function name
- Type `?Client` in the console
- Use the Help pane search

## What's Documented

### Package Level (`?finnhubR`)
- Package description
- Main features list
- Basic usage example
- Links to API documentation

### Client Class (`?Client`)
Complete documentation for all 103 methods including:
- Method signatures with parameters
- Parameter descriptions
- Return value information
- Usage examples

Each method is documented with:
- `@description` - What the method does
- `@param` - Parameter descriptions
- `@return` - What it returns (implicit for R6)

### Exception Classes
- Field descriptions
- Initialize method parameters
- Print method behavior

## Examples in Documentation

The Client class includes this example in its help:

```r
\dontrun{
  client <- Client$new(api_key = "your_api_key")
  quote_data <- client$quote("AAPL")
  profile <- client$company_profile2(symbol = "AAPL")
  candles <- client$stock_candles("AAPL", "D", 1590988249, 1591852249)
}
```

## Building PDF Manual (Optional)

To create a PDF reference manual:

```r
devtools::build_manual()
```

This creates `finnhubR_0.1.0.pdf` with all documentation.

## Checking Documentation

Verify documentation is complete:

```r
devtools::check()
```

This will:
- Check all documentation
- Verify examples
- Run tests
- Check package structure

## Updating Documentation Workflow

1. Edit roxygen2 comments in R files (lines starting with `#'`)
2. Run `devtools::document()`
3. Reload package: `devtools::load_all()`
4. Test help: `?Client`
5. Commit changes (including man/ directory)

## Roxygen2 Tags Used

- `@description` - Method/class description
- `@param` - Parameter documentation
- `@field` - R6 class field documentation
- `@examples` - Usage examples
- `@export` - Export to NAMESPACE
- `@keywords` - Keywords for indexing
- `@section` - Custom sections

## Quick Reference

| Command | Purpose |
|---------|---------|
| `devtools::document()` | Generate help files |
| `?Client` | View Client help |
| `?finnhubR` | View package help |
| `devtools::load_all()` | Reload package |
| `devtools::check()` | Full package check |
| `devtools::build_manual()` | Create PDF manual |

---

**Your documentation is complete and ready to use!** 📚
