# Pixel Renderer — Parte 1

Um pequeno renderizador 3D feito do zero em **Odin + SDL2**, acompanhando minha jornada de aprendizado em computação gráfica.

> ⚠️ Este projeto representa apenas a **Parte 1** da série. O objetivo deste repositório é mostrar exatamente o estado do renderizador apresentado no vídeo, sem código das próximas etapas.

## O que este projeto faz

Atualmente o renderizador consegue:

* Criar uma janela usando SDL2
* Desenhar diretamente em um pixel buffer
* Carregar modelos `.obj`
* Aplicar transformações básicas (posição, rotação e escala)
* Projetar vértices 3D em uma tela 2D
* Renderizar modelos utilizando **wireframes**

Nesta etapa **não há**:

* Rasterização de triângulos
* Preenchimento de polígonos
* Z-Buffer
* Iluminação
* Texturas
* Clipping
* Shaders

Tudo isso será desenvolvido nas próximas partes.

---

## Objetivo

O objetivo deste projeto não é criar um motor gráfico pronto para produção.

A ideia é aprender, na prática, como um renderizador funciona internamente, implementando cada etapa manualmente, desde o pixel buffer até recursos mais avançados.

---

## Tecnologias

* Odin
* SDL2
* Wavefront OBJ (.obj)

---

## Estrutura

```text
core/
    app/
    assets/
    renderer/
    transform/
    utils/

game/
    world/

assets/
    models/
```

Procurei manter o código relativamente modular para facilitar a evolução nas próximas etapas.

---

## Compilando

É necessário possuir:

* Odin Compiler
* SDL2

Depois basta executar:

```bash
odin build .
```

ou utilizar as tasks do VSCode presentes no repositório.

---

## Vídeo

Este repositório acompanha o vídeo:

**3D sem engine: Programando gráficos 3D do zero — Parte 1**

Caso queira entender cada etapa da implementação, recomendo assistir ao vídeo, onde explico todo o processo.

---

## Próximas partes

A continuação desta série será feita em novos repositórios, cada um representando uma etapa importante da construção do renderizador.

Alguns dos próximos assuntos incluem:

* Rasterização de triângulos
* Back-face culling
* Z-Buffer
* Flat Shading
* Texturas
* Clipping
* Perspectiva correta
* Pipeline gráfico completo

---

## Aviso

Este é um projeto de estudo.

Provavelmente você encontrará código que pode ser melhorado ou otimizado. Isso faz parte da proposta: evoluir o renderizador passo a passo e aprender durante o processo.

Contribuições, sugestões e discussões são sempre bem-vindas.

---

## Licença

Sinta-se à vontade para estudar, modificar e utilizar este projeto como referência para seus próprios estudos em computação gráfica.
