# Run from the repository root. Base R only.
p <- read.csv("data/datos_plantulas.csv")
d <- read.csv("data/germinacion_cajas.csv")
s <- read.csv("data/germinacion_semillas.csv")
stopifnot(nrow(p)==123, nrow(d)==15, nrow(s)==150, !anyDuplicated(d$Caja))
for (i in seq_len(nrow(d))) {
  id <- d$Caja[i]
  stopifnot(sum(s$Caja==id)==10, sum(s$Germino[s$Caja==id])==d$Germinadas[i],
            sum(p$Caja==id)==d$Germinadas[i])
}
means <- aggregate(cbind(Raiz,Hipocotilo) ~ Caja, p, mean)
x <- merge(d,means,by="Caja")
dir.create("results",showWarnings=FALSE)
write.csv(x,"results/dish_means.csv",row.names=FALSE)
print(aggregate(cbind(Raiz,Hipocotilo) ~ Concentracion,p,mean))
for (v in c("Pct_germinacion","Raiz","Hipocotilo")) {
  cat(v,"\n")
  print(kruskal.test(x[[v]],factor(x$Concentracion)))
}
pdf("results/dishes.pdf",width=9,height=4)
par(mfrow=c(1,2))
for (v in c("Raiz","Hipocotilo")) {
  stripchart(x[[v]] ~ factor(x$Concentracion), vertical=TRUE, method="stack",
             pch=19,col="#007568",xlab="Extract (%)",ylab="Dish mean (cm)",main=v)
}
dev.off()
