library(shiny)
library(dplyr)
library(ggplot2)


ui <- fluidPage(
  titlePanel("Star Wars"),
    h1("Star Wars Characters"),
    
    sidebarLayout(
        sidebarPanel(
            sliderInput("taille",
                        "Number of taille:",
                        min = 0,
                        max = 250,
                        value = 125)
        ),

        mainPanel(
           plotOutput("StarWarsPlot")
        )
    )
)


server <- function(input, output) {

    output$StarWarsPlot <- renderPlot({
      starwars |> 
      filter(height > input$taille) |>
        ggplot(aes(x = height)) +
        geom_histogram(
          binwidth = 10, 
          fill = "darkgray", 
          color = "white"
        )
    })
}


shinyApp(ui = ui, server = server)
