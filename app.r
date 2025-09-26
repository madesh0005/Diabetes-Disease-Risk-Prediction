# Install required packages if not already installed
# install.packages(c("shiny", "shinythemes", "mlbench", "randomForest"))

library(shiny)
library(shinythemes)
library(mlbench)
library(randomForest)

# --- Load Dataset ---
data(PimaIndiansDiabetes2, package="mlbench")
df <- PimaIndiansDiabetes2
df[is.na(df)] <- 0  # Replace NA with 0

# --- Train Models ---
set.seed(123)

# Female model (includes pregnancies)
female_df <- df
female_model <- randomForest(diabetes ~ ., data=female_df, ntree=200)

# Male model (exclude pregnancies)
male_df <- subset(df, select = -pregnant)
male_model <- randomForest(diabetes ~ ., data=male_df, ntree=200)

# --- Shiny App ---
ui <- fluidPage(
  theme = shinytheme("flatly"),
  titlePanel("🩺 Diabetes Risk Prediction"),
  
  fluidRow(
    column(4,
           wellPanel(
             h4("Enter Patient Details"),
             selectInput("gender", "Gender:", choices = c("Male", "Female")),
             
             # Conditional pregnancy input for females
             conditionalPanel(
               condition = "input.gender == 'Female'",
               numericInput("pregnant", "Number of times pregnant:", 0, min=0, max=20)
             ),
             
             numericInput("glucose", "Plasma glucose concentration:", 120, min=0, max=300),
             numericInput("pressure", "Diastolic blood pressure:", 70, min=0, max=150),
             numericInput("triceps", "Triceps skin fold thickness:", 20, min=0, max=100),
             numericInput("insulin", "2-Hour serum insulin:", 80, min=0, max=900),
             numericInput("mass", "BMI (Body Mass Index):", 30, min=10, max=70),
             numericInput("pedigree", "Diabetes pedigree function:", 0.5, min=0, max=2),
             numericInput("age", "Age:", 30, min=1, max=120),
             br(),
             actionButton("predictBtn", "🔍 Predict Risk", class = "btn btn-primary btn-lg")
           )
    ),
    
    column(8,
           wellPanel(
             h3("📊 Prediction Result"),
             uiOutput("resultBox")
           )
    )
  )
)

server <- function(input, output) {
  
  observeEvent(input$predictBtn, {
    if (input$gender == "Female") {
      new_patient <- data.frame(
        pregnant = input$pregnant,
        glucose = input$glucose,
        pressure = input$pressure,
        triceps = input$triceps,
        insulin = input$insulin,
        mass = input$mass,
        pedigree = input$pedigree,
        age = input$age
      )
      prob <- predict(female_model, new_patient, type="prob")
      pred <- predict(female_model, new_patient)
    } else { # Male
      new_patient <- data.frame(
        glucose = input$glucose,
        pressure = input$pressure,
        triceps = input$triceps,
        insulin = input$insulin,
        mass = input$mass,
        pedigree = input$pedigree,
        age = input$age
      )
      prob <- predict(male_model, new_patient, type="prob")
      pred <- predict(male_model, new_patient)
    }
    
    output$resultBox <- renderUI({
      tagList(
        h4(paste("✅ Prediction:", as.character(pred))),
        h5(paste("Probability of Diabetes:", round(prob[1,"pos"]*100, 2), "%")),
        h5(paste("Probability of No Diabetes:", round(prob[1,"neg"]*100, 2), "%")),
        hr(),
        p("💡 Tip: Maintain a healthy diet, exercise regularly, and monitor glucose levels.")
      )
    })
  })
}

# Run the Shiny App
shinyApp(ui = ui, server = server)
