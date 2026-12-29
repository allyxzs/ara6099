# Atlas Urbano · ARA 6099

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

[![CI](https://github.com/allyxzs/ara6099/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara6099/actions/workflows/ci.yml)

<img src="assets/logo.svg" width="84" align="right" alt="Atlas Urbano logo">

**Catálogo trilingüe de los agentes de la familia 60xx Barrio, Ciudad y Vida Urbana (ara6001–ara6098), con búsqueda y filtros por tema y rol.** Crystal, local-first, trilingual (EN/PT/ES).

## Qué hace

Catálogo trilingüe de los agentes de la familia 60xx Barrio, Ciudad y Vida Urbana (ara6001–ara6098), con búsqueda y filtros por tema y rol. La demo es offline y determinística: misma entrada, misma salida, siempre.

El catálogo cubre los 98 agentes ara6001–ara6098 en 20 temas y los cinco roles (Planificador, Organizador, Cronista, Guía, Curador), cada uno enlazando a su repositorio `allyxzs/araNNNN`. La búsqueda, los filtros por tema/rol y los contadores por tema/rol corren en la página incrustada; `GET /api/agents` devuelve el mismo catálogo en JSON.

- Noventa y ocho herramientas pequeñas, un barrio a la vez: busca por palabras cotidianas o filtra por tema y rol para encontrar el agente adecuado.
- Planificador, Organizador, Cronista, Guía, Curador: los cinco roles se repiten en veinte temas de la ciudad, así el mapa es fácil de aprender y difícil perderse.
- Cada agente es Crystal local con la misma promesa trilingüe: inglés por defecto, portugués y español a un toque, nada llamando a casa.
- Todo queda en este dispositivo: exporta una copia JSON local bajo tu control; el propio catálogo funciona totalmente sin conexión.

![Screenshot](assets/print.png)

## Cómo ejecutarlo

Necesitas [Crystal](https://crystal-lang.org/install/) 1.10+ (sin shards, solo stdlib).

```sh
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Luego abre <http://127.0.0.1:60990> — EN por defecto, PT/ES en el selector (preferencia guardada).

## Ejemplo real (demo determinística)

Entradas (ver `exemplo/entrada.json`):

- **Agentes en la familia 60xx** = `98.0`
- **Agentes catalogados** = `98.0`
- **Nuevos agentes por semana** = `1.0`
- **Semanas** = `1.0`

Salidas:

- **Falta catalogar**: `0.0`
- **Necesario por semana**: `0.0`
- **Proyección de catalogados**: `98.0`
- **Cobertura del catálogo (%)**: `100.0`

```console
$ ./bin/ara6099 demo
Urban Atlas
{"agent":"ara6099","name":"Urban Atlas","inputs":[98.0,98.0,1.0,1.0],"result":[0.0,0.0,98.0,100.0]}
$ ./bin/ara6099 calculate 98.0 98.0 1.0 1.0 1
```

![Cifra principal por ritmo](assets/grafico.svg)

## API

| Route | Description |
|---|---|
| `GET /` | UI web trilingüe |
| `GET /api/health` | `{"ok":true,"agent":"ara6099","port":60990}` |
| `GET /api/demo` | Demo determinística en JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → JSON de resultado |

## Arquitectura

Programa Crystal único: núcleo de cálculo puro, CLI y `HTTP::Server` de la stdlib ligado solo a `127.0.0.1`. La página trilingüe (EN por defecto, PT, ES, preferencia guardada en `localStorage`) va incrustada en el binario; la misma fórmula corre en el navegador, la CLI y `POST /api/calculate`, y los specs fijan los tres a los mismos números.

## Privacidad

Local y privado: sin cuenta, sin nube, sin telemetría, sin peticiones externas. Tus vecinos, tu casa y tus notas nunca salen de esta máquina; exportar e importar son archivos JSON locales bajo tu control.

## Límites honestos

Herramienta educativa y local: sin cuentas, sin rastreo, nada sale de este dispositivo y ningún dato de vecinos o de tu casa se envía a ningún lugar. No reemplaza a un profesional calificado ni a los servicios de emergencia y no da recomendación personalizada de salud o seguridad. Salud y emergencia son solo educativos: en una emergencia, llama a los servicios de emergencia. Planificador, Organizador, Cronista, Guía, Curador: los cinco roles se repiten en veinte temas de la ciudad, así el mapa es fácil de aprender y difícil perderse.

## Pruebas

`make check` ejecuta `crystal tool format --check`, `crystal spec` (matemática del núcleo con caso verificado a mano, factor de ritmo, validación, límites educativos en los tres idiomas, export/import local, página trilingüe, ejemplo de accesibilidad - enlace de salto, foco visible, aria-live, movimiento reducido, texto alternativo - READMEs enlazados, gráfico determinístico), la demo, diff del gráfico y compilación limpia.

## Licencia

MIT © 2026 allyxzs. Part of the ARA family (60xx · Neighborhood, City & Urban Life).
