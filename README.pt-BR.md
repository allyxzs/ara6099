# Atlas Urbano · ARA 6099

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

[![CI](https://github.com/allyxzs/ara6099/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara6099/actions/workflows/ci.yml)

<img src="assets/logo.svg" width="84" align="right" alt="Atlas Urbano logo">

**Catálogo trilíngue dos agentes da família 60xx Bairro, Cidade & Vida Urbana (ara6001–ara6098), com busca e filtros por tema e papel.** Crystal, local-first, trilingual (EN/PT/ES).

## O que faz

Catálogo trilíngue dos agentes da família 60xx Bairro, Cidade & Vida Urbana (ara6001–ara6098), com busca e filtros por tema e papel. A demo é offline e determinística: mesma entrada, mesma saída, sempre.

O catálogo cobre os 98 agentes ara6001–ara6098 em 20 temas e nos cinco papéis (Planejador, Organizador, Cronista, Guia, Curador), cada um linkando para seu repositório `allyxzs/araNNNN`. Busca, filtros por tema/papel e contadores por tema/papel rodam na página embutida; `GET /api/agents` devolve o mesmo catálogo em JSON.

- Noventa e oito ferramentas pequenas, um bairro de cada vez: busque por palavras do dia a dia ou filtre por tema e papel para achar o agente certo.
- Planejador, Organizador, Cronista, Guia, Curador: os cinco papéis se repetem em vinte temas da cidade, então o mapa é fácil de aprender e difícil de se perder.
- Cada agente é Crystal local com a mesma promessa trilíngue: inglês por padrão, português e espanhol a um toque, nada ligando para casa.
- Tudo fica neste aparelho: exporte um backup JSON local sob seu controle; o próprio catálogo funciona totalmente offline.

![Screenshot](assets/print.png)

## Como rodar

Você precisa de [Crystal](https://crystal-lang.org/install/) 1.10+ (sem shards, só stdlib).

```sh
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Depois abra <http://127.0.0.1:60990> — EN por padrão, PT/ES no seletor (preferência salva).

## Exemplo real (demo determinística)

Entradas (veja `exemplo/entrada.json`):

- **Agentes na família 60xx** = `98.0`
- **Agentes catalogados** = `98.0`
- **Novos agentes por semana** = `1.0`
- **Semanas** = `1.0`

Saídas:

- **Falta catalogar**: `0.0`
- **Necessário por semana**: `0.0`
- **Projeção de catalogados**: `98.0`
- **Cobertura do catálogo (%)**: `100.0`

```console
$ ./bin/ara6099 demo
Urban Atlas
{"agent":"ara6099","name":"Urban Atlas","inputs":[98.0,98.0,1.0,1.0],"result":[0.0,0.0,98.0,100.0]}
$ ./bin/ara6099 calculate 98.0 98.0 1.0 1.0 1
```

![Número principal por ritmo](assets/grafico.svg)

## API

| Route | Description |
|---|---|
| `GET /` | UI web trilíngue |
| `GET /api/health` | `{"ok":true,"agent":"ara6099","port":60990}` |
| `GET /api/demo` | Demo determinística em JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → JSON de resultado |

## Arquitetura

Programa Crystal único: núcleo de cálculo puro, CLI e `HTTP::Server` da stdlib ligado só em `127.0.0.1`. A página trilíngue (EN padrão, PT, ES, preferência salva em `localStorage`) vai embutida no binário; a mesma fórmula roda no navegador, na CLI e em `POST /api/calculate`, e os specs prendem os três aos mesmos números.

## Privacidade

Local e privado: sem conta, sem nuvem, sem telemetria, sem requisições externas. Seus vizinhos, sua casa e suas notas nunca saem desta máquina; exportar e importar são arquivos JSON locais sob seu controle.

## Limites honestos

Ferramenta educativa e local: sem contas, sem rastreamento, nada sai deste aparelho e nenhum dado de vizinhos ou da sua casa é enviado a lugar nenhum. Não substitui profissional habilitado nem serviços de emergência e não dá recomendação personalizada de saúde ou segurança. Saúde e emergência são só educativos: em emergência, ligue para os serviços de emergência. Planejador, Organizador, Cronista, Guia, Curador: os cinco papéis se repetem em vinte temas da cidade, então o mapa é fácil de aprender e difícil de se perder.

## Testes

`make check` roda `crystal tool format --check`, `crystal spec` (matemática do núcleo com caso conferido à mão, fator de ritmo, validação, limites educativos nos três idiomas, export/import local, página trilíngue, exemplo de acessibilidade - link de pular, foco visível, aria-live, movimento reduzido, texto alternativo - READMEs linkados, gráfico determinístico), a demo, diff do gráfico e build limpo.

## Licença

MIT © 2026 allyxzs. Part of the ARA family (60xx · Neighborhood, City & Urban Life).
