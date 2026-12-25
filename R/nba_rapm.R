# ---------------------------------------------------------------------------
# NBA RAPM — Regularized Adjusted Plus-Minus
#
# R port of sportsdataverse-py sportsdataverse/nba/nba_rapm.py::build_rapm_design.
# .build_rapm_design() builds the sparse design matrix (internal); nba_rapm() fits
# the ridge regression with glmnet (in Suggests).
# ---------------------------------------------------------------------------

# Schema for the 0-row empty sentinel (6 columns, correct types).
# Routed through the standard hoopR pipeline so the empty return also
# carries the hoopR_data class and attributes.
.rapm_empty_frame <- function() {
  data.frame(
    player_id = integer(0),
    o_rapm    = numeric(0),
    d_rapm    = numeric(0),
    rapm      = numeric(0),
    off_poss  = integer(0),
    def_poss  = integer(0)
  ) |>
    dplyr::as_tibble() |>
    janitor::clean_names() |>
    make_hoopR_data("NBA RAPM", Sys.time())
}

# Ridge coefficients of y on X at one penalty, solved exactly: minimizes
# sum((y - b0 - X b)^2) + alpha * sum(b^2) with b0 unpenalized (the X'X is
# centred instead). The same solve, on the same penalty scale, as
# sportsdataverse-py's ridge_rapm_coef(); glmnet's lambda is on another scale
# (it divides by n and by the sd of y).
.ridge_rapm_coef <- function(X, y, alpha) {
  n    <- nrow(X)
  mu   <- Matrix::colSums(X) / n
  gram <- as.matrix(Matrix::crossprod(X)) - n * tcrossprod(mu)
  # below this the penalty is lost to rounding and the matrix stays singular
  if (alpha <= max(diag(gram)) * ncol(gram) * .Machine$double.eps) {
    cli::cli_abort("{.arg alpha} is too small to fit these possessions; try a larger one.")
  }
  diag(gram) <- diag(gram) + alpha
  rhs  <- as.numeric(Matrix::crossprod(X, y)) - n * mu * mean(y)
  unname(solve(gram, rhs))
}

#' **Fit a Ridge-Regression RAPM Model from Possession Data**
#' @name nba_rapm
NULL
#' @title
#' **Fit a Ridge-Regression RAPM Model from Possession Data**
#' @rdname nba_rapm
#' @author Saiem Gilani
#' @param possessions A possession-level stint matrix as produced by
#'   \code{nba_possession_lineups()}, with columns \code{off_player_1} through
#'   \code{off_player_5}, \code{def_player_1} through \code{def_player_5}
#'   (integer NBA Stats person IDs), and \code{points} (numeric, points scored
#'   on that possession).
#' @param alpha Ridge penalty to fit at, a single positive number. `NULL` (the
#'   default) picks one for these possessions by cross-validation, so the scale
#'   of the ratings changes from one set of possessions to the next.
#'   sportsdataverse-py uses one fixed penalty for every season, about `2682.7`
#'   for the NBA: pass it to compare seasons, or to match its ratings.
#' @param ... Reserved for future keyword arguments (currently ignored).
#' @eval .returns_rd("nba_rapm", unit = "player")
#' @return Returns a 0-row frame with the same schema when input is empty or all
#'   possessions have NA lineup cells (never-raise).
#'
#'   **Note:** RAPM is expressed in per-100-possession units. A **full season**
#'   of possessions (~5,000-8,000) is needed for statistically meaningful
#'   estimates. Results from a single game (~150-250 possessions) are highly
#'   unstable and are provided here for pipeline illustration only.
#'
#'   Values are relative to average: an unpenalized intercept absorbs the mean
#'   points per possession, and the ridge penalty applies equally to the raw
#'   player indicators (no standardization), the same model as
#'   sportsdataverse-py. The default penalties differ: this function chooses one
#'   by cross-validation, sportsdataverse-py uses a fixed one. At the same
#'   `alpha` the two return the same ratings. The data do not fix
#'   the overall level of the offensive or defensive block (nor, therefore, of
#'   `rapm`); the equal penalty sets it so that the plain average of
#'   `o_rapm` over players, and of `d_rapm`, is 0. Possession-weighted
#'   means are not fixed by the model: if playing time is correlated with
#'   player quality they can be well away from 0. On the 2025-26 NBA regular
#'   season they were +0.30 (O-RAPM) and +0.07 (D-RAPM).
#'
#'   Results are **deterministic**: the cross-validation uses fixed,
#'   construction-based folds (not random), so repeated calls on the same
#'   possessions return identical output with no need to set a seed.
#' @keywords NBA Lineup Functions
#' @family NBA Lineup Functions
#' @export
#' @details
#' ```r
#'  poss <- nba_possession_lineups(game_id = "0022200001")
#'  nba_rapm(poss)
#' ```
nba_rapm <- function(possessions, alpha = NULL, ...) {
  if (!is.null(alpha) &&
      !(is.numeric(alpha) && length(alpha) == 1L && is.finite(alpha) && alpha > 0)) {
    cli::cli_abort("{.arg alpha} must be `NULL` or a single positive number.")
  }
  # A fixed penalty is solved directly; only the cross-validated fit needs glmnet.
  rlang::check_installed(
    c(if (is.null(alpha)) "glmnet", "Matrix"),
    reason = "to fit RAPM"
  )
  # Build sparse design (handles empty / all-NA → 0-player sentinel)
  des <- .build_rapm_design(possessions)

  P          <- length(des$player_ids)
  player_ids <- des$player_ids

  # Empty design → 0-row frame with correct schema (never-raise)
  if (P == 0L) {
    return(.rapm_empty_frame())
  }

  X <- des$X
  y <- des$y

  # Possession counts = column sums of the design matrix
  cs       <- Matrix::colSums(X)
  off_poss <- as.integer(cs[seq_len(P)])
  def_poss <- as.integer(cs[seq(P + 1L, 2L * P)])

  # Ridge regression, the same model as sportsdataverse-py (sklearn Ridge
  # with fit_intercept=True on the raw indicators; glmnet's lambda scale and
  # CV differ from sklearn's alpha grid): alpha = 0, CV selects lambda.min.
  #   * intercept: unpenalized, absorbs league-average points per possession;
  #     without it the ridge pushes that mean into the player coefficients
  #     (O shifted up ~+11, D down ~-11 per 100).
  #   * standardize = FALSE: penalize the raw 0/1 coefficients equally. glmnet's
  #     default rescales each column by its sd, which shrinks low-minute
  #     players less per raw unit and lets CV pick a much heavier lambda.
  # The O and D block levels are not identified by the data (each block's
  # columns sum to 5x the intercept column). With an unpenalized intercept and
  # an equal penalty the KKT conditions force each block's coefficients to sum
  # to 0, so the unweighted player means are 0; possession-weighted means are
  # not constrained.
  # Deterministic CV folds (no RNG dependence): assign every k-th possession
  # to a different fold so consecutive possessions are spread across folds.
  # This makes nba_rapm() reproducible by construction — identical output on
  # every call without the caller needing set.seed().
  n  <- nrow(X)
  nf <- min(10L, n)                       # 10-fold, or fewer if tiny n

  fit_fixed <- function() {
    stats::coef(glmnet::glmnet(X, y, alpha = 0, standardize = FALSE, lambda = 0.1))
  }
  # A 0/1 column has zero variance when it is all 0 or all 1:
  # n * sum(x^2) == sum(x)^2 holds exactly for the integer counts here.
  flat_x <- all(n * Matrix::colSums(X^2) == cs^2)
  if (!is.null(alpha)) {
    coef <- .ridge_rapm_coef(X, y, alpha)
  } else if (all(y == y[1L]) || flat_x) {
    # Constant points (incl. a single possession), or the same ten players on
    # every possession: the intercept explains everything. glmnet refuses a
    # constant response, and older glmnet releases (4.1-1) also a design whose
    # predictors all have zero variance, so every player is exactly average.
    coef <- numeric(2L * P)
  } else {
    # Guard: cv.glmnet needs at least 3 folds, and on a handful of
    # possessions a fold can be left with no usable lambda path. For those
    # degenerate inputs fall back to a fixed-lambda fit instead of erroring:
    # silently with fewer than 3 possessions, and with a warning when
    # cv.glmnet() itself fails on 3 or more.
    if (n < 3L) {
      cf <- fit_fixed()
    } else {
      foldid <- ((seq_len(n) - 1L) %% nf) + 1L
      # Coefficients at lambda.min. Use stats::coef S3 dispatch — glmnet
      # registers coef.cv.glmnet internally.
      cf <- tryCatch(
        stats::coef(
          glmnet::cv.glmnet(X, y, alpha = 0, standardize = FALSE, foldid = foldid),
          s = "lambda.min"
        ),
        error = function(e) {
          msg <- conditionMessage(e)
          cli::cli_warn(c(
            "!" = "{.fn nba_rapm}: cross-validation failed on {n} possession{?s}; using a fixed {.code lambda = 0.1}.",
            "i" = "{msg}"
          ))
          fit_fixed()
        }
      )
    }
    # Length 1 + 2P from glmnet; position 1 is the intercept → drop it.
    coef <- as.numeric(cf)[-1L]
  }

  # Sign conventions (matches Python nba_rapm):
  #   o_rapm = coef[1..P]      * 100
  #   d_rapm = -coef[P+1..2P] * 100   (negate: good defender reduces pts)
  #   rapm   = o_rapm + d_rapm
  o_rapm <- coef[seq_len(P)]             * 100
  d_rapm <- -coef[seq(P + 1L, 2L * P)]  * 100
  rapm   <- o_rapm + d_rapm

  # Assemble output sorted by player_id
  ord <- order(player_ids)
  data.frame(
    player_id = player_ids[ord],
    o_rapm    = o_rapm[ord],
    d_rapm    = d_rapm[ord],
    rapm      = rapm[ord],
    off_poss  = off_poss[ord],
    def_poss  = def_poss[ord],
    stringsAsFactors = FALSE
  ) |>
    dplyr::as_tibble() |>
    janitor::clean_names() |>
    make_hoopR_data("NBA RAPM", Sys.time())
}

# Column name vectors (mirrors Python _OFF / _DEF)
.RAPM_OFF_COLS <- paste0("off_player_", 1:5)
.RAPM_DEF_COLS <- paste0("def_player_", 1:5)
.RAPM_LINEUP_COLS <- c(.RAPM_OFF_COLS, .RAPM_DEF_COLS)


#' Build a sparse RAPM design matrix from a possession data frame.
#'
#' Internal helper.  Column layout:
#'   * cols 1..P   - offense indicator: 1 when player_ids\[i\] was on offense.
#'   * cols P+1..2P - defense indicator: 1 when player_ids\[i\] was on defense.
#'
#' Possessions with any NA in the 10 lineup cells, or with non-finite points,
#' are silently dropped (never-raise; a partial lineup is unreliable for RAPM).
#'
#' @param possessions data.frame with columns off_player_1..5,
#'   def_player_1..5 (integer player ids) and points (numeric).
#' @return A named list with:
#'   * `X` - `Matrix::dgCMatrix` of shape (n_poss, 2P).
#'   * `y` - numeric vector of length n_poss (possession points).
#'   * `player_ids` - integer vector of length P: sorted distinct player ids.
#' @noRd
.build_rapm_design <- function(possessions) {
  # Empty frame → return 0×0 sparse matrix + empty vectors (never-raise)
  if (nrow(possessions) == 0L) {
    return(list(
      X          = Matrix::sparseMatrix(i = integer(0), j = integer(0),
                                        dims = c(0L, 0L)),
      y          = numeric(0),
      player_ids = integer(0)
    ))
  }

  # Drop possessions with any NA in the 10 lineup cells (never inject a
  # phantom id — mirrors Python possessions.drop_nulls(subset=_OFF + _DEF)),
  # and possessions with non-finite points (glmnet cannot fit them).
  if (!"points" %in% names(possessions)) {
    cli::cli_abort("{.arg possessions} must have a {.field points} column.")
  }
  lineup_mat <- as.matrix(possessions[, .RAPM_LINEUP_COLS])
  complete   <- rowSums(is.na(lineup_mat)) == 0L &
    is.finite(as.numeric(possessions[["points"]]))
  possessions <- possessions[complete, , drop = FALSE]

  if (nrow(possessions) == 0L) {
    return(list(
      X          = Matrix::sparseMatrix(i = integer(0), j = integer(0),
                                        dims = c(0L, 0L)),
      y          = numeric(0),
      player_ids = integer(0)
    ))
  }

  # Rebuild lineup matrix after drop
  lineup_mat <- as.matrix(possessions[, .RAPM_LINEUP_COLS])
  off_mat    <- lineup_mat[, 1:5,  drop = FALSE]  # cols 1-5  = offense
  def_mat    <- lineup_mat[, 6:10, drop = FALSE]  # cols 6-10 = defense

  # Sorted distinct player ids across all 10 lineup slots
  all_ids    <- as.integer(lineup_mat)
  player_ids <- sort(unique(all_ids[!is.na(all_ids)]))
  P          <- length(player_ids)
  n          <- nrow(possessions)

  # Vectorized dense mapping: player_id -> 1-based column position (1..P).
  # match() is O(P) and safe regardless of the numeric magnitude of NBA
  # person_ids — no max(player_ids)+1 allocation needed.
  #
  # off_mat is n×5 (column-major in R); as.vector() reads column-major,
  # so the row index that repeats 1..n five times is rep(seq_len(n), 5L).
  # def_mat same shape → defense cols are P + match(id, player_ids).
  off_col <- match(as.integer(as.vector(off_mat)), player_ids)
  def_col <- P + match(as.integer(as.vector(def_mat)), player_ids)

  row_off <- rep(seq_len(n), times = 5L)
  row_def <- rep(seq_len(n), times = 5L)

  row_idx <- c(row_off, row_def)
  col_idx <- c(off_col, def_col)

  X <- Matrix::sparseMatrix(
    i    = row_idx,
    j    = col_idx,
    x    = 1.0,
    dims = c(n, 2L * P)
  )

  y <- as.numeric(possessions[["points"]])

  list(X = X, y = y, player_ids = player_ids)
}
