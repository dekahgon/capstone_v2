# ------------------------------------------------------------------------------
# CREATING INCOME DATA FOR THE SP METROPOLITAN REGION
# ------------------------------------------------------------------------------
# NOTE: the 2022 census does not publish income per person at tract level.
# The closest variable is V06004: average monthly income of household heads
# (pessoas responsáveis) who have an income. Check it with:
# data_dictionary(year = 2022, dataset = "tracts")
# ------------------------------------------------------------------------------
library(geobr)
library(censobr)
library(h3jsr)
library(sf)
library(dplyr)

hex_size <- 9

# Make sure the projections are correct
sf_use_s2(FALSE)

# 1) LOAD SPATIAL BOUNDARY DATA FOR METROPOLITAN AREAS AND GET THE CODES
metro_areas <- read_metro_area(year = 2018, showProgress = FALSE)
sp_municipalities <- metro_areas |>
  filter(name_metro == "Rm São Paulo") |>
  pull(code_muni)

length(sp_municipalities) # check: there are indeed 39

# 2) PULL CENSUS DATA
# --- 2.1) Get the census spatial boundary data we need
census_data <- read_census_tract(code_tract = "SP", year = 2022,
                                 simplified = FALSE, showProgress = FALSE) |>
  filter(code_muni %in% sp_municipalities) |>
  mutate(code_tract = as.character(code_tract)) # convert to text

# --- 2.2) Pull the pop data (V0001 is total population), used as weights
pop <- read_tracts(year = 2022, dataset = "Basico", showProgress = FALSE) |>
  filter(code_muni %in% sp_municipalities) |>
  select(code_tract, V0001) |>
  collect() |>
  mutate(code_tract = as.character(code_tract),
         pop = as.numeric(V0001))

# --- 2.3) Pull the income data (V06004 is average income of household heads)
income <- read_tracts(year = 2022, dataset = "ResponsavelRenda", showProgress = FALSE) |>
  filter(code_muni %in% sp_municipalities) |>
  select(code_tract, V06004) |>
  collect() |>
  mutate(code_tract = as.character(code_tract),
         # some values may come as text with a comma, or as "X" when IBGE hides them
         income = suppressWarnings(as.numeric(gsub(",", ".", V06004))))

summary(income$income) # check: values in R$, NAs are hidden or empty tracts

census_data <- census_data |>
  left_join(pop |> select(code_tract, pop), by = "code_tract") |>
  left_join(income |> select(code_tract, income), by = "code_tract") |>
  mutate(pop = coalesce(pop, 0),
         # only tracts with income data count towards the average
         pop_w     = ifelse(is.na(income), 0, pop),
         income_x_pop = ifelse(is.na(income), 0, income * pop))

# 3) SET UP THE HEXAGONS
sp_boundary <- census_data |>
  st_transform(31983) |>
  st_make_valid() |>
  st_union() |>
  st_transform(4326) # h3jsr needs WGS84

cells <- polygon_to_cells(sp_boundary, res = hex_size, simple = TRUE) |>
  unlist()

hex <- cell_to_polygon(cells, simple = FALSE) # sf with h3_address + geometry

# 4) PROJECT INCOME TO THE HEXAGONS
# Income is an average, so it can't be split by area like population.
# Instead we split "income x population" and population by area,
# then divide: this gives a population-weighted average income per hexagon.
tracts_utm <- census_data |> st_make_valid() |> st_transform(31983)
hex_utm    <- hex |> st_transform(31983)

hex_vals <- st_interpolate_aw(tracts_utm[c("income_x_pop", "pop_w")],
                              hex_utm, extensive = TRUE)

hex_utm$inc_x_pop <- hex_vals$income_x_pop
hex_utm$pop_w     <- hex_vals$pop_w

# 5) CALCULATE AVERAGE INCOME
hex_utm <- hex_utm |>
  mutate(income = ifelse(pop_w > 0, inc_x_pop / pop_w, NA)) |>
  select(h3_id = h3_address, income, pop_w)   # shapefile field names max 10 characters

summary(hex_utm$income)

# 6) SAVE DATA
out <- "spMetroRegion_h3_res9_income.shp"
st_write(hex_utm, out, delete_dsn = file.exists(out))