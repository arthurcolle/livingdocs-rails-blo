import { application } from "./application"

import AutocompleteController from "./autocomplete_controller"
application.register("autocomplete", AutocompleteController)

import SearchFiltersController from "./search_filters_controller"
application.register("search-filters", SearchFiltersController)import { application } from "./application"
import { registerControllers } from "stimulus-vite-helpers"

// Register all controllers automatically
const controllers = import.meta.globEager("./**/*_controller.js")
registerControllers(application, controllers)

// Eager load critical controllers
import ThemeToggleController from "./theme_toggle_controller"
import SidebarNavController from "./sidebar_nav_controller"
import CollapsibleController from "./collapsible_controller"
import AutocompleteController from "./autocomplete_controller"
import SearchFiltersController from "./search_filters_controller"
import FileUploadController from "./file_upload_controller"

application.register("theme-toggle", ThemeToggleController)
application.register("sidebar-nav", SidebarNavController)
application.register("collapsible", CollapsibleController)
application.register("autocomplete", AutocompleteController)
application.register("search-filters", SearchFiltersController)
application.register("file-upload", FileUploadController)
