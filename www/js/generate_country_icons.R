x <- read_sf("geoBoundaries-GBR-ADM2.geojson")


plot(x)

x$shapeName

y <- reduce(
  list(
    data.frame(id = as.character(1:151) , country ='England'),
    data.frame(id = as.character(152:162),  country ='NI'),
    data.frame(id = as.character(163:194) , country ='Scotland'),
    data.frame(id = as.character(195:216) , country ='Wales')
), rbind
)

co <- left_join(rownames_to_column( x,'id'), y) %>% 
  group_by(country) %>% 
  summarise(goemetry = st_union(geometry)) #%>%   plot()


co1 <- geojsonio::geojson_list(co)


  co |>
    st_drop_geometry() %>% #View()
    # mutate(temp = temp+10) %>% 
    ungroup() %>% 
    e_charts(country,labels=F,reorder = F) |>
    e_map_register("my_map", co1, nameProperty = "") |> #, nameProperty = "grid"
    e_map(country, map = "my_map", roam = F, nameProperty = "country" , emphasis = list(label = list(show =F)) ,
          select = list(label = list(show =F)) 
          # color='green',
          # boundingCoords = list(
          #   c(-12,60),
          #   c(2,50)
          # )
    ) 

  
  ,
  series: [
    {
      name: 'NI',
      type: 'bar',
      itemStyle: {
        borderRadius: 5,
        color: '#000000'
      },
      data:[219.12, 183.93, 299.91, 293.75, 241.48, 405.92, 367.98, 306.81, 540.21, 357.82, 296.80, 514.77]
      
    }
    
  ],
  series: [
    {
      name: 'UK',
      type: 'bar',
      itemStyle: {
        borderRadius: 5,
        color: '#000000'
      },
      data:  [69.36, 56.95, 90.86, 84.85, 69.80, 111.87, 94.99, 79.01, 132.20, 88.00, 75.16, 121.20]
      
    }
    
  ]