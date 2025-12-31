// Import and register all your controllers from the importmap via controllers/**/*_controller
import { application } from "controllers/application"

import IngredientsController from "controllers/ingredients_controller"

application.register("ingredients", IngredientsController)

import { eagerLoadControllersFrom } from "@hotwired/stimulus-loading"
eagerLoadControllersFrom("controllers", application)
