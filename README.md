
# RickAndMortyTotal App

**RickAndMortyTotal** es una aplicación desarrollada en SwiftUI que permite explorar toda la información de la serie *Rick and Morty* mediante la API oficial. La aplicación utiliza llamadas nativas `async/await` para la recuperación de datos, mostrando personajes, localizaciones y episodios de forma organizada y detallada.

---

## 📸 Preview

<p align="center">
  <img src="Assets/Menu_Characters.png" alt="Menu" width="300" style="margin-right: 20px;"/>
  <img src="Assets/Detalle_Characters.png" alt="Detalle" width="300"/>
    <img src="Assets/Menu_Locations.png" alt="Menu" width="300" style="margin-right: 20px;"/>
  <img src="Assets/Detalle_Locations.png" alt="Detalle" width="300"/>
      <img src="Assets/Menu_Episodes.png" alt="Menu" width="300" style="margin-right: 20px;"/>
  <img src="Assets/Detalle_Episodes.png" alt="Detalle" width="300"/>
</p>

---

## 📱 Características principales

- **Conexión a la API oficial**:
  - Utiliza `async/await` para obtener datos de personajes, localizaciones y episodios.
  - Integración nativa sin librerías externas.
  
- **Pantallas principales**:
  - **Characters**:
     - Presenta un grid con todos los personajes.
     - Selección de un personaje abre su pantalla de detalle.
     - **Detalle del personaje**:
       - Imagen del personaje y nombre.
       - **Sección Personal Data**:
         - Specie: especie del personaje.
         - Gender: género.
         - Type: tipo del personaje.
         - Status: estado (vivo, muerto, desconocido).
         - Origin: planeta de origen.
         - Location: localización actual.
         - Created: fecha de creación del registro en la API.
       - **Sección Episode List**:
         - Lista de episodios donde aparece el personaje.
         - Muestra temporada y número de episodio.
  
  - **Locations**:
     - Lista de todas las localizaciones de la serie.
     - Selección de una localización abre su pantalla de detalle.
     - **Detalle de la localización**:
       - Imagen y nombre de la localización.
       - **Sección Location Data**:
         - Type: tipo de localización.
         - Dimension: dimensión a la que pertenece.
         - Created: fecha de creación del registro en la API.
       - **Sección Residents**:
         - Scroll horizontal con los residentes de la localización.
         - Cada residente muestra imagen y nombre.
         - Selección de un residente abre la pantalla de detalle del personaje.

  - **Episodes**:
     - Lista de temporadas con sus episodios.
     - Selección de un episodio abre su pantalla de detalle.
     - **Detalle del episodio**:
       - Imagen y nombre del episodio.
       - **Sección Episode Data**:
         - Episode: temporada y número del episodio.
         - Air Date: fecha de emisión.
         - Created: fecha de creación del registro en la API.
       - **Sección Characters**:
         - Scroll horizontal con los personajes que aparecen en el episodio.
         - Selección de un personaje abre la pantalla de detalle del personaje.
  
- **Selector de pantallas**:
  - La navegación entre **Characters**, **Locations** y **Episodes** se maneja mediante un selector basado en la opacidad de cada vista, permitiendo transiciones suaves.

---

## ▶️ Flujo de la aplicación

- **Pantalla principal (Selector)**:
   - Permite alternar entre personajes, localizaciones y episodios.
   
- **Pantallas de contenido**:
   - Cada pantalla recupera datos de la API utilizando `async/await`.
   - Presenta información en grids, listas o scroll views según corresponda.
   
- **Pantallas de detalle**:
   - Muestran información completa y organizada por secciones.
   - Permiten navegación cruzada:
     - Desde Residentes o Episodios hacia la pantalla de detalle del personaje.
   
- **Persistencia opcional**:
   - Se pueden almacenar temporalmente datos descargados para optimizar la navegación y reducir llamadas repetidas a la API.

---

## 🛠️ Tecnologías y herramientas

- **Lenguaje**: Swift 5+
- **Framework**: SwiftUI
- **Concurrencia**: `async/await` nativo para llamadas a la API.
- **Componentes clave**:
  - `Grid` y `List` para la visualización de personajes, localizaciones y episodios.
  - `ScrollView` horizontal para residentes y personajes de episodios.
  - `NavigationStack` para la navegación entre pantallas.
  - Manejo de opacidad para alternar entre las tres pantallas principales.
  - `AsyncImage` para carga de imágenes desde URLs.
- **Arquitectura**:
  - Modular, separando la lógica de vista, la lógica de datos y la integración con la API.
  - Facilita la escalabilidad y el mantenimiento.

---

## 📱 Requisitos

- **iOS 17.0 o superior**
- **Xcode 15 o superior**
- **Simulador o dispositivo compatible con SwiftUI**
