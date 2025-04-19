import { application } from "./application"


import { registerControllers } from "stimulus-vite-helpers"

// Register all controllers automatically
const controllers = import.meta.globEager("./**/*_controller.js")
registerControllers(application, controllers)

// Eager load critical controllers
