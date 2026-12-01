# Run occupancy models (single season) in unmarked, plot cumulative detection probabilities
# Mark Le Pla

library(dplyr)
library(camtrapR)
library(unmarked)
library(dplyr)
library(ggplot2)
library(lunar)
library(raster)
library(corrplot)
library(ubms)
library(terra)
library(rphylopic)

options(scipen=999)


##### LOAD RECORD AND CAMERA DATA

#### PRE-FIRE #########

setwd("C:/PhD Back Up/R_Analysis/WOI_Cams")

## Load records 
camdata <- read.csv("Camdata_total_prefire_metadata.csv")
records <- read.csv("Camdata_total_prefire.csv")

# exclude stations left out for less than 10 days
camdata_before <- camdata %>% filter(Survey_days >= 10)


# build a camera operation matrix using camtrapR
camop_before <- cameraOperation(CTtable = camdata_before, 
                                stationCol = "Station", 
                                setupCol = "Deployed", 
                                retrievalCol = "Retrieved",
                                occasionStartTime = 12,
                                #sessionCol = "Fire",
                                writecsv = FALSE, 
                                hasProblems = FALSE, 
                                dateFormat = "%d/%m/%Y")


# build unmarked detection histories (using camtrapR)
dethist_fox_before <- as.data.frame(detectionHistory(
  recordTable = records, 
  camOp = camop_before, 
  stationCol = "Station", 
  speciesCol = "Species", 
  recordDateTimeCol = "DateTimeOriginal", 
  recordDateTimeFormat = "%d/%m/%Y %H:%M", 
  species = "Fox", 
  occasionLength = 3, 
  minActiveDaysPerOccasion = 1, 
  day1 = "station",
  maxNumberDays = 30,
  datesAsOccasionNames = FALSE, 
  includeEffort = FALSE, 
  scaleEffort = FALSE, 
  timeZone = "Australia/Sydney", 
  writecsv = TRUE, 
  outDir = "C:/PhD Back Up/R_Analysis/WOI_Cams"))

##### LOAD RECORD AND CAMERA DATA

###### POST-FIRE #########

setwd("C:/PhD Back Up/R_Analysis/WOI_Cams")

## Load records 
camdata <- read.csv("Camdata_total_postfire_metadata.csv")
records <- read.csv("Camdata_total_postfire.csv")

# exclude stations left out for less than 10 days
camdata_after <- camdata %>% filter(Survey_days >= 10)


# build a camera operation matrix using camtrapR
camop_after <- cameraOperation(CTtable = camdata_after, 
                               stationCol = "Station", 
                               setupCol = "Deployed", 
                               retrievalCol = "Retrieved",
                               occasionStartTime = 12,
                               #sessionCol = "Fire",
                               writecsv = FALSE, 
                               hasProblems = FALSE, 
                               dateFormat = "%d/%m/%Y")


# build unmarked detection histories (using camtrapR)
dethist_fox_after <- as.data.frame(detectionHistory(
  recordTable = records, 
  camOp = camop_after, 
  stationCol = "Station", 
  speciesCol = "Species", 
  recordDateTimeCol = "DateTimeOriginal", 
  recordDateTimeFormat = "%d/%m/%Y %H:%M", 
  species = "Fox", 
  occasionLength = 3, 
  minActiveDaysPerOccasion = 1, 
  day1 = "station",
  maxNumberDays = 30,
  datesAsOccasionNames = FALSE, 
  includeEffort = FALSE, 
  scaleEffort = FALSE, 
  timeZone = "Australia/Sydney", 
  writecsv = TRUE, 
  outDir = "C:/PhD Back Up/R_Analysis/WOI_Cams"))

##### COMBINE INTO ONE DATAFRAME ####

test<- bind_rows(dethist_fox_before, dethist_fox_after)

test$site <- factor(rep(1:nrow(camdata), 2))
head(test)

##### COMBINE INTO ONE DATAFRAME ####

#### Records ####

test<- bind_rows(dethist_fox_before, dethist_fox_after)

test$site <- factor(rep(1:nrow(camdata), 2))
head(test)

#### Camera metadata ####

camdata<- rbind(camdata_before, camdata_after)

camdata$site<- test$site

#################

camdata$Fire<- factor(camdata$Fire, levels = c("Pre_fire", "Post_fire"))
camdata$Burn_det<- factor(camdata$Burn_det, levels = c(1,2))

########### CREATE UNMARKED DATAFRAME #####################

setwd("C:/PhD Back Up/R_Analysis/WOI_Cams")

umf <- unmarkedFrameOccu(y= test[,1:10],
                         siteCovs = camdata)

umf@siteCovs[["Burn_det"]]<- as.factor(umf@siteCovs[["Burn_det"]])
umf@siteCovs[["Burn_2"]]<- factor(umf@siteCovs[["Burn_2"]], levels = c("Unburnt", "Unburnt_edge", "Burnt"))
umf@siteCovs[["Fire"]]<- factor(umf@siteCovs[["Fire"]], levels = c("Pre_fire", "Post_fire"))

##### DESCRIPTIVE FIGURES ########

setwd("C:/PhD Back Up/R_Analysis/WOI_Cams")

uuid <- get_uuid(name = "Vulpes vulpes", n = 1)
img <- get_phylopic(uuid = uuid)

# Extract the detection matrix
y <- getY(umf)  # rows = sites, columns = occasions

sitecovs <- siteCovs(umf)
sitecovs$n_detections <- rowSums(y, na.rm = TRUE)
sitecovs$ever_detected <- rowSums(y, na.rm = TRUE) > 0

sitecovs %>%
  group_by(Block, Fire) %>%
  summarise(
    cameras_deployed = n(),
    cameras_detected = sum(ever_detected, na.rm = TRUE),
    prop_detected = cameras_detected / cameras_deployed,
    .groups = "drop"
  ) %>%
  mutate(
    Fire = factor(Fire, levels = c("Pre_fire", "Post_fire")),
    prop_detected = round(prop_detected, 2)
  ) %>%
  arrange(Block, Fire)

### FIGURE ####

fox_naive_plot<- sitecovs %>%
  group_by(Block, Fire) %>%
  summarise(det_rate = mean(ever_detected, na.rm = TRUE),
            .groups = "drop") %>%
  mutate(Fire = factor(Fire, levels = c("Pre_fire", "Post_fire"))) %>%
  ggplot(aes(x = Block, y = det_rate, fill = Fire)) +
  geom_col(position = "dodge") +
  add_phylopic(img = img, x = 2.3, y = 0.25, ysize = 0.05) +
  scale_y_continuous(labels = scales::percent_format()) +
  scale_fill_manual(values = c("Pre_fire" = "#0072B2", "Post_fire" = "#E69F00"),
                    labels = c("Pre-fire", "Post-fire")) +
  labs(x = "Block", y = "Proportion of sites with ≥1 detection", fill = NULL) +
  theme_classic()  +
  theme(
    legend.position = c(0.4, 0.7),  # as proportion of plot area (0-1)
    legend.justification = c(0.5, 0.5), 
    axis.text.x = element_text(size = 16),  # Change x-axis tick labels size
    legend.text = element_text(size = 16), # Change legend text size
    axis.text.y = element_text(size = 16),
    legend.title = element_text(size = 16), 
    axis.title.x = element_blank(),
    axis.title.y = element_text(size = 16))

plot(fox_naive_plot)

############## CREATE MODEL STRUCTURES #############

######### Before After ########################

time<- stan_occu(~Burn_det ~ Fire  + (1|site) + (1|Block) + (1|Year), data = umf, chains = 4, iter = 5000, cores = 4)
time2<- stan_occu(~Burn_det ~ Fire  + (1|site) + (1|Block), data = umf, chains = 4, iter = 5000, cores = 4)
time3<- stan_occu(~Burn_det ~ Fire  + (1|site) + (1|Year), data = umf, chains = 4, iter = 5000, cores = 4)
time4<- stan_occu(~Burn_det ~ Fire  + (1|site), data = umf, chains = 4, iter = 5000, cores = 4)
time5<- stan_occu(~Burn_det ~ Fire  + (1|Block) + (1|Year), data = umf, chains = 4, iter = 5000, cores = 4)
time6<- stan_occu(~Burn_det ~ Fire  + (1|Block), data = umf, chains = 4, iter = 5000, cores = 4)
time7<- stan_occu(~Burn_det ~ Fire  + (1|Year), data = umf, chains = 4, iter = 5000, cores = 4)

saveRDS(time, "time_fox.rds")
saveRDS(time2, "time_fox2.rds")
saveRDS(time3, "time_fox3.rds")
saveRDS(time4, "time_fox4.rds")
saveRDS(time5, "time_fox5.rds")
saveRDS(time6, "time_fox6.rds")
saveRDS(time7, "time_fox7.rds")

time_fox<- readRDS("time_fox.rds")
time_fox2<- readRDS("time_fox2.rds")
time_fox3<- readRDS("time_fox3.rds")
time_fox4<- readRDS("time_fox4.rds")
time_fox5<- readRDS("time_fox5.rds")
time_fox6<- readRDS("time_fox6.rds")
time_fox7<- readRDS("time_fox7.rds")

#### Intra-block #####

burn_time_int<- stan_occu(~Burn_det ~ Fire * Burn_2 + (1|site) + (1|Year) + (1|Block), data = umf, chains = 4, iter = 5000, cores = 4)
burn_time_int2<- stan_occu(~Burn_det ~ Fire * Burn_2 + (1|site) + (1|Block), data = umf, chains = 4, iter = 5000, cores = 4)
burn_time_int3<- stan_occu(~Burn_det ~ Fire * Burn_2 + (1|site) + (1|Year), data = umf, chains = 4, iter = 5000, cores = 4)
burn_time_int4<- stan_occu(~Burn_det ~ Fire * Burn_2 + (1|site), data = umf, chains = 4, iter = 5000, cores = 4)
burn_time_int5<- stan_occu(~Burn_det ~ Fire * Burn_2 + (1|Year) + (1|Block), data = umf, chains = 4, iter = 5000, cores = 4)
burn_time_int6<- stan_occu(~Burn_det ~ Fire * Burn_2 + (1|Block), data = umf, chains = 4, iter = 5000, cores = 4)
burn_time_int7<- stan_occu(~Burn_det ~ Fire * Burn_2 + (1|Year), data = umf, chains = 4, iter = 5000, cores = 4)

saveRDS(burn_time_int, "burn_time_int_fox.rds")
saveRDS(burn_time_int2, "burn_time_int_fox2.rds")
saveRDS(burn_time_int3, "burn_time_int_fox3.rds")
saveRDS(burn_time_int4, "burn_time_int_fox4.rds")
saveRDS(burn_time_int5, "burn_time_int_fox5.rds")
saveRDS(burn_time_int6, "burn_time_int_fox6.rds")
saveRDS(burn_time_int7, "burn_time_int_fox7.rds")

burn_time_int<- readRDS("burn_time_int_fox.rds")
burn_time_int2<- readRDS("burn_time_int_fox2.rds")
burn_time_int3<- readRDS("burn_time_int_fox3.rds")
burn_time_int4<- readRDS("burn_time_int_fox4.rds")
burn_time_int5<- readRDS("burn_time_int_fox5.rds")
burn_time_int6<- readRDS("burn_time_int_fox6.rds")
burn_time_int7<- readRDS("burn_time_int_fox7.rds")

### GOODNESS OF FIT ###

### BA MODEL ###

fit_top_gof <- gof(time_fox6, draws=1000, quiet=TRUE)

plot(fit_top_gof)

plot_residuals(time_fox6, submodel="state")

### Intra-burn Model ####

fit_top_gof <- gof(burn_time_int6, draws=1000, quiet=TRUE)

plot(fit_top_gof)

plot_residuals(burn_time_int6, submodel="state")

############ PREDICTIONS #############

######## Unburnt vs Burnt Detectability Plot #####

df <- data.frame(Fire = factor(c("Pre_fire", "Post_fire"), levels = c("Pre_fire", "Post_fire")),
                 Burn_det = factor(c(1,2), levels = c(1,2)))

test<- ubms::predict(time_fox, "det", newdata = df, re.form = "NA", level = 0.95)

colnames(test) <- c("predicted", "sd", "lwr", "upr")

test<- cbind(df, test)

fox_ba_det_plot <- ggplot(test, aes(Fire, predicted)) +
  geom_point(position = position_dodge(width = 0.4), size = 3, show.legend = FALSE) +
  geom_errorbar(aes(x = Fire, ymin = lwr, ymax = upr), 
                position = position_dodge(width = 0.4), width = 0.1, show.legend = FALSE) + 
  geom_line(position = position_dodge(width = 0.4), show.legend = FALSE) +
  scale_y_continuous(limits = c(0, 0.2)) +
  scale_x_discrete(labels = c("Pre_fire" = "Unburnt", "Post_fire" = "Burnt")) +  
  add_phylopic(img = img, x = 2.4, y = 0.15, ysize = 0.02) +
  xlab("Time") +  
  ylab("Detection Probability") +
  theme_classic() +
  theme(axis.text.x = element_text(size = 16),  # Change x-axis tick labels size
        legend.text = element_text(size = 16), # Change legend text size
        axis.text.y = element_text(size = 16),
        legend.title = element_text(size = 16), 
        axis.title.x = element_blank(),
        axis.title.y = element_text(size = 16))  

fox_ba_det_plot


# Set the daily detection probabilities and CI bounds
daily_prob <- 0.02
lower_ci <- 0.01
upper_ci <- 0.03

# Define the number of days over which to calculate cumulative detection probability
days <- 1:35  # Example: 30 days

# Calculate cumulative detection probabilities for each day
cumulative_prob <- 1 - (1 - daily_prob)^days
cumulative_lower_ci <- 1 - (1 - lower_ci)^days
cumulative_upper_ci <- 1 - (1 - upper_ci)^days

# Create the plot
library(ggplot2)
ggplot(data = data.frame(days, cumulative_prob, cumulative_lower_ci, cumulative_upper_ci)) +
  geom_line(aes(x = days, y = cumulative_prob), color = "blue", size = 1.2) +
  geom_ribbon(aes(x = days, ymin = cumulative_lower_ci, ymax = cumulative_upper_ci), alpha = 0.2, fill = "blue") +
  labs(title = "Cumulative Detection Probability with Confidence Intervals",
       x = "Weeks",
       y = "Cumulative Detection Probability") +
  theme_classic() +
  geom_hline(yintercept = 0.80, linetype = "dashed") +
  scale_y_continuous(limits = c(0,1)) +
  theme(panel.grid.major = element_blank(), panel.grid.minor = element_blank())

######### POSTERIOR DISTRIBUTIONS ###############

##### Latent occupancy ######

zpost <- posterior_predict(time_fox6, "z", draws=1000)

group1 <- rowMeans(zpost[,1:257], na.rm=TRUE)
group2 <- rowMeans(zpost[,258:514], na.rm=TRUE)

plot_dat <- rbind(data.frame(group="Before Fire", occ=mean(group1),
                             lower=quantile(group1, 0.025),
                             upper=quantile(group1, 0.975)),
                  data.frame(group="After Fire", occ=mean(group2),
                             lower=quantile(group2, 0.025),
                             upper=quantile(group2, 0.975)))

plot_dat$group<- factor(plot_dat$group, levels = c("Before Fire", "After Fire"))

fox_ba_plot_posterior<- ggplot(plot_dat, aes(group, occ)) +
  geom_point(position = position_dodge(width = 0.4), size = 3, show.legend = FALSE) +
  geom_errorbar(aes(x = group, ymin = lower, ymax = upper), 
                position = position_dodge(width = 0.4), width = 0.05, show.legend = FALSE) + 
  geom_line(position = position_dodge(width = 0.4), show.legend = FALSE) +
  scale_y_continuous(limits = c(0, 0.75)) +
  add_phylopic(img = img, x = 2.3, y = 0.6, ysize = 0.07) +
  xlab("Time") +  
  ylab("Occupancy Probability") +
  theme_classic() +
  theme(axis.text.x = element_text(size = 16),  # Change x-axis tick labels size
        legend.text = element_text(size = 16), # Change legend text size
        axis.text.y = element_text(size = 16),
        legend.title = element_text(size = 16), 
        axis.title.x = element_blank(),
        axis.title.y = element_text(size = 16)) +
  geom_text(aes(x = 1.5, y = 0.65, label = "A"), 
            size = 8, fontface = "bold", hjust = 0, vjust = 1)

fox_ba_plot_posterior


##### Latent occupancy ######

zpost <- posterior_predict(burn_time_int6, "z", draws=1000)

camdata$index <- (rep(1:nrow(camdata)))

#### Burnt cameras posterior predictions of latent occupancy state ####

burnt<- camdata %>% filter(Burn_2 == "Burnt")
burnt$site<- as.numeric(burnt$site)

burnt_pre<- burnt %>% filter(Fire == "Pre_fire")
burnt_post<- burnt %>% filter(Fire == "Post_fire")

burnt_pre_rows<- c(burnt_pre$index)
burnt_post_rows<- c(burnt_post$index)

burnt_pre <- rowMeans(zpost[, burnt_pre_rows], na.rm = TRUE)
burnt_post <- rowMeans(zpost[, burnt_post_rows], na.rm = TRUE)

burnt_dat <- rbind(data.frame(group="Before Fire", occ=mean(burnt_pre),
                              lower=quantile(burnt_pre, 0.025),
                              upper=quantile(burnt_pre, 0.975)),
                   data.frame(group="After Fire", occ=mean(burnt_post),
                              lower=quantile(burnt_post, 0.025),
                              upper=quantile(burnt_post, 0.975)))

#### Unburnt Edge cameras posterior predictions of latent occupancy state ####

edge<- camdata %>% filter(Burn_2 == "Unburnt_edge")
edge$site<- as.numeric(edge$site)

edge_pre<- edge %>% filter(Fire == "Pre_fire")
edge_post<- edge %>% filter(Fire == "Post_fire")

edge_pre_rows<- c(edge_pre$index)
edge_post_rows<- c(edge_post$index)

edge_pre <- rowMeans(zpost[, edge_pre_rows], na.rm = TRUE)
edge_post <- rowMeans(zpost[, edge_post_rows], na.rm = TRUE)

edge_dat <- rbind(data.frame(group="Before Fire", occ=mean(edge_pre),
                             lower=quantile(edge_pre, 0.025),
                             upper=quantile(edge_pre, 0.975)),
                  data.frame(group="After Fire", occ=mean(edge_post),
                             lower=quantile(edge_post, 0.025),
                             upper=quantile(edge_post, 0.975)))

#### Unburnt Edge cameras posterior predictions of latent occupancy state ####

unburnt<- camdata %>% filter(Burn_2 == "Unburnt")
unburnt$site<- as.numeric(unburnt$site)

unburnt_pre<- unburnt %>% filter(Fire == "Pre_fire")
unburnt_post<- unburnt %>% filter(Fire == "Post_fire")

unburnt_pre_rows<- c(unburnt_pre$index)
unburnt_post_rows<- c(unburnt_post$index)

unburnt_pre <- rowMeans(zpost[, unburnt_pre_rows], na.rm = TRUE)
unburnt_post <- rowMeans(zpost[, unburnt_post_rows], na.rm = TRUE)

unburnt_dat <- rbind(data.frame(group="Before Fire", occ=mean(unburnt_pre),
                                lower=quantile(unburnt_pre, 0.025),
                                upper=quantile(unburnt_pre, 0.975)),
                     data.frame(group="After Fire", occ=mean(unburnt_post),
                                lower=quantile(unburnt_post, 0.025),
                                upper=quantile(unburnt_post, 0.975)))

plot_dat<- rbind(burnt_dat, edge_dat, unburnt_dat)

plot_dat$status<- c("Burnt", "Burnt", "Unburnt Edge", "Unburnt Edge", "Unburnt", "Unburnt")
plot_dat$status<- factor(plot_dat$status, levels = c("Unburnt", "Unburnt Edge", "Burnt"))

plot_dat$group<- factor(plot_dat$group, levels = c("Before Fire", "After Fire"))

fox_plot <- ggplot(plot_dat, aes(group, occ, shape = status, group = status)) +
  geom_point(position = position_dodge(width = 0.4), size = 3, show.legend = FALSE) +
  geom_errorbar(aes(x = group, ymin = lower, ymax = upper, linetype = status), 
                position = position_dodge(width = 0.4), width = 0.1, show.legend = FALSE) + 
  geom_line(aes(linetype = status), position = position_dodge(width = 0.4), show.legend = FALSE) +
  scale_linetype_manual(values = c("Unburnt" = "dashed", "Unburnt Edge" = "dotdash", "Burnt" = "solid")) + 
  scale_shape_manual(values = c("Unburnt" = 2, "Unburnt Edge" = 1, "Burnt" = 17)) +
  scale_y_continuous(limits = c(0, 0.75)) +
  scale_x_discrete(labels = c("Pre_fire" = "Before Fire", "Post_fire" = "After Fire")) +  
  add_phylopic(img = img, x = 2.3, y = 0.6, ysize = 0.07) +
  xlab("Time") +  
  ylab("Occupancy Probability") +
  theme_classic() +
  labs(shape = "Camera Status", linetype = "Camera Status") +
  theme(axis.text.x = element_text(size = 16),  # Change x-axis tick labels size
        legend.text = element_text(size = 16), # Change legend text size
        axis.text.y = element_text(size = 16),
        legend.title = element_text(size = 16), 
        axis.title.x = element_blank(),
        axis.title.y = element_text(size = 16)) +
  geom_text(aes(x = 1.5, y = 0.65, label = "C"), 
            size = 8, fontface = "bold", hjust = 0, vjust = 1)

fox_plot



