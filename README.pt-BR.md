# 🧰 ARA 5243 · Guia · Bibliotecas de Objetos

[![CI](https://github.com/allyxzs/ara5243/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5243/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5243/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5243/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5243/)

## Sobre
Agent local-first e trilíngue para **Bibliotecas de Objetos** no papel de **Guia**. Registre momentos e monte a retrospectiva.

- 🧰 Fundamentos de bibliotecas de objetos
- 🧰 Plano semanal de bibliotecas de objetos
- 🧰 Checklist de bibliotecas de objetos
- 🧰 Notas de bibliotecas de objetos

## Print
![ARA 5243 screenshot](docs/screenshot.png)

## Demonstração
![ARA 5243 demo](docs/demo.gif)

## Como usar
Abra a página ao vivo, escolha English, Português ou Español (a escolha fica salva) e use as ferramentas da página. Suas entradas são salvas automaticamente neste navegador.

## Privacidade e limites
Tudo roda localmente: os dados ficam no seu navegador (localStorage), sem contas e sem rastreamento. Ferramenta educativa: orientações gerais, sem substituir normas e serviços oficiais.

## Desenvolvimento
Crystal is the primary language: the tested core lives in `src/ara5243.cr` with specs in `spec/ara5243_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
