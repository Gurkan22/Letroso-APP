import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:math';

final ScrollController _guessesScrollController = ScrollController();

class LetrosoApp extends StatefulWidget {
  const LetrosoApp({Key? key}) : super(key: key);

  @override
  State<LetrosoApp> createState() => _LetrosoAppState();
}

class _LetrosoAppState extends State<LetrosoApp> {
  // Menu
  final TextEditingController _nickController = TextEditingController();
  String? _nickError;
  String _difficulty = 'easy';
  int _maxLetters = 5;
  bool _gameStarted = false;

  // Jogo
  late String _player;
  late String _word;
  late int _attemptsLeft;
  late int _resto;
  List<String> _guesses = [];
  List<List<Color>> _guessColors = [];
  final TextEditingController _guessController = TextEditingController();

  // Palavras exemplo (substitua por uma lista maior se quiser)
  final Map<int, List<String>> _wordsByLength = {
    5: [
      'CASAS',
      'LIVRO',
      'FELIZ',
      'PLANO',
      'GRAMA',
      'TIGRE',
      'BANCO',
      'PRAIA',
      'SALTO',
      'FESTA',
      'SONHO',
      'FORNO',
      'MELAO',
      'RAPAZ',
      'BOLSA',
      'CANTO',
      'DENTE',
      'FAROL',
      'GOLPE',
      'JOGOS',
    ],
    6: [
      'BRINCO',
      'CIDADE',
      'FOLHAS',
      'BARRAS',
      'CAMISA',
      'DANADO',
      'ESCOLA',
      'GAROTO',
      'JARDIM',
      'NAVIOS',
      'OCEANO',
      'QUADRO',
      'RAPIDO',
      'AMIGOS',
      'CASTRO',
      'PAREDE',
      'BONITO',
      'TALHER',
      'MACHOS',
      'FLORAL',
    ],
    7: [
      'AMARELO',
      'BONECAS',
      'GIRAFAS',
      'JANELAS',
      'MORANGO',
      'PIRATAS',
      'QUADROS',
      'RAPIDOS',
      'SABORES',
      'TAPETES',
      'ZEBRADO',
      'CAMINHO',
      'BRINCOS',
      'GAROTAS',
      'PROFETA',
      'ESCOLAS',
      'VESTIDO',
      'AMOROSO',
    ],
    8: [
      'ABACATES',
      'CADERNOS',
      'FANTASMA',
      'JORNADAS',
      'LIMONADA',
      'MORANGOS',
      'NATUREZA',
      'QUADRADO',
      'RAPIDEZA',
      'SABOROSA',
      'CAMINHOS',
      'GAROTONA',
      'FOLHAGEM',
      'ESCOLHER',
      'PLANETAS',
      'FORMIGAS',
      'TAPETADA',
      'VITAMINA',
      'CACHORRO',
      'FANTASIA',
    ],
    9: [
      'BICICLETA',
      'CADERNETA',
      'FANTASMAS',
      'HORIZONTE',
      'LIMONADAS',
      'NATUREZAS',
      'ORQUESTRA',
      'PIRATARIA',
      'QUADRADOS',
      'SABOROSAS',
      'UNIVERSOS',
      'VITAMINAS',
      'CAMINHADA',
      'TAPETARIA',
      'FESTIVAIS',
      'HEROISMOS',
      'TRABALHOS',
    ],
    10: [
      'ABACATEIRO',
      'BICICLETAS',
      'CADERNETAS',
      'HORIZONTES',
      'JORNALISTA',
      'ORQUESTRAS',
      'PIRATARIAS',
      'QUADRILHAS',
      'VITAMINADO',
      'CAMINHADOR',
      'TRABALHADO',
      'APRENDIZADO',
    ],
  };

  int get _maxAttempts {
    switch (_difficulty) {
      case 'easy':
        return 20;
      case 'medium':
        return 15;
      case 'hard':
        return 6;
      default:
        return 15;
    }
  }

  void _startGame() {
    setState(() {
      _player = _nickController.text.trim();
      final words = _wordsByLength[_maxLetters]!;
      _word = words[Random().nextInt(words.length)].toUpperCase();
      _attemptsLeft = _maxAttempts;
      _guesses.clear();
      _guessColors.clear();
      _gameStarted = true;
      _guessController.clear();
    });
  }

  void _newGame() {
    setState(() {
      _gameStarted = false;
      _nickController.clear();
      _guessController.clear();
      _guesses.clear();
      _guessColors.clear();
    });
  }

  void _submitGuess() {
    String guess = _guessController.text.trim().toUpperCase();
    if (guess.length != _maxLetters) return;
    if (_attemptsLeft <= 0) return;

    List<Color> colors = List.filled(_maxLetters, Colors.black);
    List<bool> used = List.filled(_maxLetters, false);
    // Verde: posição correta
    for (int i = 0; i < _maxLetters; i++) {
      if (guess[i] == _word[i]) {
        colors[i] = Colors.green;
        used[i] = true;
      }
    }
    // Amarelo: letra existe mas posição errada
    for (int i = 0; i < _maxLetters; i++) {
      if (colors[i] == Colors.green) continue;
      for (int j = 0; j < _maxLetters; j++) {
        if (!used[j] && guess[i] == _word[j]) {
          colors[i] = Colors.yellow;
          used[j] = true;
          break;
        }
      }
    }
    setState(() {
      _guesses.add(guess);
      _guessColors.add(colors);
      _attemptsLeft--;
      _guessController.clear();
    });
    // Rolar para a última tentativa
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_guessesScrollController.hasClients) {
        _guessesScrollController.animateTo(
          _guessesScrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  Widget _buildMenu() {
    return Scaffold(
      appBar: AppBar(
        title: const Text('LETROSO'),
        backgroundColor: const Color.fromARGB(255, 44, 62, 80),
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset('images/bg.jpg', fit: BoxFit.cover),
          ),
          Center(
            child: SingleChildScrollView(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 900),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18.0,
                    vertical: 12.0,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.65),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const Text(
                        'Apelido do jogador:',
                        style: TextStyle(fontSize: 20),
                      ),
                      TextField(
                        controller: _nickController,
                        maxLength: 20,
                        decoration: InputDecoration(
                          hintText: 'Digite seu apelido',
                          errorText: _nickError,
                          counterText:
                              '', // remove default counter visual if desired
                        ),
                      ),
                      const SizedBox(height: 24),
                      const Text(
                        'Dificuldade:',
                        style: TextStyle(fontSize: 20),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Radio<String>(
                            value: 'easy',
                            groupValue: _difficulty,
                            onChanged: (v) => setState(() => _difficulty = v!),
                            activeColor: Color.fromARGB(255, 44, 62, 80),
                          ),
                          const Text('Easy'),
                          Radio<String>(
                            value: 'medium',
                            groupValue: _difficulty,
                            onChanged: (v) => setState(() => _difficulty = v!),
                            activeColor: Color.fromARGB(255, 44, 62, 80),
                          ),
                          const Text('Medium'),
                          Radio<String>(
                            value: 'hard',
                            groupValue: _difficulty,
                            onChanged: (v) => setState(() => _difficulty = v!),
                            activeColor: Color.fromARGB(255, 44, 62, 80),
                          ),
                          const Text('Hard'),
                        ],
                      ),
                      const SizedBox(height: 24),
                      const Text(
                        'Quantidade de letras:',
                        style: TextStyle(fontSize: 20),
                      ),
                      Wrap(
                        alignment: WrapAlignment.center,
                        spacing: 8,
                        children: List.generate(6, (i) {
                          int val = 5 + i;
                          return Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Radio<int>(
                                value: val,
                                groupValue: _maxLetters,
                                onChanged: (v) =>
                                    setState(() => _maxLetters = v!),
                                activeColor: Color.fromARGB(255, 44, 62, 80),
                              ),
                              Text('$val'),
                            ],
                          );
                        }),
                      ),
                      const SizedBox(height: 24),
                      ElevatedButton(
                        onPressed: () {
                          if (_nickController.text.trim().isNotEmpty) {
                            setState(() {
                              _nickError = null;
                            });
                            _startGame();
                          } else {
                            setState(() {
                              _nickError = 'Insira um apelido';
                            });
                          }
                        },
                        child: const Text(
                          'Iniciar jogo',
                          style: TextStyle(
                            fontSize: 20,
                            color: Color.fromARGB(255, 44, 62, 80),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGame() {
    bool won = _guesses.isNotEmpty && _guesses.last == _word;
    bool lost = _attemptsLeft == 0 && !won;
    return Scaffold(
      appBar: AppBar(
        title: const Text('LETROSO'),
        backgroundColor: const Color.fromARGB(255, 44, 62, 80),
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset('images/bg.jpg', fit: BoxFit.cover),
          ),
          Center(
            child: SingleChildScrollView(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1000),
                child: Container(
                  padding: const EdgeInsets.all(20.0),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.8),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        'Jogador: $_player',
                        style: const TextStyle(fontSize: 20),
                      ),
                      Text(
                        'Tentativas restantes: $_attemptsLeft',
                        style: const TextStyle(fontSize: 20),
                      ),
                      const SizedBox(height: 16),
                      if (!won && !lost)
                        Row(
                          children: [
                            Expanded(
                              child: TextField(
                                controller: _guessController,
                                maxLength: _maxLetters,
                                decoration: InputDecoration(
                                  hintText:
                                      'Digite uma palavra de $_maxLetters letras',
                                ),
                                onSubmitted: (_) => _submitGuess(),
                                inputFormatters: [
                                  // Aceita letras maiúsculas, minúsculas e acentuadas
                                  FilteringTextInputFormatter.allow(
                                    RegExp(r'[a-zA-ZÀ-ÿ]'),
                                  ),
                                ],
                              ),
                            ),
                            ElevatedButton(
                              onPressed: _submitGuess,
                              child: const Text(
                                'Enviar',
                                style: TextStyle(
                                  //fontSize: 20,
                                  color: Color.fromARGB(255, 44, 62, 80),
                                ),
                              ),
                            ),
                          ],
                        ),
                      if (won)
                        Text(
                          'Parabéns! Você acertou a palavra $_word em ${_resto = _maxAttempts - _attemptsLeft} tentativas!',
                          style: const TextStyle(
                            fontSize: 20,
                            color: Colors.green,
                          ),
                        ),
                      if (lost)
                        Text(
                          'Você perdeu! A palavra era $_word.',
                          style: const TextStyle(
                            fontSize: 20,
                            color: Colors.red,
                          ),
                        ),
                      const SizedBox(height: 24),
                      SizedBox(
                        height: 200,
                        child: ListView.builder(
                          controller: _guessesScrollController,
                          itemCount: _guesses.length,
                          itemBuilder: (context, idx) {
                            String guess = _guesses[idx];
                            List<Color> colors = _guessColors[idx];
                            return Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: List.generate(_maxLetters, (i) {
                                return Container(
                                  width: 38,
                                  height: 38,
                                  margin: const EdgeInsets.symmetric(
                                    horizontal: 4,
                                    vertical: 2,
                                  ),
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    color: colors[i],
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(
                                    guess[i],
                                    style: const TextStyle(
                                      fontSize: 22,
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                );
                              }),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 24),
                      Center(
                        child: ElevatedButton(
                          onPressed: _newGame,
                          child: const Text(
                            'Novo',
                            style: TextStyle(
                              fontSize: 20,
                              color: Color.fromARGB(255, 44, 62, 80),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return _gameStarted ? _buildGame() : _buildMenu();
  }
}
