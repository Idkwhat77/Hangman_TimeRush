import 'dart:math';
import 'dart:io';

class WordHandler {

  static const List<String> words = [
    "BANANA", "APPLE", "EAR", "BLUE", "DESTRUCTION", "CAT"
  ];

  String letterSpace = '';
  int lettersUsed = 0;
  int lives = 6;
  int loopCheck = 0;
  String letterGuess = '';
  String randomWord = '';
  List<String> guessedLetters = []; // Track guessed letters

  void getRandomWord() {
    final random = Random();
    final randomIndex = random.nextInt(words.length);
    this.randomWord = words[randomIndex];
  }

  void letterAppend() {
    letterGuess = ''; // Reset first
    for (int i = 0; i < randomWord.length; i++) {
      letterGuess += "*";
    }
  }
}

void main() {
  WordHandler wordhandler = WordHandler();
  wordhandler.getRandomWord();
  wordhandler.letterAppend();
  print("Word: ${wordhandler.randomWord}");
  print("Progress: ${wordhandler.letterGuess}");
  print("Welcome to hangman, let's start playing!");

  while (wordhandler.letterGuess != wordhandler.randomWord) {
    stdout.write("Enter a letter: ");
    String? input = stdin.readLineSync();
    
    if (input != null && input.length == 1) {
      // Check if input is a letter (a-z or A-Z)
      if (RegExp(r'^[a-zA-Z]$').hasMatch(input)) {
        String upperInput = input.toUpperCase();
        
        // Check if letter was already guessed
        if (wordhandler.guessedLetters.contains(upperInput)) {
          print("You already guessed '$upperInput'! Try a different letter.");
          print("Guessed letters: ${wordhandler.guessedLetters.join(', ')}");
          continue;
        }
        
        // Add to guessed letters
        wordhandler.guessedLetters.add(upperInput);
        print("Valid letter: $upperInput");
        
        // Check if the letter is in the random word
        if (wordhandler.randomWord.contains(upperInput)) {
          print("Correct! The letter '$upperInput' is in the word.");
          
          // Update letterGuess to reveal the correct letters
          String newLetterGuess = '';
          for (int i = 0; i < wordhandler.randomWord.length; i++) {
            if (wordhandler.randomWord[i] == upperInput) {
              newLetterGuess += upperInput;
            } else {
              newLetterGuess += wordhandler.letterGuess[i];
            }
          }
          wordhandler.letterGuess = newLetterGuess;
          print("Current progress: ${wordhandler.letterGuess}");
          
        } else {
          print("Wrong! The letter '$upperInput' is not in the word.");
          wordhandler.lives--;
          print("Lives remaining: ${wordhandler.lives}");
          
          if (wordhandler.lives <= 0) {
            print("Game Over! The word was: ${wordhandler.randomWord}");
            break;
          }
        }
        
        print("Guessed letters: ${wordhandler.guessedLetters.join(', ')}");
        
      } else {
        print("Please enter only letters!");
      }
    } else {
      print("Please enter exactly one character!");
    }
  }
  
  if (wordhandler.letterGuess == wordhandler.randomWord) {
    print("Congratulations! You won! The word was: ${wordhandler.randomWord}");
  }
}