# https://www.figma.com/colors/brick-red/
# brick-red

library(htmltools)
library(shiny)
library(echarts4r)
library(bslib)
# library(leaflet)
library(reactable)
library(fst)
library(tidyverse)
# library(sf)
library(rsconnect)
# library(sparkline)
# load(".RData")

# rm(past_populations,
#    instantiate_base_pop,
#    default_fracture4_female,
#    th,
#    test_poopulation,
#    teset_population,stroke_incidence,
#    population_w_established_prevalence,new_year_pop,wrapping_examples_in_function)
# rm(list=ls())
li = tags$li
ul = tags$ul

load('save_plts.RData',envir = globalenv() )


system("ls -lh")        # list files
system("echo Hello!")   # print message

source('./components/footer.R')
source('./components/legend.R')
source('modules/startup_overlay/startup_overlay_div.R')

source('./components/scenarios_div.R')
source('./components/hatched_sub_title.R')
source("helpers/update_echarts_dependencies.R")




lapply(ls(globalenv()), function(x){
  y <<- x
  obj <- get(x)
  print(x)
  if('echarts4r' %in% class(obj) ){
    print('T')
    
    if(!is.null(obj$x$theme) & obj$x$theme != ''){
      print(obj$x$theme)
      # print(x)
      # print(obj$x$theme)
      # obj$dependencies[[1]]$src$file <- system.file("htmlwidgets/lib/echarts-6.0.0/themes", package = "echarts4r")#htmltools::htmlDependency(name = obj$x$theme, version = "1.0.0",
      #                         src = system.file("htmlwidgets/lib/echarts-6.0.0/themes", package = "echarts4r"),
      #                        script = paste0(obj$x$theme, ".js")
      # )
      
      obj$dependencies[[length(obj$dependencies)]] <-  htmltools::htmlDependency(name = obj$x$theme, version = "1.0.0", 
                                                          src = system.file("htmlwidgets/lib/echarts-6.0.0/themes", package = "echarts4r"),
                                                          script = paste0(obj$x$theme, ".js")
      )
      
      
      # x<<-obj
      # print (obj)
      assign(x, obj, envir = globalenv())
    }
  
# if(uk_geo_map$dependencies[[2]]$src$file){
#     
#     obj$dependencies[[1]] <-  htmltools::htmlDependency(name = obj$x$theme, version = "1.0.0", 
#                                                                                src = system.file("htmlwidgets/lib/echarts-6.0.0", package = "echarts4r"),
#                                                                                script = paste0(obj$x$theme, ".js")
#     )
#     assign(x, obj, envir = globalenv())
# 
#     }
  }
  
})

# "/cloud/lib/x86_64-pc-linux-gnu-library/4.5/echarts-6.0.0"
# "echarts-world-1.0.0"
uk_geo_map$obj$dependencies[[1]] <-  htmltools::htmlDependency(name = "echarts-world", version = "1.0.0", 
                                                               src = system.file("htmlwidgets/lib/echarts-6.0.0", package = "echarts4r"),
                                                               script = paste0("world", ".js")
                                                               )

print('#################################')
print(system.file(package = "sparkline"))
print(dir(system.file("htmlwidgets/lib", package = "sparkline")))
print(file.exists(system.file("htmlwidgets/lib/jquery.sparkline/jquery.sparkline.min.js", package = "sparkline")))

print('#################################')

graph_wrapper <- function(..., header =NULL){
  
  div(class = "grid-item grid-item--graph theme-green",
      div(class = "grid-item-content",
          div(class = "chart-card",
              if(!is.null(header)){
                div(class = "card-header",# style = "font-size: 0.5em;",
                    header
                )},
              ...
          )
      )
  )
}

# theme_x <- readLines('theme.json')

ui <- page_fluid(
  theme = bs_theme(version = 5,
                   bootswatch = 'litera',
                   font_scale = 0.9,
                   primary = 'black'), #'#C04657'
  
  # startup_overlay_div(5000,7000),
  div(id = 'main-content', #class = "visually-hidden",
      
      #style = "opacity:0;",
      
      tags$head(
        # Include external dependencies
        # Custom CSS styling
        includeCSS('./www/styles.css'),
        HTML("<link rel='stylesheet' href='progress_bar.css' />"),
        
      ),
      
      # Main layout container
      
      # Control Panel
      
      div(class = 'w-100 navbar p-0 fixed-top border-0 d-flex gap-0 flex-column flex-wrap glass-card',
          shiny::tags$nav(
            #style='position:fixed;top:0px;left:0px',
            class = "navbar w-100 glass-card p-3 rounded", # bg-light mt-5
            shiny::h4(  "Population Health", span(class = 'lead','Public Health Agency'),
                        
                        HTML('<h7><span class="badge rounded-pill bg-opacity-75 bg-danger ">Climate Risk </span></h7>'),
                        span(HTML('<h7><span class="badge rounded-pill text-white bg-opacity-75 bg-primary">PHA', '' ,'</span></h7>')),
                        # span(HTML('<h7><span class="badge rounded-pill text-white bg-opacity-75 bg-primary">DEARA', '' ,'</span></h7>')),
                        HTML('<h7><span class="badge rounded-pill bg-opacity-75 bg-info ">Population Health Model </span></h7>'),
                        HTML('<h7 id = "move" style = "float:right;">
                       <!-- <a href="https://apply-for-innovation-funding.service.gov.uk/competition/2186/overview/e51c18bc-21b3-450d-bdbc-2f43dad3b268">
                       <span class="badge rounded-pill bg-light">
                        <i class="fa-solid fa-arrow-up-right-from-square"></i>
                       OPIP bid</span>
                       </a> -->
                       </h7>'),
                        class = "navbar-brand mb-0 w-100"
            )
          ),
          
          # div(class='mt-5 pt-5'),##position:fixed;top:0px;
          HTML('<nav id = "top-top"
                                  style = "width:100%;
                                  margin-inline:-12px;backdrop-filter: blur(5px);
                                  /*background: #00D4FF;
                                  background: linear-gradient(55deg, orange 55%, #FFD700 87%); 
                                  background: linear-gradient(55deg, #a90b0b 15%, #DDC7BA 74%);
                                 */
                                  background: linear-gradient(55deg,  rgb(255, 203, 47) 75%, #e0fbff 85%, #a6e7f1 94%);

                                  class=" w-100 bg-gradient-blue-cyan bg-opacity-50">
                      <div class="text-white">
                      <div id ="top-nav-content" class="d-flex gap-5 justify-content-center align-items-center">
                      <a href="#overview-section" class="nav-item bg-opacity-100 nav-iten p-1 px-4 rounded-pill text-white">
                      <i class="fas fa-tachometer-alt"></i>
                      <span class="fs-6">Overview</span>
                      </a>
                      <i class="fa-solid fa-chevron-right"></i>
                      <a href="#evidence-section" class="nav-item bg-opacity-100 nav-iten p-1 m-3 px-4 rounded-pill text-white">
                      <i class="fas fa-exclamation-triangle"></i>
                      <span class="fs-6">Prevalence</span>
                      </a>
                      <i class="fa-solid fa-chevron-right"></i>
                      <a href="#prevalence-section" class="nav-item bg-opacity-100 nav-iten p-1 px-4 rounded-pill text-white">
                      <i class="fas fa-tachometer-alt"></i>
                      <span class="fs-6">Reports</span>
                      </a>
                      <!-- <a href="#incidence-section" class="nav-item bg-opacity-100 nav-iten p-1 px-4 rounded-pill text-white">
                      <i class="fas fa-map-marked-alt"></i>
                      <span class="fs-6">Incidence</span>
                      </a>
                      <a href="#downstream-section" class="nav-item bg-opacity-100 nav-iten p-1 m-3 px-4 rounded-pill text-white">
                      <i class="fas fa-users"></i>
                      <span class="fs-6" > Dashboard</span> -->
                      </a>
                      </div>
                      </div>
                      </nav>')
          
      ),
      
      div(style='top:10vh;width:12vw;z-index:1000',class = ' ms-2  p-3 d-flex flex-column display-absolute position-fixed left-0 ',#shadow-sm glass-card
          
          div(class = "nav-section",
              h6(class = "bg-opacity-100 border-5  p-2 rounded-3  text-bg-dark text-light", "Climate Change"), #text-body-secondary
              icon( 'cloud-showers-heavy', class ='fs-1 m-1', style="color: rgb(250, 76, 55);"),
              icon( 'water', class ='fs-3 m-1' , style="color: rgb(76, 176, 255);"),
                  icon('sun', class = 'fs-4 m-1', style="color: rgb(255, 203, 47);"),
              div(class = "nav-item",
                  span(class = "nav-icon"),
                  "Only one page exists. Scroll for more"
              )
          ),
          
      ),
      
      div(class = "main-container", `data-bs-spy` = "scroll", `data-bs-target` = "#top-nav-content", `data-bs-offset` = "70",
          # div(class='mt-5 pt-5')
          # Main content area
          div(class = "content-area",
              # div( class="tab-pane active", id="overview", role="tabpanel", `aria-labelledby`="overview",
              
              div(class = "tab-content",
                  
                  # Dashboard Tab Content
                  
                  div(id = "dashboard-tab", class = "tab-pane show active", #
                      
                      div(class = "container-fluid",
                          style = "padding-left: 0%;padding-top:8%;padding-right:15%",
                          
                          div(
                            tags$head(
                              tags$style(HTML("

      #scrollspy-nav i {
  /*
  color: grey;
  Change icon color */
      }

      #scrollspy-content h5 {
  color: grey;         /* Change icon color */
  margin-left:1rem;
  margin-top:10px;

      }

 /*
#scrollspy-content span {
  font-size: 90%;;
  margin-left:2rem;
  padding-bottom:1.5rem;
  color:rgba(0,0,0,0.8);
  
}
            *\
            

#scrollspy-content div {

  /* margin-left:0.5rem;
  padding-bottom:0.5rem; */

      }

  #intro h5 >h5 {
  color: grey;         /* Change icon color */
  margin-left:2rem;

           }

  #intro p {
  color: dimgrey;         /* Change icon color */
  margin-left:2rem;

      }

#scrollspy-nav {
        border-radius:15px;
        /*
        position: sticky;
        top: 22vh;
        right: 10px;
        width: 80px;
        */
      }

      #scrollspy-content {
        margin-left: 50px;
        /*height: 6000px;*/
        overflow-y: scroll;
        overflow-x: hidden;

        position: relative;
      }

     #scrollspy-nav > a.nav-link.active{
      background-color:dar;
      color:white;
      border-radius:4px;
      }

      #scrollspy-nav a.nav-link.active{
      background-color: var(--bs-danger);
      color:white;
      border-radius:4px;
      }

      .section {
        height: 400px;
        padding-top: 60px;
      }
    "))
                            ),
                            

                            tags$head(
                              tags$script(
                                "
document.addEventListener('shown.bs.tab', function (event) {
                                          const scrollSpy = bootstrap.ScrollSpy.getInstance(document.body);
                                          if (scrollSpy) {
                                            //scrollSpy.refresh();
                                          } else {
                                          console.log('1');
                                            new bootstrap.ScrollSpy(document.body, {
                                              target: '#scrollspy-nav',
                                              offset: 0
                                            });
                                          }
                                        });

                                          // Re-initialize ScrollSpy every time a tab is shown
                                      document.addEventListener('DOMContentLoaded', function () {
                                          const scrollSpy = bootstrap.ScrollSpy.getInstance(document.body);
                                          if (scrollSpy) {
                                            //scrollSpy.refresh();
                                          } else {
                                          console.log('1');
                                            new bootstrap.ScrollSpy(document.body, {
                                              target: '#scrollspy-nav',
                                              offset: 0
                                            });
                                          }
                                        });"
                              )),
                            
                            # Scrollspy Nav
                            
                            # div( class="row",
                            #   div( class="col-2",
                            #div(style='',class = ' ms-2 p-3 d-flex flex-row',#shadow-sm glass-card
                            
                            div(style = 'padding-left:15%;min-height:100vh;',
                                id = "scrollspy-content",
                                `data-bs-spy` = "scroll",
                                `data-bs-target` = "#scrollspy-nav",
                                #`data-bs-offset` = "0",
                                #tabindex = "0",
                                style = "position: relative; overflow-y: auto; scroll-behavior: smooth;", # height: 100vh;
                                
                                tags$div( id = "intro",
                                          h4('Ambient Air Temperature and Climate Change',class = ' py-5 text-center border-bottom border-warning'),
#                                           tags$div(id = "item-1",
#                                                    tags$h5("Particulate Matter (PM2.5)"),
#                                                    tags$span("Only three sites in Northern Ireland have been
# measuring PM2.5 concentrations for at least
# five years (this being considered the minimum
#             for estimation of trends). Annual mean
# concentrations at these sites showed a decrease
# between 2019 and 2020, likely due to the COVID-19
# restrictions, but since then have remained fairly
# stable: 7-9 µg m-3 at urban sites, 4 µg m-3 at the
# rural Lough Navar. ")
#                                           ),
                                          
                                          # tags$div(id = "item-2",
                                          #          tags$h5('Sulphur dioxide'),
                                          #          tags$span("NSO₂")
                                          # ),
                                          # 
                                          # tags$div(id = "item-4",
                                          #          tags$h5('Nitrogen oxides'),
                                          #          tags$span("NOₓ")
                                          # ),
                                          
                                          # tags$div(id = "item-5",
                                          #          tags$h5('Ammonia'),
                                          #          tags$span("NH₃"),
                                          #          tags$div(id = "item-5-1",
                                          #                   # tags$h5("Note 1"),
                                          #                   tags$span("")
                                          #          ),
                                          #          tags$div(id = "item-5-2",
                                          #                   # tags$h5("Note 2"),
                                          #                   tags$span(style='font-weight:bold;',"")
                                          #          ),
                                          #          tags$div(id = "item-5-3",
                                          #                   #tags$h5("Note 3"),
                                          #                   tags$span(style='font-weight:bold;',"")
                                          #          ),
                                          #          # tags$div(id = "item-5-4",
                                          #          #          #tags$h5("Note 4"),
                                          #          #          tags$span("Number of patients aged 18 or over with CKD with classification of categories G3a to G5 (previously stage 3 to 5).")
                                          #          # ),
                                          #          tags$div(id = "item-5-5",
                                          #                   #tags$h5("Note 5"),
                                          #                   tags$span("")
                                          #          ),
                                          #          tags$div(id = "item-5-6",
                                          #                   #tags$h5("Note 6"),
                                          #                   tags$span("")
                                          #          )
                                          # ),
                                          
                                          tags$div(id = "item-6",
                                                   tags$h4(class= 'border-bottom my-5 border-info',"Temperature and morbidity"),
                                                   tags$span(class = 'mx-5',
tags$ul(
li('develop and evaluate adaptation measures, including quantifying health and
associated economic impacts'),
li('generate or access higher resolution climate data to support health impact
assessment at a range of warming levels'),
li('estimate heat and cold-related mortality across the UK under a range of scenarios
that combine different levels of warming and adaptation'),
li('Chapter 2. Temperature effects on mortality in a changing climate')
),
tags$ul(li('estimate and project heat and cold impacts on morbidity, including chronic diseases
and mental health. Future models should also consider premature mortality as years
of life lost (YLL) or other health outcome metrics'),
li('improve our understanding, quantitatively and qualitatively, of the drivers of
physiological and sociodemographic vulnerability to heat and cold among individuals,
households, communities and geographical regions'),
li('undertake comparative (between communities and regions and over time) studies of
mechanisms driving vulnerability to temperature, and changes to the temperaturehealth link over time'),
li("assess interventions targeted at the most at-risk populations to understand barriers to
behavioural change and to up-take of interventions, including consideration of equity
and social gradients in health risk"))
),
                                                   tags$div(id = "item-6-1",
                                                            #tags$h5("Cancer - Note 1"),
                                                            # tags$span(style='font-weight:bold;',"Because of the date cut-off in the definition of this register, prevalence trends are obscured by the increase in the size of the register due to the cumulative accrual of new cancer cases onto practice registers with each passing year.")
                                                   )
                                          ),
                                          
                                          
                                          tags$div(id = "item-9",
                                                   tags$h5(class= 'border-bottom my-5 border-info',"Representative Concentration Pathway"),
                                                   tags$span(class = 'mx-5',
                                                   "RCPs are scenarios climate change  to project future greenhouse gas concentrations. 
                                                             They describe future greenhouse gas concentrations (not emissions - prevalence, not incidence) All scenarios are considered plausible depending on the amount of greenhouse gases (GHG) emitted in the years to come.
                                                             The four RCPs – originally RCP2.6, RCP4.5, RCP6, and RCP8.5 – are labelled after the expected changes in radiative forcing values from the year 1750 to the year 2100 (2.6, 4.5, 6, and 8.5 W/m2, respectively)
                                                             The higher values mean higher greenhouse gas emissions and therefore higher global surface temperatures and more pronounced effects of climate change. 
                                                             The lower RCP values, on the other hand, are more desirable for humans but would require more stringent climate change mitigation efforts to achieve them."),
                                                   ul(li('RCP 1.9 is a pathway that limits global warming to below 1.5 °C, the aspirational goal of the Paris Agreement.')),
                                                   
                                                   tags$h5(class= 'border-bottom my-5 border-info',"IPCC Special Report on Emissions Scenarios"),
                                                   
                                                   tags$span(class = 'mx-5','(SRES), published in 2000, defines 40 future greenhouse gas and aerosol emission scenarios without explicit climate policies. 
                                                             They span four storyline families (A1, A2, B1, and B2) and six scenario groups based on demographic, economic, and technological drivers'),
                                                   
                                                   tags$div(id = "item-9-1",
                                                            
                                                            div(class ='d-flex flex-row my-5 py-5',
                                                                # sources, 
                                                                tags$head(
                                                                  HTML(  '<script src="js/boxplot.js"></script>'),

                                                                  # includeScript(path = 'js/boxplot.js')
                                                                          ),
                                                                div(id = 'temperature-boxplot-chart', style='width:600px;height:auto;'),
                                                                img(src ='Screenshot 2026-05-29 at 15.01.11.png', style='width:300px;height:auto;')
                                                            ),
                                                            div(class = 'visually-hidden',
                                                                pm25_chart
                                                                ),
                                                            tags$h5("
                                                            Annual average estimates of temperature-related (Hot and Cold) mortality rate per 100,000 ppl"
                                                            ),
                                                            
                                                            HTML(" <div id='main' style='height:560px'></div>
<script>

document.addEventListener('DOMContentLoaded', function () {

var chartDom = document.getElementById('main');
var myChart = echarts.init(chartDom);
var option;

const Icons = {

  Scotland  : './icons/scot.png',
  Wales : './icons/wales.png',
  London  :  './icons/england.png',
  NI :'./icons/NI.png',
};

const seriesLabel = {
  show: true
};

option = {
  title: {
    //text: 'Townsend Deprivation'
  },
  tooltip: {
    trigger: 'axis',
    axisPointer: {
      type: 'shadow'
    }
  },
  legend: {
    //data: ['City Alpha', 'City Beta', 'City Gamma', 'City Delta']
  },
  grid: {
    left: 300
  },
  toolbox: {
    show: true,
    feature: {
      saveAsImage: {}
    }
  },
  xAxis: {
    type: 'value',
    name: 'Mortality Rate per 100,00 ppl',
   // axisLabel: {  
   //   formatter: '{value}',
   //   textStyle: {
   //     align: 'right'
   //   }
   // },

    splitLine:{ show: false },
    axisLine: { show: false },
    axisTick: { show: false },
    axisLabel: { show: false }, 
  },
  yAxis: {
  name:'Region',
    splitLine:{ show: false },
    axisLine: { show: false },
    axisTick: { show: false },
    type: 'category',
    inverse: false,
    data: [
    'Scotland',
    'Wales',
    'London',
    'NI'
],
    axisLabel: {
           align: 'right',
            textStyle: {
        align: 'right'
      },
      formatter: function (value) {
        return '{' + value + '| }\\n{value|'  + '}';
      },
      margin: 20,
      rich: {
        value: {
          lineHeight: 5,
          align: 'right',
          color: '#888888',
                                                                 fontWeight: 'light'
                                                                 },

Wales: {
  height: 80,
  align: 'right',
  backgroundColor: {
    image: Icons.Wales
  },
  borderRadius: 10,
  borderWidth: 0,
  borderColor: '#ff8811'
},
Scotland: {
  height: 80,
  align: 'right',
  backgroundColor: {
    image: Icons.Scotland
  },
  borderRadius: 10,
  borderWidth: 0,
  borderColor: '#ff8811'
},
London: {
  height: 80,
  align: 'right',
  backgroundColor: {
    image: Icons.London
  },
  borderRadius: 10,
  borderWidth: 0,
  borderColor: '#ff8811'
},
NI: {
  height: 80,
  align: 'right',
  backgroundColor: {
    image: Icons.NI
  },
  borderRadius: 10,
  borderWidth: 0,
  borderColor: '#ff8811'
}
}
}
},
series: [
  {
    name: 'Cold',
    type: 'bar',
    itemStyle: {
      borderRadius: 5,
      color: '#000000'
    },
    data: [ 33.17, 51.14, 43.79, 183.93]
    
  },
  
  {
    name: 'Extreme Cold',
    type: 'bar',
    itemStyle: {
    width:100,
      borderRadius: 5,
      color: '#0000ff99'
    },
    data: [0.94, 1.51, 1.14, 3.63]
    
  },
  
{
    name: 'Extreme Heat',
    type: 'bar',
    itemStyle: {
    width:100,
      borderRadius: 5,
      color: '#ff000099'
    },
    data: [0.44, 1.41, 2.27, 1.73]
    
  },
  
]

};

option && myChart.setOption(option);

}); // DOMContentLoaded
</script>")
                                                   )
                                          ),
                                          tags$div(id = "item-10",
                                                   #tags$h5("Resources"),
                                                   # tags$span("Resources"),
                                                   tags$div(id = "item-10-1",
                                                            # tags$h5("Note 1"),
                                                            # tags$span("Resources"),
                                          
                                          # tags$a(1, href = 'https://www.airqualityni.co.uk/uploads/reports/66fe5c057bf6f-air-pollution-in-northern-ireland-2023-issue1-screen-optimised-672399cdd209a620008745.pdf'),
                                          # tags$a(2, href = 'https://www.airqualityni.co.uk/air-quality/health-effects'),
                                          # tags$a(3, href = 'https://www.sciencedirect.com/science/article/pii/S0048969719340823'),
                                          # tags$a(4, href = 'https://www.gov.uk/government/publications/health-matters-air-pollution/health-matters-air-pollution'),
                                          # tags$a(5, href = 'https://static-content.springer.com/esm/art%3A10.1038%2Fs41366-021-00849-8/MediaObjects/'),
                                          # tags$a(6, href = 'https://erg.ic.ac.uk/research/home/resources/ERG_ImperialCollegeLondon_HIA_AQ_LDN_11012021.pdf'),
                                          # tags$a(7, href = 'https://journals.plos.org/plosmedicine/article?id=10.1371/journal.pmed.1002602'),
                                          # tags$a(8, href = 'https://assets.publishing.service.gov.uk/media/5afef7a0e5274a4be3231bd0/Estimation_of_costs_to_the_NHS_and_social_care_due_to_the_health_impacts_of_air_pollution_-_summary_report.pdf'),
                                          # tags$a(9, href = 'https://www.sciencedirect.com/science/article/pii/S2214750022000506'),
                                          # tags$a(10, href = 'https://www.ahajournals.org/doi/10.1161/STROKEAHA.122.035498')
                                                   ),
                                          
                                          div(id = "Links",class='min-vh-100 pt-5 mt-5',
                                              div(class="text-dark bg-white fs-5 p-3 rounded-2 my-5 opacity-100 shadow-sm", h5('Links'), span(class='','')),
                                              div(class='justify-content-evenly min-vh-50 flex-wrap',#grid
                                                  # d-flex flex-row gap-2 py-5
                                                  
                                                  div(class = "  nav-card float-left text-white climate bg-opacity-50",
                                                      div(onclick = "window.open('https://assets.publishing.service.gov.uk/media/659ff712e96df5000df844bf/HECC-report-2023-chapter-2-temperature.pdf','_blank')",
                                                          class = "nav-card-icon",
                                                          icon("arrow-up-right-from-square")),
                                                      div(class = "nav-card-title", "UK Health Security Agency"),
                                                      div(class = "nav-card-description text-wrap ", "Health Effects of Climate Change
(HECC) in the UK: 2023 report
Chapter 2. Temperature effects on
mortality in a changing climate"),
                                                  ),
                                                  div(class = "  nav-card float-left text-white climate bg-opacity-50",
                                                      div(onclick = "window.open('https://www.metoffice.gov.uk/research/approach/collaboration/ukcp','_blank')",
                                                          class = "nav-card-icon",
                                                          icon("arrow-up-right-from-square")),
                                                      div(class = "nav-card-title", " UK Gov"),
                                                      div(class = "nav-card-description", "United Kingdom Climate Projections (2018)"),
                                                  ),
                                                  
                                                  div(class = "  nav-card float-left text-white climate bg-opacity-50",
                                                      div(onclick = "window.open('https://www.ahajournals.org/doi/10.1161/STROKEAHA.122.035498','_blank')",
                                                          class = "nav-card-icon",
                                                          icon("arrow-up-right-from-square")),
                                                      # div(class = "nav-card-title", "1"), 
                                                      div(class = "nav-card-description", "Burden of Non-communicable Diseases Attributable to High and Low Ambient Temperatures, /n \n //n \\n 1990–2031: A Forecasting Analysis for GBD 2021"),
                                                  ),
                                                  # 
                                                  # div(class = "grid-item nav-card float-left analytics bg-opacity-50",
                                                  #     div(onclick = "window.open('https://adhduk.org/adhd-statistics/','_blank')",
                                                  #         class = "nav-card-icon",
                                                  #         icon("arrow-up-right-from-square")),
                                                  #     div(class = "nav-card-title", "ADHD UK"),
                                                  #     div(class = "nav-card-description text-wrap ", "Rudimentary estimates of devolved nations, adult and children adhd prevalence"),
                                                  #     
                                                  # ),
                                                  # 
                                                  # div(class = "grid-item nav-card float-left settings bg-opacity-50",
                                                  #     div(onclick = "window.open('https://digital.nhs.uk/data-and-information/publications/statistical/mi-adhd/may-2025','_blank')",
                                                  #         class = "nav-card-icon",
                                                  #         icon("arrow-up-right-from-square")),
                                                  #     div(class = "nav-card-title", "NHS England"),
                                                  #     div(class = "nav-card-description", "Experimental Mental Health Statistics"),
                                                  # )
                                              ))
                                          ),
                                          
                                )
                            ),

div(style = 'padding-left:13%;',
    id = "scrollspy-content1",
    `data-bs-spy` = "scroll",
    `data-bs-target` = "#scrollspy-nav",
    #`data-bs-offset` = "0",
    #tabindex = "0",
    style = "position: relative; overflow-y: auto; scroll-behavior: smooth;", # height: 100vh;
    div(id = "scenarios", class = "pt-5 alert alert-light p-2", 
        
        
      h2("Scenarios")
      ),
        div(class = 'm-5 pt-5', 
            style = 'padding-left:15%;width:800px;',
            sm_hatched_subtitle('Scenarios')
        ),
    scenarios_div()
),



                            
                            tags$nav(
                              id = "scrollspy-nav",
                              class = "nav flex-column align-items-stretch nav-pills position-absolute position-sticky float-left",
                              style = 'width:12vw; z-index:100; top:30vh; left:0%;',
                              `data-bs-spy` = "scroll",
                              `data-bs-target` = "#scrollspy-nav",
                              `data-bs-offset` = "0",
                              tabindex = "0",
                              
                              tags$a(class = "nav-link active", href = "#intro", "Intro", `data-value` = "interactive"),
                              
                              tags$a(class = "nav-link", href = "#stroke", "Geography", `data-value` = "interactive"),
                              
                              tags$div(class = "nav flex-row ms-3 my-1",
                                       tags$a(class = "nav-link", href = "#stroke_banner", icon('table'), `data-value` = "interactive"),
                                       tags$a(class = "nav-link", href = "#stroke_age", icon('person-cane'), `data-value` = "interactive"),
                                       tags$a(class = "nav-link", href = "#stroke_sex", icon('venus-mars'), `data-value` = "interactive"),
                                       tags$a(class = "nav-link", href = "#stroke_trust", icon('globe'), `data-value` = "interactive"),
                                       tags$a(class = "nav-link", href = "#stroke_MDMquintile", icon('comments-dollar'), `data-value` = "interactive")
                              ),
                              
                              tags$a(class = "nav-link", href = "#section2", "Climate Projections", `data-value` = "interactive"),
                              tags$div(class = "nav flex-row ms-3 my-1",
                                       tags$a(class = "nav-link", href = "#atrial_fibrillation_age", icon('person-cane'), `data-value` = "interactive"),
                                       tags$a(class = "nav-link", href = "#atrial_fibrillation_sex", icon('venus-mars'), `data-value` = "interactive"),
                                       tags$a(class = "nav-link", href = "#atrial_fibrillation_trust", icon('globe'), `data-value` = "interactive"),
                                       tags$a(class = "nav-link", href = "#atrial_fibrillation_MDMquintile", icon('comments-dollar'), `data-value` = "interactive")
                              ),
                              
                            #   tags$a(class = "nav-link", href = "#section3", "Hypertension", `data-value` = "interactive"),
                            #   tags$div(class = "nav flex-row ms-3 my-1",
                            #            tags$a(class = "nav-link", href = "#hypertension_age", icon('person-cane'), `data-value` = "interactive"),
                            #            tags$a(class = "nav-link", href = "#hypertension_sex", icon('venus-mars'), `data-value` = "interactive"),
                            #            tags$a(class = "nav-link", href = "#hypertension_trust", icon('globe'), `data-value` = "interactive"),
                            #            tags$a(class = "nav-link", href = "#hypertension_MDMquintile", icon('comments-dollar'), `data-value` = "interactive")
                            #   ),
                            #   
                            #   tags$a(class = "nav-link", href = "#section4", "CHD", `data-value` = "interactive"),
                            #   tags$div(class = "nav flex-row ms-3 my-1",
                            #            tags$a(class = "nav-link", href = "#chd_age", icon('person-cane'), `data-value` = "interactive"),
                            #            tags$a(class = "nav-link", href = "#chd_sex", icon('venus-mars'), `data-value` = "interactive"),
                            #            tags$a(class = "nav-link", href = "#chd_trust", icon('globe'), `data-value` = "interactive"),
                            #            tags$a(class = "nav-link", href = "#chd_MDMquintile", icon('comments-dollar'), `data-value` = "interactive")
                            #   ),
                            #   
                            #   tags$a(class = "nav-link", href = "#section5", "CKD", `data-value` = "interactive"),
                            #   tags$div(class = "nav flex-row ms-3 my-1",
                            #            tags$a(class = "nav-link", href = "#ckd_age", icon('person-cane'), `data-value` = "interactive"),
                            #            tags$a(class = "nav-link", href = "#ckd_sex", icon('venus-mars'), `data-value` = "interactive"),
                            #            tags$a(class = "nav-link", href = "#ckd_trust", icon('globe'), `data-value` = "interactive"),
                            #            tags$a(class = "nav-link", href = "#ckd_MDMquintile", icon('comments-dollar'), `data-value` = "interactive")
                            #   ),
                            #   tags$a(class = "nav-link", href = "#section9", "Cancer", `data-value` = "interactive"),
                            #   tags$div(class = "nav flex-row ms-3 my-1",
                            #            tags$a(class = "nav-link", href = "#cancer_age", icon('person-cane'), `data-value` = "interactive"),
                            #            tags$a(class = "nav-link", href = "#cancer_sex", icon('venus-mars'), `data-value` = "interactive"),
                            #            tags$a(class = "nav-link", href = "#cancer_trust", icon('globe'), `data-value` = "interactive"),
                            #            tags$a(class = "nav-link", href = "#cancer_MDMquintile", icon('comments-dollar'), `data-value` = "interactive")
                            #   ),
                            #   
                            #   tags$a(class = "nav-link", href = "#section6", "Diabetes", `data-value` = "interactive"),
                            #   tags$div(class = "nav flex-row ms-3 my-1",
                            #            tags$a(class = "nav-link", href = "#diabetes_age", icon('person-cane'), `data-value` = "interactive"),
                            #            tags$a(class = "nav-link", href = "#diabetes_sex", icon('venus-mars'), `data-value` = "interactive"),
                            #            tags$a(class = "nav-link", href = "#diabetes_trust", icon('globe'), `data-value` = "interactive"),
                            #            tags$a(class = "nav-link", href = "#diabetes_MDMquintile", icon('comments-dollar'), `data-value` = "interactive")
                            #   ),
                            #   
                            #   tags$a(class = "nav-link", href = "#section8", "Dementia", `data-value` = "interactive"),
                            #   tags$div(class = "nav flex-row ms-3 my-1",
                            #            tags$a(class = "nav-link", href = "#dementia_age", icon('person-cane'), `data-value` = "interactive"),
                            #            tags$a(class = "nav-link", href = "#dementia_sex", icon('venus-mars'), `data-value` = "interactive"),
                            #            tags$a(class = "nav-link", href = "#dementia_trust", icon('globe'), `data-value` = "interactive"),
                            #            tags$a(class = "nav-link", href = "#dementia_MDMquintile", icon('comments-dollar'), `data-value` = "interactive")
                            #   ),
                            #   
                            #   tags$a(class = "nav-link", href = "#section7", "Heart Failure", `data-value` = "interactive"),
                            #   tags$div(class = "nav flex-row ms-3 my-1",
                            #            tags$a(class = "nav-link", href = "#heart_failure_age", icon('person-cane'), `data-value` = "interactive"),
                            #            tags$a(class = "nav-link", href = "#heart_failure_sex", icon('venus-mars'), `data-value` = "interactive"),
                            #            tags$a(class = "nav-link", href = "#heart_failure_trust", icon('globe'), `data-value` = "interactive"),
                            #            tags$a(class = "nav-link", href = "#heart_failure_MDMquintile", icon('comments-dollar'), `data-value` = "interactive")
                            #   )
                            ),
                            
                            #
                            #div(class = 'col-9',
                            
                            # Scrollspy content container — requires height and overflow
                            div(style = 'padding-left:13%;',
                                id = "scrollspy-content1",
                                `data-bs-spy` = "scroll",
                                `data-bs-target` = "#scrollspy-nav",
                                #`data-bs-offset` = "0",
                                #tabindex = "0",
                                style = "position: relative; overflow-y: auto; scroll-behavior: smooth;", # height: 100vh;
                                
                                # Stroke Section,
                                
                                div(id = "stroke", class = "pt-5 alert alert-light p-2", 
                                    h2("Geography")
                                    ),
                                
                                div(id = "stroke_age", class = "pt-5", 
                                    tags$h5(class= 'border-bottom my-5 py-2 border-info',
                                            "Map of Average Annual Temperature exceedance relative to 2010"),
                                    ),
                                # tags$span("describe"),
                                div(class = 'py-5 mx-5 shadow-sm',
                                    uk_geo_map
                                    ),
    
                                div(id = "stroke_sex", class = "pt-5", 
                                tags$h4(class= 'border-bottom my-5 py-2 border-info',
                                        "Average Annual Temperature exceedance for 3 scenarios"),
                                    ),
                                
                                    
                                # tags$span("describe"),
                                
                                div(class=  'd-flex flex-row gap-5 justify-content-around',
                                    div(class = 'w-25', h6('Low'),  time1_geo_map),
                                    div(class = 'w-25', h6('Medium'),  time2_geo_map),
                                    div(class = 'w-25', h6('High'),  time3_geo_map)
                                ),
                                # stroke_sex,
                                # div(id = "stroke_trust", class = "pt-5", h4("Trust")),
                                # stroke_HSCT,
                                # div(id = "stroke_MDMquintile", class = "pt-5", h4("MDM Quintile")),
                                # stroke_mdm_quintile,
                                #
                                div(id = "atrial_fibrillation",
                                    class = "py-4 my-5 alert text-black bg-light shadow-sm",
                                    h2("Projections")),
                                div(id = "atrial_fibrillation_age", class = "pt-5", 
                                    h4(class= 'border-bottom my-5 py-2 border-info',
                                       "Scenarios")),
                                ni_scenarios_temp_proj_plt,
                       
                                
                                # atrial_fibrillation_age20,
                                div(id = "atrial_fibrillation_sex", class = "pt-5", 
                                    h5(class= 'border-bottom my-5 py-2 border-info',
                                       "Land Temperatures")),
                                land_temp_proj_plt,
                                
                                div(id = "atrial_fibrillation_trust", class = "pt-5", 
                                    h5(class= 'border-bottom my-5 py-2 border-info',
                                       "Sea Level")),
                                sea_lvl_plt,
                                
                                div(id = "atrial_fibrillation_MDMquintile", class = "pt-5", 
                                    
                                #     div(class = 'd-flex flex-row gap-5',
                                #     div(h5(class= 'border-bottom my-5 py-2 border-info',
                                #        "Sea Level"),
                                # sea_lvl_plt),
                                # div(
                                    h5(class= 'border-bottom my-5 py-2 border-info',
                                       "Basins"),
                                basins_plot#)
                                # )
                                    ),
                                
                 
                                # icon('globe',class='visually-hidden'),
                                # div(id = "hypertension_age", class = "pt-5", h4("Age")),
                                # # hypertension_age20,
                                # div(id = "hypertension_sex", class = "pt-5", h4("Sex")),
                                # # hypertension_sex,
                                # div(id = "hypertension_trust", class = "pt-5", h4("Trust")),
                                # # hypertension_HSCT,
                                # div(id = "hypertension_MDMquintile", class = "pt-5", h4("MDM Quintile")),
                                # # hypertension_mdm_quintile,
                                # 
                                # div(id = "chd", class = "pt-5", h2("Coronary Heart Disease")),
                                # div(id = "chd_age", class = "pt-5", h4("Age")),
                                # # chd_age20,
                                # div(id = "chd_sex", class = "pt-5", h4("Sex")),
                                # # chd_sex,
                                # div(id = "chd_trust", class = "pt-5", h4("Trust")),
                                # # chd_HSCT,
                                # div(id = "chd_MDMquintile", class = "pt-5", h4("MDM Quintile")),
                                # chd_mdm_quintile,
     
                                
                                div(id = "outro", class = "pt-5", h2("Notes")),
                                
                            )

                            
                          )
                          
               
                      )
                      
                      
                  ) # End of dashboard grid
                  #, # End of dashboard tab content
              ),
              
      
              
          ) # End of tab-content-container
          
      ), # Close content-area
      
      # Initialize Packery with Click and Expand JavaScript
      tags$script(HTML("
$(document).ready(function() {

    // Tab Navigation Functionality
    $('.nav-item').on('click', function() {
      // Remove active class from all nav items
      $('.nav-item').removeClass('active');
      // Add active class to clicked item
      $(this).addClass('active');

      // Hide all tab content
      $('.tab-pane').removeClass('active show')

      // Show corresponding tab content based on nav item text
      var navText = $(this).text().trim().toLowerCase();
      var tabId = '';

      switch(navText) {
        case 'dashboard':
          tabId = 'dashboard-tab';
          break;
        case 'analytics':
          tabId = 'analytics-tab';
          break;
        case 'reports':
          tabId = 'reports-tab';
          break;
        case 'geography':
          tabId = 'geography-tab';
          break;
        case 'deprivation':
          tabId = 'deprivation-tab';
          break;
        case 'population':
          tabId = 'population-tab';
          break;
        case 'intervention':
          tabId = 'intervention-tab';
          break;
        case 'specify':
          tabId = 'specify-tab';
          break;
        case 'scenarios':
          tabId = 'scenarios-tab';
          break;
        case 'obesity risk':
          tabId = 'ObesityRisk-tab';
          break;
        case 'northern trust':
          tabId = 'NorthernTrust-tab';
          break;
        case 'lifestyle':
          tabId = 'lifestyle-tab';
          break;
         case 'society':
          tabId = 'society-tab';
          break;
        default:
          tabId = 'dashboard-tab';
      }

      $('#' + tabId).addClass('active show')

      // Re-initialize packery if dashboard tab is shown
      if (tabId === 'dashboard-tab') {
        setTimeout(function() {
          $('.grid').packery();
        }, 100);
      }

      // Initialize pivot module if reports tab is shown
      if (tabId === 'reports-tab') {
        setTimeout(function() {
          // Trigger pivot module column update
          if (window.Shiny && window.Shiny.setInputValue) {
            window.Shiny.setInputValue('pivot_reports_tab_shown', Math.random());
          }

          // Re-trigger any drag-drop initialization if needed
          if (typeof window.setupDropzone === 'function') {
            console.log('Re-initializing pivot drag-drop zones');
            window.setupDropzone('#column-pool');
            window.setupDropzoneCat('#groups-drop');
            window.setupDropzoneCat('#wide-by-drop');
            window.setupDropzone('#values-drop');
            window.setupDropzoneValueFunc('#value-func-drop');
          }
        }, 200);
      }
    });

  }, 500); // Small delay to ensure DOM is ready

  // Initialize Bootstrap Scrollspy
  var scrollspyEl = document.querySelector('[data-bs-spy=\"scroll\"]');
  if (scrollspyEl) {
    var scrollspy = new bootstrap.ScrollSpy(scrollspyEl, {
      target: '#top-nav-content',
      offset: 80
    });
  }

});
"
                       
      ), # End tags$script
      ), # End main-container
      
      footer()
  ))

# ============================================================================
# SERVER
# ============================================================================

server <- function(input, output, session) {
  
}

options(shiny.autoreload = TRUE)
shinyApp(ui = ui, server = server)
