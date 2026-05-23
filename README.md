# Hello Server - Haskell Web Server

El clásico "Hello, World!" implementado como servidor web en Haskell usando [Warp](https://hackage.haskell.org/package/warp), el servidor HTTP más rápido y popular del ecosistema Haskell.

## Requisitos

- [GHCup](https://www.haskell.org/ghcup/) (instala GHC y Cabal)
- GHC >= 9.6
- Cabal >= 3.0

## Compilar y ejecutar

```bash
cabal build
cabal run hello-server
```

El servidor arranca en **http://localhost:8080** y responde `Hello, World!` a cualquier petición.

## Probar

```bash
curl http://localhost:8080
# Hello, World!
```

## Estructura del proyecto

```
hello-server/
├── app/
│   └── Main.hs          # Punto de entrada del servidor
├── hello-server.cabal    # Configuración del proyecto
└── README.md
```

## ¿Cómo funciona?

El servidor usa tres librerías del ecosistema Haskell:

| Librería | Rol |
|----------|-----|
| **warp** | Servidor HTTP de alto rendimiento |
| **wai**  | Interfaz estándar para aplicaciones web (Web Application Interface) |
| **http-types** | Tipos HTTP (códigos de estado, headers, etc.) |

La función `app` es una `Application` WAI: recibe un `Request` y un callback `respond`, y devuelve una respuesta con status 200 y cuerpo `"Hello, World!"`.
