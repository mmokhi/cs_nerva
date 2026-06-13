import 'nerva/english25.dart';

/// Nerva uses the standard 25-word Monero mnemonic. Only the 25-word English
/// list is supported (Wownero's 14-word list was dropped).
List<String> getNervaWordList(String language, {int seedWordsLength = 25}) {
  return EnglishMnemonics25.words;
}
