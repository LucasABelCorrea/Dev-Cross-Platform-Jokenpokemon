import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const JoKenPokemonApp());
}

// Criando a classe Pokemon
class Pokemon {
  final String nome;
  final String foto;

  Pokemon({required this.nome, required this.foto});
}

// Widget Stateless, onde colocamos as infos principais do App
class JoKenPokemonApp extends StatelessWidget {
  const JoKenPokemonApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner:
          false, //Serve para retirar o banner padrão do flutter no debug
      title: "JoKenPokemon",
      theme: ThemeData(
        useMaterial3: true,
      ), //Aqui definimos o tema visual padrão do App (geralmente o Material13)
      home:
          const JoKenPokemonScreen(), //Definimos que a tela inicial será a JoKenPokemonScreen
    );
  }
}

//Criamos um widget Stateful e criamos um construtor para ele
class JoKenPokemonScreen extends StatefulWidget {
  const JoKenPokemonScreen({super.key});

  //Aqui criamos um estado para o widget
  @override
  State<JoKenPokemonScreen> createState() => _JoKenPokemonScreenState();
}

//Essa é a tela principal, criamos ela com um extend do estado que criamos anteriormente (logo, é um Stateful)
class _JoKenPokemonScreenState extends State<JoKenPokemonScreen> {
  final List<Pokemon> pokemons = [
    Pokemon(nome: "Charmander", foto: "images/charmander.png"),
    Pokemon(nome: "Bulbassaur", foto: "images/bulbassaur.png"),
    Pokemon(nome: "Squirtle", foto: "images/squirtle.png"),
  ];

  //Aqui iremos criar variáveis para armazenas as opções dos jogadores e o resultado da partida
  Pokemon? playerChoice;
  Pokemon? computerChoice;
  String result = "";

  //Método que irá realizar a jogada (Lógica do Joken)
  /// Lógica do Jokenpo
  void _play(Pokemon selected) {
    final random = Random();
    final compChoice = pokemons[random.nextInt(pokemons.length)];
    String battleResult;
    if (selected.nome == compChoice.nome) {
      battleResult = 'Empate!';
    } else if ((selected.nome == 'Charmander' &&
            compChoice.nome == 'Bulbassaur') ||
        (selected.nome == 'Bulbassaur' && compChoice.nome == 'Squirtle') ||
        (selected.nome == 'Squirtle' && compChoice.nome == 'Charmander')) {
      battleResult = 'Você venceu!';
    } else {
      battleResult = 'Você perdeu!';
    }
    setState(() {
      playerChoice = selected;
      computerChoice = compChoice;
      result = battleResult;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange[50],
      body: SafeArea(
        child: Column(
          children: [
            // Cabeçalho
            PokemonHeader(),
            Expanded(
              child: BattleArena(
                playerPokemon: playerChoice,
                enemyPokemon: computerChoice,
                result: result,
              ),
            ),
            PokemonFooter(
              pokemons: pokemons,
              playerChoice: playerChoice,
              onSelected: _play,
            ),
          ],
        ),
      ),
    );
  }
}

//Criação de um Stateless para a logo
class PokemonLogo extends StatelessWidget {
  const PokemonLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: 32,
      ), // Aqui definimos que o padding horizontal será simétrico (ou seja, será o mesmo para os dois lados, logo, o espaçamento interno será de 32px para a direita e 32px para a esquerda)
      child: Image.asset("images/logo_pokemon.png", height: 250),
    );
  }
}

//Criação do header
class PokemonHeader extends StatelessWidget {
  const PokemonHeader({super.key});

  //O header irá chamar a logo
  @override
  Widget build(BuildContext context) {
    return const PokemonLogo();
  }
}

//Criação do footer
class PokemonFooter extends StatelessWidget {
  final List<Pokemon> pokemons;
  final Pokemon? playerChoice;
  final Function(Pokemon) onSelected;

  const PokemonFooter({
    super.key,
    required this.pokemons,
    this.playerChoice,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            "Faça sua jogada de mestre",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          Row(
            children: pokemons.map((p) {
              return Expanded(
                child: PokemonOption(
                  selected: playerChoice == p,
                  pokemon: p,
                  onSelected: (pokemon) => onSelected(p),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

// Criando o card do pokemon
class PokemonCard extends StatelessWidget {
  const PokemonCard({
    //Construtor do widget
    super.key,
    required this.pokemon,
    required this.playerName,
    required this.mirror,
  });

  final Pokemon? pokemon;
  final String playerName;
  final bool mirror;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Flexible(
          //O flexible utilizado diz ao flutter que esse widget pode crescer ou diminuir para caber no espaço disponível. Ele recebe o
          //parâmetro flex que define quanto espaço proporcional o widget deve ocupar em relação aos outros.
          flex: 3,
          child: Transform(
            //O Transform está sendo utilizado para espelhar a imagem.
            alignment: Alignment.center,
            transform: Matrix4.rotationY(mirror ? 3.14159 : 0),
            child: Image.asset(
              pokemon!.foto,
              fit: BoxFit.contain,
            ), //Significa: “Tenho certeza que pokemon não é nulo aqui, então posso acessar .foto sem erro”.
          ),
        ),
        const SizedBox(height: 4),
        Text(
          pokemon!.nome, // !. garante que nunca será nulo
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        Text(playerName),
      ],
    );
  }
}

// Widget para mostrar os dados antes de iniciar a batalha
class BattleEmptyState extends StatelessWidget {
  const BattleEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Icon(Icons.catching_pokemon, size: 80, color: Colors.red),
          SizedBox(height: 16),
          Text(
            "Escolha seu Pokémon para iniciar a batalha!",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}

// Widget de resultado da batalha
class BattleResult extends StatelessWidget {
  final String result;

  const BattleResult({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            result == "Você venceu!"
                ? Icons.check
                : result == "Você perdeu!"
                ? Icons.clear
                : Icons.handshake,
            color: result == "Você venceu!"
                ? Colors.green
                : result == "Você perdeu!"
                ? Colors.red
                : Colors.deepOrangeAccent,
          ),
          Text(
            result,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: result == "Você venceu!"
                  ? Colors.green
                  : result == "Você perdeu!"
                  ? Colors.red
                  : Colors.deepOrangeAccent,
            ),
          ),
        ],
      ),
    );
  }
}

// Widget que servirá para exibir os Pokémons que irão batalhar e o resultado da batalha
class BattleView extends StatelessWidget {
  final Pokemon playerPokemon;
  final Pokemon? enemyPokemon;
  final String result;

  const BattleView({
    super.key,
    required this.playerPokemon,
    required this.enemyPokemon,
    required this.result,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Row(
            children: [
              Expanded(
                child: PokemonCard(
                  pokemon: playerPokemon,
                  playerName: "Jogador",
                  mirror: true,
                ),
              ),
              Expanded(
                child: PokemonCard(
                  pokemon: enemyPokemon,
                  playerName: "Computador",
                  mirror: false,
                ),
              ),
            ],
          ),
        ),
        BattleResult(result: result),
      ],
    );
  }
}

//Widget para exibir a batalha ou a mensagem inicial
class BattleArena extends StatelessWidget {
  final Pokemon? playerPokemon;
  final Pokemon? enemyPokemon;
  final String result;

  const BattleArena({
    super.key,
    required this.playerPokemon,
    required this.enemyPokemon,
    required this.result,
  });

  @override
  Widget build(BuildContext context) {
    if (playerPokemon == null) {
      return const BattleEmptyState();
    }

    return BattleView(
      playerPokemon: playerPokemon!,
      enemyPokemon: enemyPokemon,
      result: result,
    );
  }
}

// Botão de escolha de Pokémon
class PokemonOption extends StatelessWidget {
  final bool selected;
  final Pokemon pokemon;
  final Function(Pokemon) onSelected;

  const PokemonOption({
    super.key,
    required this.selected,
    required this.pokemon,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onSelected(pokemon),
      child: Column(
        children: [
          Image.asset(
            selected
                ? "images/pokeball_selected.png"
                : "images/pokeball_unselected.png",
            width: 40,
            height: 40,
          ),
          const SizedBox(height: 4),
          Text(pokemon.nome, style: const TextStyle(fontSize: 18)),
        ],
      ),
    );
  }
}