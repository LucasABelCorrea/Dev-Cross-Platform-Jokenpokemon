import 'package:flutter/material.dart';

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
    const JoKenPokemonApp ({super.key});

    @override
    Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, //Serve para retirar o banner padrão do flutter no debug
      title: "JoKenPokemon",
      theme: ThemeData(useMaterial3: true), //Aqui definimos o tema visual padrão do App (geralmente o Material13)
      home: const JoKenPokemonScreen() //Definimos que a tela inicial será a JoKenPokemonScreen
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange[50],
      body: SafeArea(
        child: Column(
        children: [
          // Cabeçalho
          const PokemonHeader(),

          // Arena
          // O Expanded serve para o widget ocupar 100% da Row ou da Column (no nosso caso, da coluna)
          Expanded(child: Placeholder()), //O Placeholder serve para delimitar um espaço onde terá algum elemento


          Expanded(flex: 2, child: PokemonFooter()) // O flex serve para delimitar quanto espaço o elemento irá ocupar, exemplo, flex: 2 irá ocupar 2
        ]
      )),
    );
  }
}

//Criação de um Stateless para a logo
class PokemonLogo extends StatelessWidget{
  const PokemonLogo ({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding (
      padding: EdgeInsets.symmetric(horizontal: 32), // Aqui definimos que o padding horizontal será simétrico (ou seja, será o mesmo para os dois lados, logo, o espaçamento interno será de 32px para a direita e 32px para a esquerda)
      child: Image.asset("images/logo_pokemon.png", height: 250,)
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
  const PokemonFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center( //Aqui definimos que irá retornar algo centralizado
      child: Text("Escolha seu Pokemón", 
      style: TextStyle(fontSize: 16)), //Criamos um filho para incluir o elemento texto
    );
  }
}

// Criando o card do pokemon
class PokemonCard extends StatelessWidget {
    const PokemonCard({ //Construtor do widget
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
          Flexible( //O flexible utilizado diz ao flutter que esse widget pode crescer ou diminuir para caber no espaço disponível. Ele recebe o
                    //parâmetro flex que define quanto espaço proporcional o widget deve ocupar em relação aos outros.
            flex: 3,
            child: Transform(
              //O Transform está sendo utilizado para espelhar a imagem.
              alignment: Alignment.center,
              transform: Matrix4.rotationY(mirror ? 3.14159 : 0),
              child: Image.asset(pokemon!.foto, fit: BoxFit.contain), //Significa: “Tenho certeza que pokemon não é nulo aqui, então posso acessar .foto sem erro”.
            ),
          ),
          const SizedBox(height: 4),
          Text(
            pokemon!.nome, // A !. garante que nunca será nulo
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          Text(playerName),
       ], // Parei na página 24
    );
  }
}

