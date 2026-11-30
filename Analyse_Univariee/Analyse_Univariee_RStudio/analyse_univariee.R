# Analyse univariee du projet Maroc. Ouvrir Analyse_Univariee.Rproj puis Source.
# Aucune extension R requise : uniquement les bibliotheques standard.
options(encoding = 'UTF-8')
d <- read.csv('dataset_feux_meteo_prepare.csv', fileEncoding='UTF-8-BOM', check.names=FALSE)
stopifnot(nrow(d)==22788, ncol(d)==17, !anyNA(d))
dir.create('resultats',showWarnings=FALSE)
dir.create('graphiques',showWarnings=FALSE)
nums <- c('id_observation','lat_c','lon_c','jour_annee','temperature_2m_max','precipitation_sum','wind_speed_10m_max','humidite_moy','lat_grille','lon_grille','distance_grille_km')
cats <- c('feu','mois','origine_meteo','statut_geo')
titles <- c(id_observation='Identifiant',lat_c='Latitude des observations',lon_c='Longitude des observations',jour_annee="Jour de l'annee",temperature_2m_max='Temperature maximale',precipitation_sum='Precipitations',wind_speed_10m_max='Vent maximal',humidite_moy='Humidite moyenne',lat_grille='Latitude de grille',lon_grille='Longitude de grille',distance_grille_km='Distance a la grille',feu='Presence de feu',mois='Mois',origine_meteo='Origine de la meteo',statut_geo='Statut geographique',date='Date meteo',acq_date="Date d'observation")
units <- c(id_observation='Identifiant',lat_c='Latitude (degres)',lon_c='Longitude (degres)',jour_annee="Jour de l'annee",temperature_2m_max='Temperature (degres C)',precipitation_sum='Precipitations (mm)',wind_speed_10m_max='Vent (km/h)',humidite_moy='Humidite (%)',lat_grille='Latitude (degres)',lon_grille='Longitude (degres)',distance_grille_km='Distance (km)')
stat <- function(x) {
 n<-length(x);q<-quantile(x,c(.25,.5,.75),type=7);iq<-q[3]-q[1];freq<-table(x);m<-names(freq)[freq==max(freq)]
 data.frame(n=n,moyenne=mean(x),mediane=median(x),variance=var(x),ecart_type=sd(x),minimum=min(x),q1=q[1],q3=q[3],maximum=max(x),etendue=diff(range(x)),iqr=iq,asymetrie=n/((n-1)*(n-2))*sum(((x-mean(x))/sd(x))^3),hors_tukey=sum(x<q[1]-1.5*iq|x>q[3]+1.5*iq),modes=paste(head(m,3),collapse=' ; '),nombre_modes=length(m),row.names=NULL)
}
res<-do.call(rbind,lapply(nums,function(v)cbind(variable=v,stat(d[[v]]))))
write.csv(res,'resultats/statistiques_numeriques_R.csv',row.names=FALSE,fileEncoding='UTF-8')
write.csv(data.frame(variable=names(d),effectif=sapply(d,length),manquantes=sapply(d,function(x)sum(is.na(x))),distinctes=sapply(d,function(x)length(unique(x)))),'resultats/inventaire_R.csv',row.names=FALSE)
for(v in nums){
 x<-d[[v]];br<-seq(min(x),max(x),length.out=21)
 png(paste0('graphiques/',v,'.png'),width=1500,height=1000,res=150)
 par(mfrow=c(2,1),mar=c(4,4,3,1),mgp=c(2.3,.7,0),col.axis='black',col.lab='black')
 hist(x,breaks=br,right=FALSE,include.lowest=TRUE,col='#2474B5',border='white',main=titles[v],xlab=units[v],ylab="Nombre d'observations")
 # Quantiles type 7 pour coherer exactement avec les tableaux et la regle de Tukey.
 q<-quantile(x,c(.25,.5,.75),type=7);iq<-q[3]-q[1];inside<-x[x>=q[1]-1.5*iq & x<=q[3]+1.5*iq]
 bxp(list(stats=matrix(c(min(inside),q,max(inside)),ncol=1),n=length(x),conf=matrix(c(NA,NA),ncol=1),out=x[x<min(inside)|x>max(inside)],group=rep(1,sum(x<min(inside)|x>max(inside))),names=''),horizontal=TRUE,boxfill='#D9EAFA',border='#2474B5',main='Boite a moustaches (quartiles type 7)',xlab=units[v],outline=TRUE)
 dev.off()
}
for(v in c(cats,'date','acq_date')){
 x<-d[[v]]
 if(v %in% c('date','acq_date')) x<-format(as.Date(x),'%Y')
 if(v=='feu')x<-factor(x,levels=c(0,1),labels=c('Sans feu (0)','Avec feu (1)'))
 if(v=='mois')x<-factor(x,levels=1:12)
 if(v=='origine_meteo')x<-ifelse(x=='recuperee_open_meteo','Recuperee','Initiale')
 if(v=='statut_geo')x<-ifelse(x=='centre_dans_contour','Dans le contour','Bordure a verifier')
 tab<-table(x);f<-data.frame(modalite=names(tab),effectif=as.integer(tab),frequence=as.numeric(prop.table(tab)))
 write.csv(f,paste0('resultats/',v,'_frequences_R.csv'),row.names=FALSE,fileEncoding='UTF-8')
 png(paste0('graphiques/',v,'.png'),width=1500,height=900,res=150)
 par(mar=c(4,5,3,1),mgp=c(2.8,.7,0))
 bp<-barplot(tab,col='#2474B5',border=NA,main=titles[v],ylab="Nombre d'observations",xlab=if(v %in% c('date','acq_date')) 'Annee' else 'Modalite',ylim=c(0,max(tab)*1.15))
 if(length(tab)<=3)text(bp,tab,labels=format(as.integer(tab),big.mark=' '),pos=3,cex=.9)
 dev.off()
}
# Transformations descriptives d'exemple : ne pas reutiliser leurs parametres
# sur tout le dataset lors d'une evaluation ML ; ajuster sur l'entrainement seul.
exemples<-data.frame(id_observation=d$id_observation,temperature_z=as.numeric(scale(d$temperature_2m_max)),pluie_log1p=log1p(d$precipitation_sum),humidite_proportion=d$humidite_moy/100,mois_sin=sin(2*pi*(d$mois-1)/12),mois_cos=cos(2*pi*(d$mois-1)/12))
write.csv(exemples,'resultats/transformations_exemples_R.csv',row.names=FALSE)
stopifnot(abs(mean(exemples$temperature_z))<1e-10,abs(sd(exemples$temperature_z)-1)<1e-10,all(exemples$humidite_proportion>=0 & exemples$humidite_proportion<=1))
writeLines(capture.output(sessionInfo()),'resultats/sessionInfo.txt')
print(res[res$variable=='temperature_2m_max',]);print(table(d$feu));cat('17 variables analysees. Graphiques et statistiques sauvegardes.\n')
