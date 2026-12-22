#' Scale species count difference score to [-1, 1]
#'
#' Maps observed species counts linearly so that `min` maps to -1,
#' `ref_value` maps to 0, and `max` (number of species in the reference list)
#' maps to +1. Values outside [min, max] are clamped to [-1, 1].
#' Non-integer inputs are coerced to integer when lossless.
#'
#' @param waarde Vector of observed species counts.
#' @param ref_value Scalar numeric reference threshold value.
#' @param max Scalar integer with the maximum possible species count
#'   (e.g. total number of key species in the reference list).
#' @param min Scalar integer with the minimum possible species count.
#'   Defaults to 0.
#' @param digits Scalar integer indicating the number of decimal places for
#'   rounding. Defaults to 4.
#'
#' @return Numeric vector of scaled scores between -1 and 1.
scale_verschilscore <- function(waarde, ref_value, max, min = 0, digits = 4) {
  coerce_int <- function(x, name, scalar = FALSE) {
    if (scalar && length(x) != 1L) {
      stop(sprintf("`%s` must be a scalar integer.", name), call. = FALSE)
    }
    if (!is.integer(x)) {
      x_num <- suppressWarnings(as.numeric(x))
      if (any(!is.na(x) & (is.na(x_num) | x_num != trunc(x_num)))) {
        stop(sprintf("`%s` must contain integer values.", name), call. = FALSE)
      }
      x <- as.integer(x_num)
    }
    if (scalar && is.na(x)) {
      stop(sprintf("`%s` cannot be NA.", name), call. = FALSE)
    }
    x
  }

  waarde <- coerce_int(waarde, "waarde", scalar = FALSE)
  max <- coerce_int(max, "max", scalar = TRUE)
  min <- coerce_int(min, "min", scalar = TRUE)
  digits <- coerce_int(digits, "digits", scalar = TRUE)

  dplyr::case_when(
    is.na(waarde) ~ NA_real_,
    waarde < ref_value ~ (waarde - ref_value) / (ref_value - min),
    waarde > ref_value ~ (waarde - ref_value) / (max - ref_value),
    TRUE ~ 0
  ) |>
    pmax(-1) |>
    pmin(1) |>
    round(digits = digits)
}
