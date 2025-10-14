#app

library(sf)
library(leaflet)
library(leaflet.extras)
library(shiny)


ui=shiny::flowLayout(
  leafletOutput("mapa_principal", height = "95vh",width = "95vw")
)
server <- function(input, output, session) {
  output$mapa_principal <- renderLeaflet({
    leaflet() |> 
      addTiles() |> 
      setView(lng = -98, lat = 20, zoom = 6) |>  
      addLayersControl(
        options = layersControlOptions(collapsed = FALSE)
      ) |> 
      addDrawToolbar()
  })
  observeEvent(input$mapa_principal_draw_new_feature, {
    print("El usuario hizo un dibujito")
    print(input$mapa_principal_draw_new_feature)
    print(class(input$mapa_principal_draw_new_feature))
  })
}
shinyApp(ui, server)

