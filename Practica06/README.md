# Práctica 06: Random Play — Catálogo de Películas y Series (Flutter)

- **Asignatura:** Desarrollo Móvil Integral (10° Cuatrimestre)
- **Carrera:** Ingeniería en Desarrollo y Gestión de Software
- **Docente:** M.T.I. Marco Antonio Ramírez Hernández
- **Alumno:** Mauricio Rosales Gabriel
- **Universidad:** Universidad Tecnológica de Xicotepec de Juárez (UTXJ)

<div align="center">

[![Appetize.io Demo](https://img.shields.io/badge/Appetize.io-Probar%20en%20el%20Navegador-FF6B6B?style=for-the-badge&logo=android&logoColor=white)](https://appetize.io/app/b_vxx6ig5u2lc24brquh5oyll54a)
[![Diagrama de Arquitectura](https://img.shields.io/badge/Diagramas-Clean%20Architecture-02569B?style=for-the-badge)](https://elmau0834x.github.io/Practicas_DMI_220859/Practica06/clean_architecture.html)

</div>

---
# Appetize
[![Appetize.io Demo](https://img.shields.io/badge/Appetize.io-Probar%20en%20el%20Navegador-FF6B6B?style=for-the-badge&logo=android&logoColor=white)](https://appetize.io/app/b_vxx6ig5u2lc24brquh5oyll54a)
---

## Objetivo de la Práctica

Diseñar y desarrollar una aplicación móvil en **Flutter** bajo los principios de **Clean Architecture** (separando las capas `config`, `domain`, `infrastructure` y `presentation`), conectada a la API REST v3 de **The Movie Database (TMDB)** mediante `Dio` y gestionada con `Riverpod` y `GoRouter`. La aplicación permite alternar dinámicamente entre catálogos de **Películas y Series**, soporta **5 idiomas** con respaldo automático en inglés, muestra **clasificaciones de edad por país**, reproduce tráilers de YouTube y almacena favoritos localmente mediante **Isar Community**.

---

## Funcionalidades Implementadas (Cumplimiento de Rúbrica)

### 1. Pantalla de Carga Animada (`SplashScreen`) e Indicadores de Progreso
- **Transición Inicial (`/splash`):** Pantalla animada con `animate_do` que precarga de forma asíncrona las listas principales antes de navegar automáticamente a la vista de inicio (`/home/0`).
- **Indicadores Reactivos:** Pantalla de carga localizada (`FullScreenLoader`) visible mientras se obtienen las listas iniciales desde TMDB.

### 2. Carrusel Interactivo y Listas Infinitas
- **Carrusel Principal (`MoviesSlideshow`):** Implementado con `card_swiper`, cuenta con reproducción automática (*autoplay*), controles laterales de navegación, puntos indicadores de posición, y superposición con gradiente para mostrar el **título** y una **descripción breve** legible sobre cada imagen.
- **Listas Horizontales y Cuadrícula Masonry:** Secciones con paginación infinita (*En cines / En emisión*, *Próximamente / Se emiten hoy*, *Populares* y *Mejor calificadas*) y vista **Populares** organizada en cuadrícula escalonada (`flutter_staggered_grid_view`).

### 3. Catálogo Dual Dinámico (Películas y Series)
- **Cambio en Tiempo Real:** Desde el menú lateral (`SideMenu`), el usuario puede alternar entre **Películas** y **Series**.
- **Actualización Integral:** El cambio actualiza de inmediato las secciones del inicio, la cuadrícula de populares, las sugerencias del buscador, los endpoints de detalle (`/movie/{id}` vs `/tv/{id}`), el reparto, los tráilers y las colecciones de favoritos.

### 4. Internacionalización (5 Idiomas) y Respaldo en Inglés
- **Idiomas Soportados:** **Español (`es-MX`)**, **Inglés (`en-US`)**, **Alemán (`de-DE`)**, **Japonés (`ja-JP`)** y **Árabe (`ar-EG`)**, seleccionables desde el menú lateral con banderas identificadoras.
- **Persistencia y Dirección LTR:** La preferencia de idioma y catálogo se guarda en `SharedPreferences` y se conserva al reiniciar la app. El idioma árabe mantiene forzada la dirección de interfaz de izquierda a derecha (**LTR**).
- **Respaldo Automático (`en-US`):** Si un título carece de sinopsis o tráiler en el idioma elegido, la capa de infraestructura consulta automáticamente la versión en inglés para evitar campos vacíos.

### 5. Detalle Completo, Clasificación por País y Multimedia
- **Información Detallada:** Póster, título, calificación promedio, géneros, sinopsis, fecha de estreno formateada regionalmente con `intl` y reparto de actores (`ActorsByMovie`).
- **Clasificación de Edad Regional:** Consulta los certificados oficiales por país (`MX`, `US`, `DE` con formato `FSK`, `JP` y equivalencia para `EG`) mostrando la etiqueta explicativa debajo de la fecha de estreno (o `NR` cuando no existe registro).
- **Tráilers y Recomendaciones:** Integración con `youtube_player_flutter` y apertura directa en YouTube mediante `url_launcher`, seguida de una lista horizontal navegable de títulos similares.

### 6. Búsqueda en Tiempo Real, Favoritos Locales e Icono Adaptativo
- **Buscador (`SearchMovieDelegate`):** Sugerencias instantáneas adaptadas al catálogo activo (películas o series) con acceso directo al detalle.
- **Persistencia Local con Isar (`IsarDatasource`):** Almacenamiento local en dispositivo mediante `isar_community`, separando favoritos de películas y series (`isTv`). Cuando la lista está vacía, ofrece un botón directo para abrir el buscador.
- **Icono Adaptativo:** Configurado con `flutter_launcher_icons` y compilado en APK universal (`app-release.apk`).

---

## Arquitectura y Diagrama

Siguiendo la estructura de **Clean Architecture**, el proyecto separa la interfaz y el estado (`Riverpod`) de los contratos de dominio y las fuentes de datos (`TMDB` e `Isar`):

- 🌐 **[Ver Diagrama de Clean Architecture en Vivo (Archify)](https://elmau0834x.github.io/Practicas_DMI_220859/Practica06/clean_architecture.html)**

---

## Configuración del Entorno y Ejecución

1. Clona el repositorio e ingresa a la carpeta de la práctica:
   ```bash
   git clone [https://github.com/elmau0834x/Practicas_DMI_220859.git](https://github.com/elmau0834x/Practicas_DMI_220859.git)
   cd Practica06/random_play
   flutter pub get
   ```

2. Crea un archivo `.env` en la raíz de `random_play` con tu llave v3 de The Movie Database:
   ```env
   THE_MOVIEDB_KEY=tu_llave_v3_de_tmdb
   ```

3. Genera los esquemas de Isar y ejecuta la aplicación:
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   flutter run
   ```
