# ARKit-RealityKit-Project — Estudo de Realidade Aumentada (ARKit & RealityKit)

![iOS](https://img.shields.io/badge/iOS-000000?style=for-the-badge&logo=ios&logoColor=white)
![Swift](https://img.shields.io/badge/Swift-FA7343?style=for-the-badge&logo=swift&logoColor=white)
![ARKit](https://img.shields.io/badge/ARKit-0A84FF?style=for-the-badge)
![RealityKit](https://img.shields.io/badge/RealityKit-7C4DFF?style=for-the-badge)
![Status](https://img.shields.io/badge/Status-Estudo%20%2F%20Demonstra%C3%A7%C3%A3o-success?style=for-the-badge)

Repositório criado para experimentos e exemplos práticos de Realidade Aumentada em iOS, usando ARKit e RealityKit. Focado em posicionamento de objetos 3D, detecção de superfícies, anchors, interação por gestos e integração com pipelines de desenvolvimento.

---

## Visão geral
Este projeto reúne demos e trechos de código que exploram conceitos centrais de AR no iOS:
- Detecção de planos (plane detection) e anchors.
- Inserção e manipulação de entidades 3D (ModelEntity).
- Interações por toque, arraste e gestos.
- Ancoragem persistente e gerenciamento de sessões AR.
- Uso de luz, física básica e otimização de performance para AR.

O objetivo é servir como material de estudo e referência prática para integrar AR em apps reais.

---

## O que você encontrará aqui
- HelloWorldWithAR.xcodeproj — o projeto/esquema principal do Xcode que contém o target de exemplo.
- /HelloWorldWithAR — o app de exemplo que demonstra um fluxo básico de AR com RealityKit/ARKit:
  - Swift source files: CustomARView.swift, Model.swift, PlacementView.swift, PlacementSettings.swift, SessionSettings.swift, entre outros.
  - HelloWorldWithARApp.swift e views SwiftUI (ContentView, ControlView, BrowserView, SettingsView).
  - /3D Assets e Assets.xcassets — modelos 3D, texturas e recursos usados pelo exemplo.
- /HelloWorldWithARTests e /HelloWorldWithARUITests — targets de teste unitário e UI tests incluídos no projeto.

---

## Arquitetura e boas práticas
- Separação clara entre configuração de sessão (ARSession/ARView) e lógica de interação.
- Encapsulamento de rotinas de carregamento de modelos e ancoragem.
- Tratamento de estados da sessão (interrupções, tracking state).
- Recomendações para performance: uso de formatos otimizados (.usdz), LOD simples e reduzir overdraw.

---

## Tecnologias
- Swift (linguagem principal)
- ARKit (tracking, anchors, plane detection)
- RealityKit (ModelEntity, Scene, Physics)
- Xcode (abra o projeto/workspace para executar)

---

## Requisitos e compatibilidade
- macOS + Xcode (versão compatível indicada nos arquivos do projeto)
- Dispositivo iOS compatível com ARKit (iPhone/iPad com A9+; alguns recursos exigem LiDAR para melhor desempenho)
- Permissões: Camera Usage Description no Info.plist

---

## Como executar
1. Abra o projeto no Xcode.
2. Selecione um scheme/example target em Examples.
3. Conecte um dispositivo compatível (recomendado) ou use simulador (funcionalidade AR limitada).
4. Build & Run.
5. Consulte o README de cada exemplo para passos e notas específicas.

---

## Dicas e observações
- Para testes realistas, use ambientes com boa iluminação e superfícies variadas.
- Habilite AR debugging (show feature points, world origin) quando estiver desenvolvendo.
- Modelos 3D grandes podem impactar desempenho — prefira versões otimizadas.

---

## Contribuições e uso
Projeto de estudo/portfólio — contribuições bem-vindas:
- Abra issues para bugs ou dúvidas.
- Envie PRs com novos exemplos, melhorias de otimização ou notas de compatibilidade.

---

Status: Material de estudo / demonstração.

---

