# 1. Gerekli k??t??phaneler
library(ggplot2)
library(ggrepel)

# 2. S??tun isimlerini netle??tirelim
colnames(goc) <- c("Yil", "Sehir", "Gelen", "Giden")

# 3. SADECE DE??ER SAYILARININ OLDU??U GRAF??K
ggplot(goc, aes(x = Gelen, y = Giden, color = as.factor(Yil), shape = Sehir)) +
  # Noktalar (??ehirlere g??re semboller: ????gen, Kare, Yuvarlak)
  geom_point(size = 4, alpha = 0.8) +
  
  # SADECE SAYI ET??KETLER?? 
  geom_text_repel(aes(label = Gelen), 
                  size = 3.5, 
                  fontface = "bold",
                  box.padding = 0.5,
                  point.padding = 0.3,
                  max.overlaps = Inf) +
  
  # G??rsel Ayarlar
  theme_light() +
  labs(title = "??ehir ve Y??l Bazl?? G???? Verileri Analizi",
       x = "Toplam Gelen",
       y = "Toplam Giden",
       color = "Y??llar",
       shape = "??ehirler") +
  
  # Say?? format??n?? d??zelt 
  scale_x_continuous(labels = scales::comma) +
  scale_y_continuous(labels = scales::comma) +
  
  # Estetik Dokunu??lar
  theme(legend.position = "right",
        panel.grid.major = element_line(color = "gray90"),
        plot.title = element_text(face = "bold", size = 14))

