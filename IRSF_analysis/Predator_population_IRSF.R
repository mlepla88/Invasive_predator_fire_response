library(ctmm)

#### 1 Year Post Fire #####

### CATS ####

setwd("C:/PhD Back Up/Chapter_3/Data/IRSF_models/Old_burns/Cat")

gaston<- readRDS("Gaston_2021_burns_irsf.rds")
hades<- readRDS("Hades_2021_burns_irsf.rds")
aegon<- readRDS("Aegon_3rd_2022_burns_irsf.rds")

cats<- list(gaston, hades, aegon)

cat_mean<- mean(cats)

summary(cat_mean)

### FOX ####

setwd("C:/PhD Back Up/Chapter_3/Data/IRSF_models/Old_burns/Fox")

aerys<- readRDS("Aerys_2022_irsf.rds")
rhaenys<- readRDS("Rhaenys_2022_irsf.rds")
scar<- readRDS("Scar_2021_irsf.rds")

fox<- list(aerys, rhaenys, scar)

fox_mean<- mean(fox)

summary(fox_mean)


##### PRE-FIRE #####
### CATS ####
setwd("C:/PhD Back Up/Chapter_3/Data/IRSF_models/Pre_fire/Cat")

gaston1<- readRDS("Gaston_GVR_irsf_prefire.rds")
gaston2<- readRDS("Gaston_RR_irsf_prefire.rds")
jaffar1<- readRDS("Jaffar_EG_irsf_prefire.rds")
jaffar2<- readRDS("Jaffar_HG_irsf_prefire.rds")
aegon<- readRDS("Aegon_CP_irsf_prefire.rds")

cats<- list(gaston1, 
            gaston2, 
            jaffar1, 
            jaffar2,
            aegon)

cat_mean<- mean(cats)

summary(cat_mean)

### FOX ####

setwd("C:/PhD Back Up/Chapter_3/Data/IRSF_models/Pre_fire/Fox")

aerys<- readRDS("Aerys_CH5_irsf_prefire.rds")
cruella<- readRDS("Cruella_CH2_irsf_prefire.rds")
maleficent<- readRDS("Maleficent_GVR_irsf_prefire.rds")
ursula<- readRDS("Ursula_GVR_irsf_prefire.rds")
scar<- readRDS("Scar_CH3_irsf_prefire.rds")
yzma<- readRDS("Yzma_GVR_irsf_prefire.rds")

fox<- list(aerys, 
           cruella, 
           maleficent,
           ursula,
           scar,
           yzma)

fox_mean<- mean(fox)

summary(fox_mean)

##### 1-month Post-FIRE #####

### CATS ####
setwd("C:/PhD Back Up/Chapter_3/Data/IRSF_models/Post_fire_1/Cat")

gaston1<- readRDS("Gaston_GVR_irsf_postfire_1.rds")
gaston2<- readRDS("Gaston_RR_irsf_postfire_1.rds")
jaffar1<- readRDS("Jaffar_EG_irsf_postfire_1.rds")
jaffar2<- readRDS("Jaffar_HG_irsf_postfire_1.rds")
aegon<- readRDS("Aegon_CP_irsf_postfire_1.rds")

cats<- list(gaston1, 
            gaston2, 
            jaffar1, 
            jaffar2,
            aegon)

cat_mean<- mean(cats)

summary(cat_mean)

### FOX ####

setwd("C:/PhD Back Up/Chapter_3/Data/IRSF_models/Post_fire_1/Fox")

aerys<- readRDS("Aerys_CH5_irsf_postfire_1.rds")
cruella<- readRDS("Cruella_CH2_irsf_postfire_1.rds")
maleficent<- readRDS("Maleficent_GVR_irsf_postfire_1.rds")
ursula<- readRDS("Ursula_GVR_irsf_postfire_1.rds")
scar<- readRDS("Scar_CH3_irsf_postfire_1.rds")
yzma<- readRDS("Yzma_GVR_irsf_postfire_1.rds")

fox<- list(aerys, 
           cruella, 
           maleficent,
           ursula,
           scar,
           yzma)

fox_mean<- mean(fox)

summary(fox_mean)

##### 2-months Post-FIRE #####

### CATS ####
setwd("C:/PhD Back Up/Chapter_3/Data/IRSF_models/Post_fire_2/Cat")

gaston1<- readRDS("Gaston_GVR_irsf_postfire_2.rds")
gaston2<- readRDS("Gaston_RR_irsf_postfire_2.rds")
jaffar1<- readRDS("Jaffar_EG_irsf_postfire_2.rds")
jaffar2<- readRDS("Jaffar_HG_irsf_postfire_2.rds")
aegon<- readRDS("Aegon_CP_irsf_postfire_2.rds")

cats<- list(gaston1, 
            gaston2, 
            jaffar1, 
            jaffar2,
            aegon)

cat_mean<- mean(cats)

summary(cat_mean)

### FOX ####

setwd("C:/PhD Back Up/Chapter_3/Data/IRSF_models/Post_fire_2/Fox")

aerys<- readRDS("Aerys_CH5_irsf_postfire_2.rds")
cruella<- readRDS("Cruella_CH2_irsf_postfire_2.rds")
maleficent<- readRDS("Maleficent_GVR_irsf_postfire_2.rds")
ursula<- readRDS("Ursula_GVR_irsf_postfire_2.rds")
scar<- readRDS("Scar_CH3_irsf_postfire_2.rds")
yzma<- readRDS("Yzma_GVR_irsf_postfire_2.rds")

fox<- list(aerys, 
           cruella, 
           maleficent,
           ursula,
           scar,
           yzma)

fox_mean<- mean(fox)

summary(fox_mean)

##### 3-months Post-FIRE #####

### CATS ####

setwd("C:/PhD Back Up/Chapter_3/Data/IRSF_models/Post_fire_3/Cat")

gaston1<- readRDS("Gaston_GVR_irsf_postfire_3.rds")
jaffar1<- readRDS("Jaffar_EG_irsf_postfire_3.rds")
jaffar2<- readRDS("Jaffar_HG_irsf_postfire_3.rds")
aegon<- readRDS("Aegon_CP_irsf_postfire_3.rds")

cats<- list(gaston1, 
            jaffar1, 
            jaffar2,
            aegon)

cat_mean<- mean(cats)

summary(cat_mean)

### FOX ####

setwd("C:/PhD Back Up/Chapter_3/Data/IRSF_models/Post_fire_3/Fox")

aerys<- readRDS("Aerys_CH5_irsf_postfire_3.rds")
maleficent<- readRDS("Maleficent_GVR_irsf_postfire_3.rds")
ursula<- readRDS("Ursula_GVR_irsf_postfire_3.rds")
yzma<- readRDS("Yzma_GVR_irsf_postfire_3.rds")

fox<- list(aerys, 
           maleficent,
           ursula,
           yzma)

fox_mean<- mean(fox)

summary(fox_mean)

##### 4-months Post-FIRE #####

### CATS ####

setwd("C:/PhD Back Up/Chapter_3/Data/IRSF_models/Post_fire_4/Cat")

gaston1<- readRDS("Gaston_GVR_irsf_postfire_4.rds")
jaffar1<- readRDS("Jaffar_EG_irsf_postfire_4.rds")
jaffar2<- readRDS("Jaffar_HG_irsf_postfire_4.rds")
aegon<- readRDS("Aegon_CP_irsf_postfire_4.rds")

cats<- list(gaston1, 
            jaffar1, 
            jaffar2,
            aegon)

cat_mean<- mean(cats)

summary(cat_mean)

### FOX ####

setwd("C:/PhD Back Up/Chapter_3/Data/IRSF_models/Post_fire_4/Fox")

aerys<- readRDS("Aerys_CH5_irsf_postfire_4.rds")
maleficent<- readRDS("Maleficent_GVR_irsf_postfire_4.rds")
ursula<- readRDS("Ursula_GVR_irsf_postfire_4.rds")
yzma<- readRDS("Yzma_GVR_irsf_postfire_4.rds")

fox<- list(aerys, 
           maleficent,
           ursula,
           yzma)

fox_mean<- mean(fox)

summary(fox_mean)

