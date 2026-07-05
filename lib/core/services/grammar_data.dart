import '../../data/models/grammar_model.dart';

/// Real grammar content per language. Language ids match the app-wide
/// convention: 1=French, 2=German, 3=Spanish, 4=Arabic, 5=Chinese.
List<GrammarModel> buildGrammarTopics(String languageId) {
  final data = _kGrammarByLanguage[languageId];
  if (data == null) return [];
  return data
      .map((t) => GrammarModel(
            id: '${languageId}_${t.slug}',
            languageId: languageId,
            title: t.title,
            explanation: t.explanation,
            examples: t.examples,
            exercises: t.exercises,
          ))
      .toList();
}

class _T {
  final String slug;
  final String title;
  final String explanation;
  final List<String> examples;
  final List<String> exercises;
  const _T(this.slug, this.title, this.explanation, this.examples, this.exercises);
}

const Map<String, List<_T>> _kGrammarByLanguage = {
  // French
  '1': [
    _T('gender', 'Nouns & Gender', 'Every French noun is masculine or feminine. The article changes to match: "le/un" for masculine, "la/une" for feminine.',
        ['le café (the coffee - m)', 'la table (the table - f)'],
        ['What gender is "voiture" (car)?', 'Translate "the book" into French.']),
    _T('articles', 'Definite & Indefinite Articles', '"le/la/les" mean "the"; "un/une/des" mean "a/an/some". They must agree with the noun\'s gender and number.',
        ['le chat / les chats (the cat / the cats)', 'un livre / des livres (a book / some books)'],
        ['Choose the right article: ___ maison (house, f).', 'Make "un ami" plural.']),
    _T('present_er', 'Present Tense: -ER Verbs', 'Regular -er verbs like "parler" (to speak) drop -er and add endings: -e, -es, -e, -ons, -ez, -ent.',
        ['Je parle français. (I speak French.)', 'Nous mangeons une pomme. (We eat an apple.)'],
        ['Conjugate "aimer" (to like) for "tu".', 'Translate "They speak Spanish."']),
    _T('adjectives', 'Adjective Agreement', 'Adjectives usually agree in gender and number with the noun: add -e for feminine, -s for plural.',
        ['un grand homme (a tall man)', 'une grande maison (a big house)'],
        ['Make "petit" (small) agree with "la fille".', 'Translate "the tall women".']),
    _T('negation', 'Negation with ne...pas', 'To negate a verb, wrap it with "ne" before and "pas" after: "ne + verb + pas".',
        ['Je ne sais pas. (I don\'t know.)', 'Il ne parle pas anglais. (He doesn\'t speak English.)'],
        ['Negate: "Il parle anglais."', 'Negate: "Nous mangeons."']),
    _T('questions', 'Asking Questions', 'Questions can be formed with "est-ce que" before a statement, or by inverting subject and verb.',
        ['Est-ce que tu viens? (Are you coming?)', 'Parlez-vous français? (Do you speak French?)'],
        ['Turn "Tu aimes le café" into a question.', 'Form a question asking if someone speaks German.']),
  ],
  // German
  '2': [
    _T('gender_articles', 'Noun Gender: der/die/das', 'German nouns are masculine (der), feminine (die), or neuter (das). The article must be memorized with the noun.',
        ['der Tisch (the table - m)', 'die Lampe (the lamp - f)', 'das Book (the book - n)'],
        ['What article goes with "Auto" (car, n)?', 'Translate "the house" (das Haus).']),
    _T('present_tense', 'Present Tense Verbs', 'Regular verbs add endings to the stem: -e, -st, -t, -en, -t, -en (ich/du/er/wir/ihr/sie).',
        ['ich spiele (I play)', 'du spielst (you play)'],
        ['Conjugate "machen" (to do) for "wir".', 'Translate "She plays football."']),
    _T('word_order', 'Verb-Second Word Order', 'In a main clause, the conjugated verb is always the second element, even if something else starts the sentence.',
        ['Heute gehe ich ins Kino. (Today I go to the cinema.)', 'Ich gehe heute ins Kino.'],
        ['Rearrange: "ins Kino / heute / ich / gehe".', 'Start a sentence with "Morgen" and place the verb correctly.']),
    _T('plurals', 'Plural Forms', 'German plurals are often irregular and must be learned with the noun: common endings are -e, -er, -(e)n, -s, or no change.',
        ['das Kind → die Kinder (child → children)', 'die Frau → die Frauen (woman → women)'],
        ['Give the plural of "der Tisch".', 'Give the plural of "das Auto".']),
    _T('modal_verbs', 'Modal Verbs', 'Modal verbs like können (can), müssen (must), and wollen (want) send the main verb to the end of the clause in infinitive form.',
        ['Ich kann Deutsch sprechen. (I can speak German.)', 'Wir müssen jetzt gehen. (We must go now.)'],
        ['Use "wollen" to say "I want to learn German."', 'Use "können" to say "She can swim."']),
    _T('negation', 'Negation: nicht vs kein', 'Use "kein" to negate a noun (like "no/not any"), and "nicht" to negate a verb, adjective, or the whole sentence.',
        ['Ich habe kein Auto. (I have no car.)', 'Ich verstehe das nicht. (I don\'t understand that.)'],
        ['Negate: "Ich habe einen Hund."', 'Negate: "Er singt gut."']),
  ],
  // Spanish
  '3': [
    _T('ser_estar', 'Ser vs Estar', 'Spanish has two verbs for "to be": "ser" for permanent traits, and "estar" for temporary states or location.',
        ['Ella es alta. (She is tall - permanent.)', 'Ella está cansada. (She is tired - temporary.)'],
        ['Choose ser/estar: "El café ___ caliente."', 'Choose ser/estar: "Yo ___ de Pakistán."']),
    _T('present_tense', 'Present Tense: -AR/-ER/-IR Verbs', 'Regular verbs are grouped by their infinitive ending, each with its own set of present-tense endings.',
        ['Yo hablo. (I speak - hablar)', 'Tú comes. (You eat - comer)'],
        ['Conjugate "vivir" (to live) for "nosotros".', 'Translate "They speak English."']),
    _T('gender_articles', 'Gender & Articles', 'Spanish nouns are masculine or feminine, usually shown by the ending (-o/-a) and the article (el/la).',
        ['el gato (the cat - m)', 'la casa (the house - f)'],
        ['Identify the gender of "mesa".', 'Translate "the dog" into Spanish.']),
    _T('adjective_agreement', 'Adjective Agreement', 'Adjectives must match the noun in gender and number, and usually come after the noun.',
        ['un coche rojo (a red car)', 'una casa roja (a red house)'],
        ['Make "alto" agree with "la mujer".', 'Translate "the small houses".']),
    _T('questions', 'Asking Questions', 'Questions are marked with upside-down and regular question marks: ¿...? Word order often stays the same as a statement.',
        ['¿Cómo estás? (How are you?)', '¿Hablas español? (Do you speak Spanish?)'],
        ['Turn "Tú vives aquí" into a question.', 'Ask if someone likes coffee.']),
    _T('negation', 'Negation', 'To negate a Spanish sentence, simply place "no" directly before the verb.',
        ['No hablo francés. (I don\'t speak French.)', 'Ella no come carne. (She doesn\'t eat meat.)'],
        ['Negate: "Él vive en Madrid."', 'Negate: "Nosotros comemos pan."']),
  ],
  // Arabic
  '4': [
    _T('definite_article', 'The Definite Article "ال"', 'Arabic marks definiteness by prefixing "ال" (al-) to a noun. There is no separate word for "a/an" (indefinite is unmarked).',
        ['كتاب (a book) → الكتاب (the book)', 'بيت (a house) → البيت (the house)'],
        ['Add the definite article to "قلم" (pen).', 'Translate "the car" using "سيارة".']),
    _T('gender', 'Noun Gender', 'Arabic nouns are masculine or feminine. Feminine nouns often end in ة (taa marbuta).',
        ['طالب (a male student)', 'طالبة (a female student)'],
        ['Make "معلم" (male teacher) feminine.', 'Identify the gender of "مدرسة" (school).']),
    _T('present_verbs', 'Present Tense Verbs', 'Present-tense verbs use prefixes attached to the verb stem that change depending on the subject (I, you, he, she...).',
        ['أنا أكتب (I write)', 'هي تكتب (She writes)'],
        ['Conjugate "يقرأ" (he reads) for "أنتِ" (you, f).', 'Translate "We study Arabic."']),
    _T('plurals', 'Plural Forms', 'Arabic has sound plurals (regular endings) and broken plurals (an internal vowel change), which must often be memorized individually.',
        ['معلم → معلمون (teacher → teachers, sound)', 'كتاب → كتب (book → books, broken)'],
        ['Give the plural of "طالب" (student).', 'Give the plural of "بيت" (house).']),
    _T('negation', 'Negation', 'Different particles negate different tenses: "لا" for present habitual, "ما" for past, and "لن" for future.',
        ['لا أفهم (I don\'t understand)', 'ما ذهبت (I didn\'t go)'],
        ['Negate the present: "أنا أعرف" (I know).', 'Negate the past: "هو كتب" (he wrote).']),
    _T('word_order', 'Word Order (VSO)', 'Classical/Formal Arabic often uses Verb-Subject-Object order, though Subject-Verb-Object is also common in speech.',
        ['ذهب الولد إلى المدرسة. (The boy went to school. - VSO)', 'الولد ذهب إلى المدرسة. (SVO, also correct.)'],
        ['Rewrite a sentence using VSO order.', 'Identify the subject and verb in a VSO sentence.']),
  ],
  // Chinese
  '5': [
    _T('tense_aspect', 'No Conjugation - Aspect Particles', 'Chinese verbs never conjugate for tense. Time is shown by context or aspect particles like 了 (completed), 在 (ongoing), 过 (past experience).',
        ['我吃了 (I ate / have eaten)', '我在吃 (I am eating)'],
        ['Add 了 to show "she finished eating."', 'Use 过 to say "I have been to China."']),
    _T('measure_words', 'Measure Words (量词)', 'A measure word is required between a number and a noun, and depends on the noun\'s category (e.g. 个, 本, 只).',
        ['一个人 (one person)', '一本书 (one book)'],
        ['Choose the measure word for "猫" (cat, hint: 只).', 'Say "three books" in Chinese.']),
    _T('word_order', 'Word Order (SVO / Topic-Comment)', 'Basic sentences follow Subject-Verb-Object, but Chinese also commonly places the topic first, followed by a comment about it.',
        ['我喜欢咖啡。(I like coffee. - SVO)', '这本书，我看过。(This book, I have read [it]. - topic-comment)'],
        ['Rearrange into topic-comment order: "我 / 那个人 / 认识".', 'Translate "I like tea" using SVO order.']),
    _T('questions', 'Asking Questions', 'A yes/no question is formed by adding 吗 to the end of a statement. Question words like 什么 (what) replace the unknown information directly in place.',
        ['你好吗？(How are you?)', '你叫什么名字？(What is your name?)'],
        ['Turn "你是学生" into a yes/no question with 吗.', 'Ask "What is this?" using 什么.']),
    _T('negation', 'Negation: 不 vs 没', '不 negates general states, habits, and future actions; 没 (or 没有) negates past completed actions or possession.',
        ['我不喜欢咖啡。(I don\'t like coffee.)', '我没去过中国。(I haven\'t been to China.)'],
        ['Negate "他是老师" using 不.', 'Negate "我吃了" using 没.']),
    _T('adjectives', 'Adjectives as Stative Verbs', 'Chinese adjectives act like verbs and don\'t need a separate "to be". They are often paired with 很 (very) even without extra emphasis.',
        ['我很好。(I am [very] well.)', '这个很贵。(This is expensive.)'],
        ['Say "The weather is cold" using 冷 (cold).', 'Say "She is happy" using 高兴 (happy).']),
  ],
};
