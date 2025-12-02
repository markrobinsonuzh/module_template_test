#!/usr/bin/env Rscript

# Source main functions
source("src/main.R")

# Parse command line arguments
args <- commandArgs(trailingOnly = TRUE)

# If you want to treat them as key=value pairs:
parse_args <- function(args) {
  res <- list()
  for (a in args) {
    kv <- strsplit(a, "=")[[1]]
    if (length(kv) == 2) {
      res[[kv[1]]] <- kv[2]
    } else {
      res[[length(res) + 1]] <- a
    }
  }
  return(res)
}

opts <- parse_args(args)

# Example usage
if (is.null(opts[["input"]])) {
  cat("Usage: script.R input=FILE output=FILE\n")
  quit(status = 1)
}

cat("Input:", opts[["input"]], "\n")
cat("Output:", opts[["output"]], "\n")

# Process the data using main function
process_data(opts[["input"]], opts[["output"]])
