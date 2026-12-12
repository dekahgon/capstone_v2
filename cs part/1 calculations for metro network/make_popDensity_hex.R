# ------------------------------------------------------------------------------
# CREATING POPULATIONAL DENSITY DATA FOR THE SP METROPOLITAN REGION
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
# --- 2.2) Pull the pop data for these areas (V0001 is total population)
pop <- read_tracts(year = 2022, dataset = "Basico", showProgress = FALSE) |>
  filter(code_muni %in% sp_municipalities) |>
  select(code_tract, V0001) |>
  collect() |>
  mutate(code_tract = as.character(code_tract),
         pop = as.numeric(V0001))

census_data <- census_data |>
  left_join(pop |> select(code_tract, pop), by = "code_tract") |>
  mutate(pop=coalesce(pop, 0))

sum(census_data$pop)  # check: 20731920 PEOPLE

# 3) COMBINE WITH HEXAGONS
sp_boundary <- # ------------------------------------------------------------------------------
# CREATING POPULATIONAL DENSITY DATA FOR THE SP METROPOLITAN REGION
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
# --- 2.2) Pull the pop data for these areas (V0001 is total population)
pop <- read_tracts(year = 2022, dataset = "Basico", showProgress = FALSE) |>
  filter(code_muni %in% sp_municipalities) |>
  select(code_tract, V0001) |>
  collect() |>
  mutate(code_tract = as.character(code_tract),
         pop = as.numeric(V0001))

census_data <- census_data |>
  left_join(pop |> select(code_tract, pop), by = "code_tract") |>
  mutate(pop=coalesce(pop, 0))

sum(census_data$pop)  # check: 20731920 PEOPLE

# 3) SET UP THE HEXAGONS
sp_boundary <- census_data |>
  st_make_valid() |>
  st_union() |>
  st_transform(4326) # h3jsr needs WGS84

cells <- polygon_to_cells(sp_boundary, res = hex_size, simple = TRUE) |>
  unlist()

hex <- cell_to_polygon(cells, simple = FALSE) # sf with h3_address + geometry

# 4) PROJECT POPULATION TO THE HEXAGONS (WEIGHTED BY AREA)
tracts_utm <- census_data |> st_make_valid() |> st_transform(31983)
hex_utm    <- hex |> st_transform(31983)

hex_pop <- st_interpolate_aw(tracts_utm["pop"], hex_utm, extensive = TRUE)

hex_utm$pop <- hex_pop$pop

# 5) CALCULATE DENSITY
hex_utm <- hex_utm |>
  mutate(area_km2 = as.numeric(st_area(geometry)) / 1e6,
         dens_km2 = pop / area_km2) |>
  rename(h3_id = h3_address)   # shapefile field names max 10 characters

# 6) SAVE DATA
st_write(hex_utm, "spMetroRegion_h3_res9_pop.shp", delete_dsn = TRUE)

