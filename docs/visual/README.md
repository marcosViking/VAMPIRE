# Direção visual do VAMPIRE

**Diretoria:** Arte e Tecnologia Visual  
**PR:** 02 — Direção visual, clãs, câmeras e engine  
**Engine oficial:** Godot Engine 4.8  
**Estado:** especificação de direção; não representa assets ou modelos implementados.

## Objetivo

Definir a linguagem visual do universo, a identidade de cada clã, a apresentação das três classes, o avatar de corpo inteiro, as transformações sobrenaturais e as duas perspectivas de câmera. A produção visual será implementada e validada na Godot Engine 4.8.

## Documentos
- [Direção de arte](art-direction.md)
- [Identidades visuais dos clãs](clan-identities.md)
- [Modos de câmera](camera-modes.md)

## Princípios
1. A linguagem geral do jogo deve ser coesa, mas cada classe e clã precisa de identidade reconhecível.
2. A identidade de clã orienta a apresentação; não é uniforme obrigatório nem substitui personalização individual.
3. Aparência, animação, efeitos sobrenaturais e ferimentos são camadas separadas.
4. Os dois modos de câmera representam o mesmo personagem e estado persistente.
5. Godot Engine 4.8 é a base oficial; seus renderizadores e recursos serão validados por protótipos antes de serem considerados prontos para produção.
6. Assets, símbolos, brasões, tipografia e composições devem ser originais ou licenciados.

## Dependências
- PR 01 fornece o universo, as classes, os conceitos de clã e a ficha de personagem.
- ADR-0001 registra a escolha da Godot Engine 4.8 e os princípios arquiteturais.
- PR 03 definirá os contratos de personagem, câmera e domínio no runtime.
