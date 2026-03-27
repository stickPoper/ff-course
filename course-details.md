# Warrior's Dawn: Legacy

**ARPG 2D para herdar o espírito de *Dawn of Warriors*.**

Um sucessor espiritual com combate top-down veloz, party de mercenários realmente útil e um mundo aberto que não pede permissão para te esmagar.

Se a pergunta é por onde começar, a resposta é direta: **primeiro valide a sensação de combate e a IA dos aliados em Godot**, depois escale para mundo aberto, loot procedural, crafting e Torre de Desafio infinita.

---

## Loop principal

**Explorar, limpar, recrutar e voltar maior do que entrou.**

O loop precisa ser legível desde os primeiros 20 minutos. Sem isso, o mundo aberto vira excesso de mapa e o loot vira ruído.

1. **Explorar**  
   O jogador entra em um mundo aberto sem cercas. Biomas, guildas, ruínas e chefes estão disponíveis desde o nível 1.
2. **Limpar masmorra**  
   Cada incursão alimenta o loot, o crafting e a leitura de risco. O mapa incentiva desvios, atalhos e enfrentamentos opcionais.
3. **Recrutar aliados**  
   Guildas espalhadas pelo mundo abrem espaço para montar uma party de até 4 mercenários com papéis bem definidos.
4. **Enfrentar chefes gigantes**  
   Bosses funcionam como testes de build e de IA dos companheiros. Vencer libera zonas mais hostis e novas combinações.

---

## Pilares de design

O mapa é livre, mas o jogo só funciona se cada sistema empurrar o mesmo fantasy de aventura perigosa.

Em vez de separar exploração, party, loot e classes como módulos independentes, trate tudo como um ecossistema. A build decide o risco que você aceita, o loot expande a build e a party cobre o que sua build não resolve sozinha.

- **Combate rápido e sem trava**  
  Movimento em 8 direções, leitura de hitbox e ataques com compromisso curto. O jogador precisa kitear, entrar, sair e reposicionar a party sem parar.

- **Party como sistema principal**  
  Mercenários não são enfeite. Eles curam, usam magia de área, fecham corredores e ajudam a quebrar encontros que seriam impossíveis sozinho.

- **Super open world com risco real**  
  A progressão não dita o caminho. O mundo usa geração procedural ou semi-procedural para variar biomas, guildas, dungeons e emboscadas a cada seed.

- **Loot estilo Diablo e crafting de legado**  
  Armas surgem com modificadores aleatórios, e o crafting preserva itens favoritos ao rerrolar ou reforçar peças antigas em vez de descartá-las.

- **Torre de Desafio infinita**  
  Endgame com andares infinitos, mutadores sazonais, chefes remixados e um ranking natural de eficiência da build.

---

## Sistema de classes híbrido

**Atributos escolhem portas, não gaiolas.**

Força, Agilidade e Inteligência liberam armas, técnicas e sinergias de party. O jogador nunca fica preso a uma classe fixa — apenas às combinações que construiu.

### Simulador rápido

Monte um híbrido inicial e use o painel para sentir como o sistema abre arma, habilidade e necessidade de recrutamento em vez de travar o jogador em um papel fixo.

- **Força** — Árvore base: Guerreiro (**6**)
- **Agilidade** — Árvore base: Arqueiro (**5**)
- **Inteligência** — Árvore base: Mago (**4**)

### Leitura da build

**Vanguarda duelista**  
Dominante em Força. Total de 15 pontos distribuídos para habilitar uma progressão orgânica entre arma, skill tree e composição de aliados.

- **Armas liberadas:** espadas longas e machados • arcos curtos, lanças e adagas • cajados, grimórios e runas
- **Skills acessíveis:** Golpe giratório, taunt e quebra-guarda do Guerreiro • Disparo perfurante, dash e chuva de lâminas do Arqueiro
- **Leitura de party:** recrute um mercenário de suporte para cura constante e limpeza de status

---

## Dificuldade progressiva

Quatro níveis para escalar risco sem quebrar o loop.

A progressão de dificuldade precisa alterar comportamento, economia e tensão de morte. Não basta apenas multiplicar dano e vida dos inimigos.

- Aventureiro
- Mercenário
- Lenda
- Hardcore

### Mercenário (modo padrão)

Dano, densidade e custo de erro sobem o suficiente para exigir recrutamento, sinergia de party e escolha consciente de equipamentos.

**Regra principal:** checkpoint em cidades e dungeons limpas, com recuperação parcial.

---

## Por onde começar

O primeiro passo não é fazer um mundo gigante. É provar um combate divertido com aliados inteligentes.

Pense em milestones que travem o escopo. Cada etapa precisa deixar o projeto mais jogável, não apenas mais complexo.

1. **Fatie um vertical slice em Godot**  
   Entregue primeiro um mapa pequeno com movimento em 8 direções, combate sem trava, uma masmorra curta e um chefe.
2. **Prototipe a IA da party antes do conteúdo**  
   Implemente aliados com estados simples: seguir, orbitar, curar, usar habilidade e evitar paredes.
3. **Construa o mundo por camadas**  
   Comece com geração de chunks, distribuição de guildas, landmarks e dungeons. Depois injete regras de risco para áreas avançadas existirem desde cedo.
4. **Amarre loot, affixes e crafting**  
   Defina bases de armas, tabelas de modificadores, raridade e materiais de melhoria. O crafting deve prolongar a vida de itens bons.
5. **Escale com bosses e torre infinita**  
   Quando o combate base estiver pronto, adicione chefes grandes com ataques legíveis, arena clara e recompensas que empurrem o jogador para a Torre de Desafio.

---

## Ferramentas certas

Use tech stack para ganhar velocidade, não para impressionar.

- **Engine:** Godot é a melhor base para pixel art, ferramentas próprias e performance em celular sem brigar com o escopo.
- **Artes:** comece com pacotes Top-Down RPG no Itch.io para validar o jogo antes de investir em pipeline artístico autoral.
- **Pulo do gato:** a IA dos aliados precisa parecer competente — curar na hora certa, usar AOE em grupos e nunca morrer presa na geometria.

---

## Milestone sugerido

Uma guilda, dois mercenários recrutáveis, uma dungeon, um chefe gigante e uma build híbrida já bastam para provar o jogo.

Se esse recorte for divertido e reutilizável, você tem fundação para expandir biomas, seeds, economia, torre infinita e modos de dificuldade sem perder o controle do escopo.

---

## Resumo

**Warrior's Dawn: Legacy** começa como um protótipo pequeno de combate, party e IA. O mundo aberto vem depois, carregado pela mesma espinha dorsal.

Se você desenvolver nessa ordem, o sucessor espiritual nasce do que mais importava no original: aliados úteis, risco constante, bosses memoráveis e liberdade real para montar sua própria forma de lutar.
