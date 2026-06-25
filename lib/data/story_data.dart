import '../models/story_model.dart';
import '../models/quiz_model.dart';

final List<StoryModel> stories = [
  // STORY 1
  StoryModel(
    title: "Pip's Lost Gear",
    story:
        "Once upon a time, a clever little robot named Pip lost his shiny blue gear in the Whispering Woods. He searched near rivers, under trees and beside rocks. Finally, a friendly squirrel helped Pip find the gear under a mushroom. Pip thanked the squirrel happily.",
    quiz: QuizModel(
      question: "What colour was Pip's lost gear?",
      options: [
        "Red",
        "Green",
        "Blue",
        "Yellow",
      ],
      answer: "Blue",
    ),
  ),

  // STORY 2
  StoryModel(
    title: "Luna and the Magic Flower",
    story:
        "Luna was a curious little girl who loved exploring nature. One morning, she found a glowing flower in the forest. When she touched it, tiny butterflies appeared and danced around her. Luna followed them and discovered a beautiful hidden garden. She promised to protect the magical place forever.",
    quiz: QuizModel(
      question: "What did Luna find in the forest?",
      options: [
        "A treasure chest",
        "A glowing flower",
        "A bird",
        "A robot",
      ],
      answer: "A glowing flower",
    ),
  ),

  // STORY 3
  StoryModel(
    title: "Max the Brave Penguin",
    story:
        "Max was a small penguin who lived on an icy island. One day, a strong storm separated him from his family. Even though he was scared, Max followed the stars at night and kept moving forward. After a long journey, he found his family waiting for him. Everyone cheered for brave Max.",
    quiz: QuizModel(
      question: "How did Max find his way home?",
      options: [
        "By following the stars",
        "By riding a boat",
        "By asking a whale",
        "By flying",
      ],
      answer: "By following the stars",
    ),
  ),

  // STORY 4
  StoryModel(
    title: "Robo and the Rainbow Bridge",
    story:
        "Robo was a helpful robot who loved fixing things. One day, a rainbow bridge in the sky broke apart. Robo gathered colorful pieces from around the town and carefully repaired the bridge. Soon, the rainbow shined brighter than ever. The townspeople thanked Robo for his kindness.",
    quiz: QuizModel(
      question: "What did Robo repair?",
      options: [
        "A house",
        "A car",
        "A rainbow bridge",
        "A school",
      ],
      answer: "A rainbow bridge",
    ),
  ),
];