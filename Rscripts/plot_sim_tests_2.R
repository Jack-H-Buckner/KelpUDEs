library(dplyr)
library(reshape2)
library(ggplot2)


dat_model_1 <- read.csv("simulation_tests/results/simulation_diagnostics_model_1.csv")
dat_model_2 <- read.csv("simulation_tests/results/simulation_diagnostics_model_2.csv")
dat_model_3 <- read.csv("simulation_tests/results/simulation_diagnostics_model_3.csv")
dat_model_4 <- read.csv("simulation_tests/results/simulation_diagnostics_model_4.csv")


dat_model_1$model <- "model 1"
dat_model_2$model <- "model 2"
dat_model_3$model <- "model 3"
dat_model_4$model <- "model 4"

dat <- rbind(dat_model_1,dat_model_2,dat_model_3,dat_model_4)


ggplot(dat %>% filter(tipping_flag == "tipping"),
       aes(x=as.factor(fe),y = high_cor))+
  geom_boxplot()+theme_classic()+
  facet_wrap(~model,ncol=1)+
  geom_abline(aes(slope=0,intercept=0))

library(randomForest)

rf <- randomForest(data=dat %>% filter(tipping_flag == "tipping",
                                       !(is.na(high_cor))), 
             high_cor ~alpha_epsilon+alpha_c+fe+model,importance=TRUE)
varImpPlot(rf,type=1)


rf <- randomForest(data=dat %>% filter(tipping_flag == "tipping",
                                       !(is.na(low_cor))), 
                   low_cor ~alpha_epsilon+alpha_c+fe+model,importance=TRUE)
varImpPlot(rf,type=1)



rf <- randomForest(data=dat %>% filter(tipping_flag == "tipping",
                                       !(is.na(tip_all_high))), 
                   tip_all_high ~alpha_epsilon+alpha_c+fe+model,importance=TRUE)
varImpPlot(rf,type=1)

rf <- randomForest(data=dat %>% filter(tipping_flag == "tipping",
                                       !(is.na(tip_all_low))), 
                   tip_all_low ~alpha_epsilon+alpha_c+fe+model,importance=TRUE)
varImpPlot(rf,type=1)



ggplot(dat %>% filter(tipping_flag == "tipping"),
       aes(x=as.factor(fe),y = tip_all_high))+
  geom_boxplot()+theme_classic()+
  facet_wrap(~model,ncol=1,scales="free_y")+
  geom_abline(aes(slope=0,intercept=0))



ggplot(dat %>% filter(tipping_flag == "tipping"),
       aes(x=as.factor(fe),y = tip_all_low))+
  geom_boxplot()+theme_classic()+
  facet_wrap(~model,ncol=1,scales="free_y")+
  geom_abline(aes(slope=0,intercept=0))



ggplot(dat_model_1 %>% filter(tipping_flag == "tipping"), 
       aes(x=as.factor(fe),y = tip_all_high))+
  geom_boxplot()+theme_classic()

ggplot(dat_model_1 %>% filter(tipping_flag == "tipping"), 
       aes(x=as.factor(fe),y = tip_all_low))+
  geom_boxplot()+theme_classic()


