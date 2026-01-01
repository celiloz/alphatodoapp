# AlphaTodoApp

AlphaTodoApp, SwiftUI ve Firebase teknolojileri kullanılarak geliştirilmiş, modern ve kullanıcı dostu bir görev yönetim uygulamasıdır. Kullanıcıların günlük görevlerini organize etmelerine, takip etmelerine ve verimliliklerini artırmalarına yardımcı olmayı amaçlar.

## 📱 Özellikler

*   **Kullanıcı Kimlik Doğrulama**: Firebase Authentication ile güvenli kayıt ve giriş işlemleri.
*   **Görev Oluşturma**: Başlık ve bitiş tarihi belirleyerek yeni görevler ekleyin.
*   **Görev Takibi**: Yapılacaklar listenizi görüntüleyin ve yönetin.
*   **Profil Yönetimi**: Kullanıcı bilgilerinizi görüntüleyin.
*   **Modern Tasarım**: SwiftUI ile geliştirilmiş akıcı ve duyarlı arayüz.

## 🛠 Kullanılan Teknolojiler

*   **Swift & SwiftUI**: UI ve uygulama mantığı.
*   **Firebase**:
    *   **Firebase Auth**: Kullanıcı yönetimi.
    *   **Firebase Firestore**: Veri tabanı yönetimi (Planlanan/Mevcut).
*   **MVVM Mimarisi**: Temiz ve bakımı kolay kod yapısı için Model-View-ViewModel deseni kullanılmıştır.

## 🚀 Kurulum ve Çalıştırma

1.  Projeyi yerel makinenize klonlayın:
    ```bash
    git clone https://github.com/celiloz/alphatodoapp.git
    ```
2.  `alphatodoapp.xcodeproj` dosyasını Xcode'da açın.
3.  SPM (Swift Package Manager) bağımlılıklarının (Firebase vb.) yüklenmesini bekleyin.
4.  Derleyin ve çalıştırın (`Cmd + R`).

> **Önemli Not**: Firebase servislerinin çalışması için geçerli bir `GoogleService-Info.plist` dosyasının `alphatodoapp/Others` klasöründe bulunduğundan emin olun.

## 📋 Gereksinimler

*   **iOS**: 16.0+
*   **Xcode**: 14.0+
*   **Swift**: 5.7+

---
Geliştirici: **Celil Öz**
