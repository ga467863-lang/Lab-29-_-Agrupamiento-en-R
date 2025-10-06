

#Lab 29 
#Objetivo: sumar una cierta variable por ejemplo pci sumar dependiendo del grupo al que pertenece
#alumna: Maria Concepcion García Pérez


#1Cargar paquetes
library(data.table)
library(dplyr)


#2Cargar base de datos
choose.files()


#3 Crear la data
data2013 <- read.csv("1.- UAEH/3.- Doctorado UAEH/4.- Cuarto Semestre Complejidad/Modulo III/1.- Laboratorios/Lab 29/greenR_2013.csv")
                     
#4 Tabla de datos
data2013 <- as.data.table(data2013)


#5Ver la tipo de datos que sea data table
class(data2013)


#6 Crear el  data frame que se llame resultados
resultados2013 <- data2013 %>% 
  group_by(location_name) %>% 
  summarise(suma_GCI_2013 = sum(GCI_2013, na.rm = T),
            suma_GP_SINVCR = sum(GP_SINVCR, na.rm = T),
            suma_GCP_2013 = sum(GCP_2013, na.rm = T),
            count = n())

names(data2013)
