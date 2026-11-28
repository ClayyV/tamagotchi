# 🥚 Tamagotchi

Bichinho virtual inspirado no clássico Tamagotchi, desenvolvido no **GameMaker** com **GML** durante um curso de desenvolvimento de jogos.

Choque o ovo, cuide do seu bichinho e mantenha os níveis de felicidade, fome e limpeza em dia. Se ele ficar sem cuidados por muito tempo, ele morre!

## 🎮 Como jogar

Tudo é feito com o **mouse**:

| Ação | Como fazer |
|---|---|
| Chocar o ovo | Clique várias vezes no ovo até ele quebrar |
| 🍎 Alimentar | Botão de alimentar |
| 🎾 Brincar | Botão de brincar |
| 🛁 Dar banho | Botão de limpar |
| Sair | Botão de sair |

O botão que precisa de atenção acende de acordo com o estado atual do bichinho.

## ✨ Funcionalidades

- **Nascimento interativo**: o ovo racha aos poucos a cada clique
- **Três necessidades** (felicidade, alimento e limpeza) que diminuem com o tempo em ritmos variáveis
- **Estados com animações próprias**: feliz, entediado, brincando, sujo, tomando banho, com fome, comendo e morto
- **Balões de fala** com frases aleatórias de acordo com o humor
- Transições com *fade*, cursor personalizado e música de fundo

## 🛠️ Destaques técnicos

- **Máquina de estados** com `enum ESTADOS` controlando comportamento e animação do personagem
- Funções em script (`Funcoes_estados`) para trocar animações e verificar os níveis
- Taxas de decaimento sorteadas periodicamente, deixando o jogo menos previsível
- Interface desenhada para tela vertical (formato de celular)

## 📁 Estrutura do projeto

```
objects/  # Ovo, personagem, botões, balão de fala, fade e cursor
scripts/  # Funções da máquina de estados
sprites/  # Animações do personagem e interface
sounds/   # Música e efeitos
fonts/    # Fonte personalizada dos balões
rooms/    # Cena principal
```

## ▶️ Como abrir

1. Instale o [GameMaker](https://gamemaker.io/) (projeto criado na versão 2024.14).
2. Clone o repositório:
   ```bash
   git clone https://github.com/ClayyV/tamagotchi.git
   ```
3. Abra o arquivo `Tamagotchi Curso.yyp` no GameMaker e aperte **F5** para rodar.

---

Desenvolvido por **Guilherme Queiroz** ([@ClayyV](https://github.com/ClayyV)).
