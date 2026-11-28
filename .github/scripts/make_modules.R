# Lager WGCNA-modulene på GitHub og sjekker om de er helt like Charlenes.
# Koden i Project.Rmd kjøres uendret, fram til og med WGCNA-chunken.

# Charlenes modulstørrelser, fra knitten hennes (Project.html, 20.11.2026)
CHARLENE <- c(
  black = 1334, blue = 2584, brown = 2332, cyan = 153, green = 2185,
  greenyellow = 344, grey = 3216, grey60 = 119, lightcyan = 136,
  lightgreen = 102, lightyellow = 85, magenta = 422, midnightblue = 141,
  pink = 733, purple = 351, red = 1350, royalblue = 79, salmon = 166,
  tan = 250, turquoise = 3207, yellow = 2198
)
MODULES_FILE <- "data/wgcna_modules.rds"


# Skriv koden fra `rmd` fram til og med WGCNA-chunken til fila `out`.
# Returnerer navnene på chunkene som er med.
extract_until_wgcna <- function(rmd, out) {
  all.code <- tempfile(fileext = ".R")
  knitr::purl(rmd, output = all.code, documentation = 1, quiet = TRUE)
  code <- readLines(all.code, encoding = "UTF-8")

  # purl skriver hver chunk-overskrift som "## ----navn, valg----"
  headers <- grep("^## ----", code)
  wgcna <- grep("^## ----WGCNA[,-]", code)
  stopifnot(length(wgcna) == 1)
  after <- headers[headers > wgcna][1]

  writeLines(code[seq_len(after - 1)], out, useBytes = TRUE)
  invisible(code[headers[headers <= wgcna]])
}


# Sammenlign modulstørrelsene med Charlenes.
compare_with_charlene <- function(colors) {
  found <- table(colors)
  same <- identical(names(found), names(CHARLENE)) &&
    all(as.vector(found) == CHARLENE)
  sizes <- paste(names(found), as.vector(found), sep = "=", collapse = ", ")
  text <- sprintf(
    "%d moduler + grey %s | lik Charlenes: %s | %s",
    sum(names(found) != "grey"), found["grey"], same, sizes
  )
  list(same = same, text = text)
}


main <- function() {
  extract_until_wgcna("Project.Rmd", "up_to_wgcna.R")

  # Modul-fila skal ikke finnes, slik at WGCNA regner på nytt
  unlink(MODULES_FILE)
  env <- new.env()
  source("up_to_wgcna.R", local = env, encoding = "UTF-8")

  result <- compare_with_charlene(env$modules$colors)

  # Filene som lastes opp fra jobben
  dir.create("out", showWarnings = FALSE)
  file.copy(MODULES_FILE, "out/wgcna_modules.rds", overwrite = TRUE)
  writeLines(as.character(result$same), "out/match.txt")
  writeLines(capture.output(sessionInfo()), "out/sessioninfo.txt")

  cat("\n", result$text, "\n")
  cat(sprintf("::notice title=Moduler (%s)::%s\n", R.version$arch, result$text))
}


if (sys.nframe() == 0L) main()
