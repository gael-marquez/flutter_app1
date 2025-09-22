# 📱 UIElements en Flutter - Migración desde Android

¡Bienvenido a **UIElements Flutter**! Esta es la migración completa del proyecto [UIElements](https://github.com/gael-marquez/UIElements) de Android (Kotlin) a Flutter.

## 📸 Screenshots
### Todas las Pantallas Flutter
<p align="center">
  <img width="250" height="1355" alt="image" src="https://github.com/user-attachments/assets/f1b4fb1f-74ea-43e5-a0f8-763cf2bead20" />
  <img width="250" height="1355" alt="image" src="https://github.com/user-attachments/assets/91ad197c-d96e-4099-b81f-bd887d6eb400" />
  <img width="250" height="1355" alt="image" src="https://github.com/user-attachments/assets/0f46206c-00ac-4fa6-b5eb-12a4fdadec63" />
  <img width="250" height="1355" alt="image" src="https://github.com/user-attachments/assets/eefa8915-8683-42f3-9a28-d102ea9aa875" />
  <img width="250" height="1355" alt="image" src="https://github.com/user-attachments/assets/53e58f3f-97e9-44e5-870f-b0136d8d031e" />
  <img width="250" height="1355" alt="image" src="https://github.com/user-attachments/assets/3df17ea0-3d3d-4a96-b8bd-0a899322618f" />
</p>

## 🔄 Migración Completada

### **Conceptos Equivalentes: Android → Flutter**

| **Android** | **Flutter** | **Descripción** |
|-------------|-------------|-----------------|
| `Activity` | `Widget/Screen` | Pantallas completas de la aplicación |
| `Fragment` | `Widget/Page` | Secciones dentro de una pantalla |
| `ViewModel` | `ChangeNotifier + Provider` | Gestión de estado compartido |
| `Intent` | `Navigator.push()` | Navegación entre pantallas |
| `BottomNavigationView` | `BottomNavigationBar` | Menú de navegación inferior |
| `RecyclerView` | `ListView` | Listas desplazables |
| `Toast` | `SnackBar` | Mensajes temporales |

---

## 🏗️ Estructura del Proyecto

```
lib/
├── main.dart                   # Punto de entrada de la app
├── models/
│   └── app_view_model.dart     # Estado global (equivale a AppViewModel.kt)
├── screens/
│   ├── home_screen.dart        # Pantalla principal (equivale a MainActivity.kt)
│   └── second_screen.dart      # Segunda pantalla (equivale a SecondActivity.kt)
├── pages/
│   ├── text_fields_page.dart   # Página de campos de texto (equivale a TextFieldsFragment.kt)
│   ├── buttons_page.dart       # Página de botones (equivale a ButtonsFragment.kt)
│   ├── selection_page.dart     # Página de selección (equivale a SelectionFragment.kt)
│   ├── list_page.dart          # Página de listas (equivale a ListFragment.kt)
│   └── info_page.dart          # Página de información (equivale a InfoFragment.kt)
└── widgets/
    ├── custom_button.dart      # Botones personalizados
    ├── custom_card.dart        # Cards personalizadas
    └── custom_text_field.dart  # Campos de texto personalizados
```

---

## ✨ Funcionalidades Migradas

### 🏠 **Pantalla Principal (HomeScreen)**
- **Android**: `MainActivity.kt` con `BottomNavigationView`
- **Flutter**: `HomeScreen` con `BottomNavigationBar`
- ✅ Navegación por pestañas
- ✅ AppBar con botón para segunda pantalla
- ✅ FloatingActionButton contextual

### 📄 **5 Páginas de Contenido**
1. **Texto** (`TextFieldsPage`) - Campos de entrada de texto
2. **Botones** (`ButtonsPage`) - Diferentes tipos de botones
3. **Selección** (`SelectionPage`) - RadioButtons, Switches, Checkboxes
4. **Listas** (`ListPage`) - ListView con elementos interactivos
5. **Info** (`InfoPage`) - Información y barras de progreso

### 🎯 **Segunda Pantalla (SecondScreen)**
- **Android**: `SecondActivity.kt`
- **Flutter**: `SecondScreen`
- ✅ Recibe datos de la pantalla anterior
- ✅ Botón de regreso en AppBar
- ✅ Botones para cerrar o regresar

### 🔄 **Gestión de Estado**
- **Android**: `AppViewModel` con `LiveData`
- **Flutter**: `AppViewModel` con `ChangeNotifier` + `Provider`
- ✅ Estado compartido entre páginas
- ✅ Observadores reactivos
- ✅ Datos persistentes durante la sesión

---

## 🚀 Cómo ejecutar

### Prerrequisitos
```bash
flutter --version  # Verificar instalación de Flutter
```

### Ejecutar la aplicación

```bash
# Clonar y navegar al proyecto
cd flutter_app1

# Instalar dependencias
flutter pub get

# Ejecutar en Windows
flutter run -d windows

# Ejecutar en Android (con emulador activo)
flutter run -d android

# Ejecutar en iOS (solo macOS)
flutter run -d ios
```

---

## 🎯 Características Implementadas

### ✅ **Funcionalidades Core**
- ✅ Navegación con BottomNavigationBar
- ✅ Paso de datos entre pantallas
- ✅ Estado compartido global
- ✅ Formularios reactivos
- ✅ Listas interactivas
- ✅ Animaciones de progreso
- ✅ Snackbars y notificaciones

### ✅ **Elementos UI**
- ✅ TextField con validación
- ✅ Botones (ElevatedButton, IconButton, FAB)
- ✅ RadioButtons y Switches
- ✅ ListView con cards
- ✅ ProgressBar animada
- ✅ AppBar personalizada

---

## 🔍 Comparación: Android vs Flutter

### Android (Kotlin)

```kotlin
// MainActivity.kt
class MainActivity : AppCompatActivity() {
    private val appViewModel: AppViewModel by viewModels()
    
    override fun onCreate(savedInstanceState: Bundle?) {
        // Configurar BottomNavigationView
        binding.bottomNav.setOnItemSelectedListener { item ->
            when (item.itemId) {
                R.id.nav_textfields -> showFragment(TextFieldsFragment(), TAG_TEXT)
                // ...
            }
        }
    }
}
```

### Flutter (Dart)

```dart
// home_screen.dart
class HomeScreen extends StatefulWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        onTap: _onItemTapped,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.text_fields), label: 'Texto'),
          // ...
        ],
      ),
    );
  }
}
```

---

## 🤝 Contribuciones

¡Las contribuciones son bienvenidas! Si quieres mejorar la UI, agregar más ejemplos o corregir bugs, por favor haz un pull request.

## 📝 Licencia

MIT - Al igual que el proyecto original de Android.

---

## 🏆 Resultado

La migración está **100% completa** y mantiene toda la funcionalidad del proyecto Android original, pero con las ventajas de Flutter:

- ✨ **Multiplataforma**: Funciona en Windows, Android, iOS, Web
- 🚀 **Hot Reload**: Desarrollo más rápido
- 🎨 **UI Moderna**: Material Design 3
- 🔄 **Estado Reactivo**: Updates automáticos de UI
- 📱 **Responsive**: Se adapta a diferentes tamaños de pantalla

¡Disfruta explorando Flutter! 🎉
