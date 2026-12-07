# One "at the rim" for the basketball metrics: under 4 ft from the basket, by shot type where there is no location.
#
# R twin of sportsdataverse-py sportsdataverse/_common/shot_rim.py (`rim_distance_ft`, `is_rim`):
# * a shot with a distance is at the rim when it is under 4.0 ft (the restricted-area arc). The feed's whole-foot
#   `shot_distance` settles that where it reads 3 or under or 5 or over; where it reads 4 or is missing, the
#   coordinates decide (`x_legacy` / `y_legacy`, tenths of a foot from the basket);
# * a shot with no location is at the rim when its type is a dunk, a layup, a tip-in or a finger roll, or a hook
#   in the paint;
# * a shot with neither is not at the rim.

.RIM_FT <- 4

# The distance the rim cut reads: the whole-foot `shot_distance` where it settles it, else the coordinates' exact
# distance, else the whole-foot value. NA with no source; a NaN `shot_distance` stays NaN, as in polars.
.rim_distance_ft <- function(df) {
  n <- nrow(df)
  legacy <- rep(NA_real_, n)
  if (all(c("x_legacy", "y_legacy") %in% names(df))) {
    legacy <- sqrt(as.numeric(df$x_legacy)^2 + as.numeric(df$y_legacy)^2) / 10
    legacy[is.nan(legacy)] <- NA_real_
  }
  if (!"shot_distance" %in% names(df)) {
    return(legacy)
  }
  whole <- as.numeric(df$shot_distance)
  located <- ifelse(is.na(legacy), whole, legacy)
  # polars orders NaN above every number, so a NaN whole-foot value settles the cut (and is not at the rim)
  ifelse(is.nan(whole) | (!is.na(whole) & (whole <= 3 | whole >= 5)), whole, located)
}

# Whether a shot is at the rim: by `distance` (feet) where it has one, else by `shot_type` (and `paint`).
# Never NA. A NaN distance counts as a location (not at the rim), as polars' `is_not_null()` does.
.is_rim <- function(distance, shot_type = NULL, paint = NULL) {
  by_type <- rep(FALSE, length(distance))
  if (!is.null(shot_type)) {
    text <- as.character(shot_type)
    by_type <- grepl("dunk|lay[ -]?up|tip|finger ?roll", text, ignore.case = TRUE)
    if (!is.null(paint)) {
      by_type <- by_type | (grepl("hook", text, ignore.case = TRUE) & paint %in% TRUE)
    }
  }
  located <- !is.na(distance) | is.nan(distance)
  ifelse(located, (distance < .RIM_FT) %in% TRUE, by_type)
}
