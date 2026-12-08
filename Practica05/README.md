# Práctica 05: Widgets App — Explorador de Material Design 3 (Flutter)

- **Asignatura:** Desarrollo Móvil Integral (10° Cuatrimestre)
- **Carrera:** Ingeniería en Desarrollo y Gestión de Software
- **Docente:** M.T.I. Marco Antonio Ramírez Hernández
- **Alumno:** Mauricio Rosales Gabriel
- **Universidad:** Universidad Tecnológica de Xicotepec de Juárez (UTXJ)

<div align="center">

[![Appetize.io Demo](https://img.shields.io/badge/Appetize.io-Probar%20en%20el%20Navegador-FF6B6B?style=for-the-badge&logo=android&logoColor=white)](https://appetize.io/app/b_rxl5a7fwf6pj4376ylmiowu3o4)
[![Arquitectura General](https://img.shields.io/badge/Archify-Arquitectura%20General-02569B?style=for-the-badge)](https://elmau0834x.github.io/Practicas_DMI_220859/Practica05/arquitectura/arquitectura-general.html)
[![Arquitectura Específica](https://img.shields.io/badge/Archify-Arquitectura%20Específica-00897B?style=for-the-badge)](https://elmau0834x.github.io/Practicas_DMI_220859/Practica05/arquitectura/arquitectura-especifica.html)

</div>

---

## Objetivo de la Práctica

Desarrollar una aplicación móvil multiplataforma con **Flutter** y **Dart** para explorar e implementar componentes visuales e interactivos de **Material Design 3**, integrando navegación declarativa mediante **GoRouter**, gestión reactiva del estado con **Riverpod**, animaciones implícitas y de entrada, desplazamiento infinito y personalización dinámica de temas bajo una arquitectura modular.

---

## Funcionalidades Implementadas

- **Catálogo Principal y Navegación (`GoRouter` + `NavigationDrawer`):** Pantalla de inicio con listado de componentes (`ListView.builder`) y menú lateral (`SideMenu`) dividido por secciones para navegar mediante rutas declarativas (`context.push` y `context.pop`).
- **Botones (`ButtonsScreen`):** Variantes de `ElevatedButton`, `FilledButton`, `OutlinedButton`, `TextButton`, `IconButton` y `FloatingActionButton` (habilitados, deshabilitados y con iconos), además de un botón personalizado construido con `Material` e `InkWell`.
- **Tarjetas (`CardsScreen`):** Explorador de `Card` con distintos niveles de elevación, bordes redondeados, superficies rellenas e imágenes remotas.
- **Indicadores de Progreso (`ProgressScreen`):** `CircularProgressIndicator` y `LinearProgressIndicator` en modo indeterminado y controlado dinámicamente mediante `Stream.periodic` y `StreamBuilder`.
- **Mensajes y Diálogos (`SnackbarScreen`):** Notificaciones emergentes con `SnackBar` y `ScaffoldMessenger`, cuadros de confirmación personalizados con `AlertDialog` y visualización de licencias con `showAboutDialog`.
- **Animaciones Implícitas (`AnimatedScreen`):** Transformación dinámica de ancho, alto, color y radio de borde de un `AnimatedContainer` usando valores aleatorios (`Random`) y curvas de animación.
- **Controles de Interfaz (`UiControlsScreen`):** Administración de estado local con `SwitchListTile`, selección única mediante `RadioListTile` con enumeraciones (`enum`), selección múltiple con `CheckboxListTile` y paneles desplegables con `ExpansionTile`.
- **Tutorial Introductorio (`AppTutorialScreen`):** Carrusel de tres pantallas con `PageView` y `PageController`, recursos gráficos locales y animación de entrada `FadeInRight` del paquete `animate_do`.
- **Desplazamiento Infinito y Actualización (`InfiniteScrollScreen`):** Carga progresiva de imágenes desde `picsum.photos` mediante `ScrollController` y `FadeInImage`, junto con gesto *Pull to Refresh* implementado con `RefreshIndicator`.
- **Contador Reactivo (`CounterScreen`):** Gestión de estado global con `StateProvider` (`counterProvider` inicializado en `5`) y `ConsumerWidget` (`ref.watch` y `ref.read`).
- **Selector de Tema Dinámico (`ThemeChangerScreen`):** Alternancia global entre modo claro y modo oscuro, y selección de paleta de colores de Material 3 mediante `StateNotifierProvider` (`ThemeNotifier`) y `RadioListTile`.

---

## Arquitectura y Diagramas

Cumpliendo con la documentación técnica de la práctica, se generaron dos diagramas interactivos mediante **Archify** desplegados en GitHub Pages:

- 🌐 **[Ver Diagrama de Arquitectura General en Vivo](https://elmau0834x.github.io/Practicas_DMI_220859/Practica05/arquitectura/arquitectura-general.html)**
- 🌐 **[Ver Diagrama de Arquitectura Específica en Vivo](https://elmau0834x.github.io/Practicas_DMI_220859/Practica05/arquitectura/arquitectura-especifica.html)**

### Estructura del Proyecto

El código fuente dentro de `Practica05/widgets_app` está organizado de forma modular para mantener la separación de responsabilidades y la reutilización de componentes:

```text
Practica05/widgets_app/
├── assets/
│   └── images/                 # Recursos gráficos locales para tutorial y carga
├── lib/
│   ├── config/
│   │   ├── menu/               # Definición centralizada de opciones (menu_items.dart)
│   │   ├── router/             # Configuración declarativa de rutas (app_router.dart)
│   │   └── theme/              # Paleta de colores, modos claro/oscuro y ThemeData (app_theme.dart)
│   ├── presentation/
│   │   ├── providers/          # Proveedores Riverpod (counter_provider.dart, theme_provider.dart)
│   │   ├── screens/            # Pantallas demostrativas organizadas por módulo
│   │   │   ├── animated/
│   │   │   ├── app_tutorial/
│   │   │   ├── buttons/
│   │   │   ├── cards/
│   │   │   ├── counter/
│   │   │   ├── home/
│   │   │   ├── infinite_scroll/
│   │   │   ├── progress/
│   │   │   ├── snackbar/
│   │   │   ├── theme_changer/
│   │   │   └── ui_controls/
│   │   └── widgets/            # Componentes reutilizables (side_menu.dart)
│   └── main.dart               # Punto de entrada con ProviderScope y MaterialApp.router
└── pubspec.yaml
```

---

## Descripción de la Solución

`main.dart` envuelve la aplicación dentro de `ProviderScope` y configura `MaterialApp.router` observando `themeNotifierProvider` desde `MainApp` (`ConsumerWidget`) para reconstruir el tema de **Material Design 3** en tiempo real al