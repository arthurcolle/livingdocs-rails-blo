import { application } from "./application"

import AutocompleteController from "./autocomplete_controller"
application.register("autocomplete", AutocompleteController)

import SearchFiltersController from "./search_filters_controller"
application.register("search-filters", SearchFiltersController)