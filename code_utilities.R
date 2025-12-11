
# check to see if needed packages are installed
ensure_pkg <- function(pkg) {
  if (!requireNamespace(pkg, quietly = TRUE)) {
    install.packages(pkg)
  }
}



# function to test whether functions are using variables in the global environment

check_function <- function(f) {
  ensure_pkg("codetools")
  library(codetools)
  if (!is.function(f)) stop("Input must be a function.")
  
  args <- names(formals(f))  # input arguments
  globals <- codetools::findGlobals(f, merge = FALSE)$variables
  missing <- setdiff(globals, args)
  
  if (length(missing) == 0) {
    message("Passed! all variables are passed as function arguments.")
  } else {
    cat("Failed! Function uses the following variables not passed as arguments:\n")
    cat("   ", paste(missing, collapse = ", "), "\n")
  }
  
  invisible(missing)  # return the list of missing vars for possible programmatic use
}

# Specifications for loading data: sets up local directory to help with knitting

# Base URL for course data (GitHub raw)

data_base_url <- "https://raw.githubusercontent.com/tessington/intro-quant-ecol-data/main/data"

data_dir <- "data"
if (!dir.exists(data_dir)) dir.create(data_dir)

get_data_path <- function(filename) {
  # Local path
  path <- file.path(data_dir, filename)
  
  # Download once and cache
  if (!file.exists(path)) {
    url <- paste0(data_base_url, "/", filename)
    download.file(url, destfile = path, mode = "wb")
  }
  
  return(path)
}

get_csv <- function(filename, ...) {
  readr::read_csv(get_data_path(filename), show_col_types = FALSE, ...)
}

get_rds <- function(filename) {
  readRDS(get_data_path(filename))
}


