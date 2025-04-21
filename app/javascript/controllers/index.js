import { application } from "./application"


// Manually register Stimulus controllers
import AutocompleteController from "./autocomplete_controller"
import CollapsibleController from "./collapsible_controller"
import FileUploadController from "./file_upload_controller"
import SearchFiltersController from "./search_filters_controller"
import SidebarNavController from "./sidebar_nav_controller"
import ThemeToggleController from "./theme_toggle_controller"

// Register controllers with identifiers matching data-controller values
application.register("autocomplete", AutocompleteController)
application.register("collapsible", CollapsibleController)
application.register("file-upload", FileUploadController)
application.register("search-filters", SearchFiltersController)
application.register("sidebar-nav", SidebarNavController)
application.register("theme-toggle", ThemeToggleController)
