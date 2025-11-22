# Flutter MVVM Example

Este proyecto muestra una arquitectura MVVM sencilla utilizando Flutter, Provider como gestor de estado y JSONPlaceholder como API REST.

---

## 📌 Requisitos previos

Antes de ejecutar el proyecto debes tener instalado:

- Flutter SDK
- Android Studio o VS Code
- Dart SDK (incluido en Flutter)
- Un emulador o un navegador web

Verifica tu instalación con:

```bash
flutter doctor
```

---

## 📂 Estructura del proyecto

```
lib/
 ├── models/
 │     post.dart
 ├── services/
 │     post_service.dart
 ├── viewmodels/
 │     post_viewmodel.dart
 ├── views/
 │     posts_page.dart
 └── main.dart
```

---

## 🧱 Arquitectura MVVM

### **Modelo (Model)**
Representa los datos obtenidos desde la API.

### **Servicio (Service)**
Realiza peticiones HTTP a la API REST.

### **ViewModel**
- Gestiona el estado.
- Llama al servicio.
- Notifica a la vista mediante Provider.

### **Vista (View)**
Muestra los datos y escucha cambios del ViewModel.

---

## 🚀 Instalación y ejecución

### 1️⃣ Clona el repositorio o descomprime el proyecto

```
cd flutter_mvvm_example
```

---

### 2️⃣ Genera los archivos de plataforma

Es obligatorio si el proyecto solo tiene la carpeta `lib`:

```bash
flutter create .
```

---

### 3️⃣ Instala las dependencias

```bash
flutter pub get
```

---

### 4️⃣ Ejecuta la aplicación en un dispositivo o navegador

Listar dispositivos disponibles:

```bash
flutter devices
```

Ejecutar en Chrome:

```bash
flutter run -d chrome
```

Ejecutar en Windows:

```bash
flutter run -d windows
```

---

## 🛠 Dependencias principales

En `pubspec.yaml`:

```
provider: ^6.1.2
http: ^1.2.2
```

---

## 🔗 API utilizada

JSONPlaceholder  
https://jsonplaceholder.typicode.com/posts

---

## 🧪 Ejemplo de flujo MVVM

1. La vista pulsa el botón "Descargar".
2. El ViewModel ejecuta `loadPosts()`.
3. El ViewModel llama al servicio `fetchPosts()`.
4. El servicio obtiene los datos de la API.
5. El ViewModel guarda los datos y avisa a la vista.
6. La vista se actualiza automáticamente.

---

## 📞 Soporte

Si necesitas ampliar el ejemplo con:
- Clean Architecture  
- Tests unitarios  
- POST/PUT/DELETE  
- Manejo de errores  
- Navegación  

Solo pídelo y lo generamos.

---

## 📄 Licencia

Este proyecto es libre para fines educativos.
