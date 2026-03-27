# ff-course

Protótipo de **Warrior's Dawn: Legacy** orientado para **Godot 4**.

## Estrutura

- `godot/project.godot`: configuração do projeto e inputs.
- `godot/scenes/main.tscn`: cena principal do protótipo.
- `godot/scenes/enemy.tscn`: cena de inimigo comum/chefe.
- `godot/scenes/mercenary.tscn`: cena de mercenário aliado.
- `godot/scripts/*.gd`: lógica de loop principal, IA e combate.

## Como abrir no Godot

1. Abra o **Godot 4.x**.
2. Clique em **Import** e selecione `godot/project.godot`.
3. Rode a cena principal.

## Controles

- **WASD**: mover
- **Espaço**: atacar inimigo mais próximo
- **E**: recrutar mercenário na guilda (círculo amarelo)

## Objetivo

Recrutar 2 mercenários, sobreviver às ondas e derrotar o chefe.
