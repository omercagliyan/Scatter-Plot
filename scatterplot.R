# 1. Gerekli kütüphane
library(ggplot2)

# 2. Sütun isimleri
colnames(goc) <- c("Yil", "Sehir", "Gelen", "Giden")

# 3. SAYISIZ VE SADE SAÇILIM GRAFİĞİ (SCATTER PLOT)
ggplot(goc, aes(x = Gelen, y = Giden, color = as.factor(Yil), shape = Sehir)) +
  # Noktalar (Şehirlere göre semboller: Üçgen, Kare, Yuvarlak)
  geom_point(size = 4, alpha = 0.8) +
  
  # Görsel Ayarlar (Temiz arka plan ve ızgara çizgileri)
  theme_light() +
  
  # Başlıklar ve Eksen İsimleri
  labs(title = "Şehir ve Yıl Bazlı Göç Dağılımı",
       subtitle = "Toplam Gelen vs Toplam Giden Analizi",
       x = "Toplam Gelen",
       y = "Toplam Giden",
       color = "Yıllar",
       shape = "Şehirler") +
  
  # Sayı formatını (binlik ayırıcı)
  scale_x_continuous(labels = scales::comma) +
  scale_y_continuous(labels = scales::comma) +
  
  # Estetik detaylar
  theme(legend.position = "right",
        panel.grid.major = element_line(color = "gray92"),
        plot.title = element_text(face = "bold", size = 14))
