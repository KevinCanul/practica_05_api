
# Práctica 05 - Consumo de API REST y procesamiento JSON

## Objetivo

Consumir un servicio REST mediante HTTP, convertir respuestas JSON a objetos Dart y representar estados de carga, éxito y error utilizando Flutter.

## Tecnologías utilizadas

- Flutter 3.50.1
- Dart 3.14.0
- HTTP
- JSONPlaceholder
- Git y GitHub

## API utilizada

Base URL:
https://jsonplaceholder.typicode.com

Endpoints:

- GET /users
- GET /posts

## Funcionalidades

### Usuarios
- Consulta de usuarios desde la API.
- Visualización de ID, nombre y correo.
- Indicador de carga.
- Manejo de errores.
- Actualización mediante RefreshIndicator.

### Publicaciones
- Consulta de publicaciones.
- Visualización de título y contenido.
- Indicador de carga.
- Manejo de errores.
- Actualización mediante RefreshIndicator.
- Pantalla de detalle de cada publicación.

## Estructura del proyecto

lib/
├── main.dart
├── models/
│   ├── usuario.dart
│   └── publicacion.dart
├── services/
│   └── api_service.dart
└── screens/
    ├── usuarios_screen.dart
    ├── publicaciones_screen.dart
    └── detalle_publicacion_screen.dart

## Instalación

1. Clonar el repositorio.
2. Entrar a la carpeta del proyecto.
3. Instalar dependencias:

flutter pub get

## Ejecución

flutter run

## Pruebas

flutter analyze

flutter test

## Evidencias

docs/evidencias/practica-05/

## Participantes

- Kevin Canul
