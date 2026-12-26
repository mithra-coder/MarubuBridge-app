import 'package:flutter/material.dart';
import '../../../app/theme/app_theme.dart';

class CraftQuizQuestion {
  const CraftQuizQuestion({
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.feedback,
  });

  final String question;
  final List<String> options;
  final int correctIndex;
  final String feedback;
}

class CraftQuizActivity {
  const CraftQuizActivity({
    required this.id,
    required this.title,
    required this.category,
    required this.skillLevel,
    required this.description,
    required this.accentColor,
    required this.icon,
    required this.questions,
  });

  final String id;
  final String title;
  final String category;
  final String skillLevel;
  final String description;
  final Color accentColor;
  final IconData icon;
  final List<CraftQuizQuestion> questions;
}

const List<CraftQuizActivity> kCraftQuizzes = [
  CraftQuizActivity(
    id: 'quiz_1',
    title: 'Korvai Weaving & Natural Dyes',
    category: 'Weaving & Dyes',
    skillLevel: 'Beginner',
    description:
        'Test your understanding of three-shuttle korvai joins and botanical mordanting.',
    accentColor: AppTheme.terracotta,
    icon: Icons.grid_on_rounded,
    questions: [
      CraftQuizQuestion(
        question:
            'How many shuttles do Kanchipuram weavers coordinate in a traditional korvai border join?',
        options: ['One shuttle', 'Two shuttles', 'Three shuttles', 'Five shuttles'],
        correctIndex: 2,
        feedback:
            'Correct! Two weavers operate three shuttles together to interlock contrasting border silk cleanly with the body.',
      ),
      CraftQuizQuestion(
        question:
            'Why is cotton yarn scoured and mordanted with alum before a turmeric dye bath?',
        options: [
          'To bleach the cotton pure white',
          'To help natural plant pigments bond washfast to cellulose fibers',
          'To make the yarn waterproof',
          'To stiffen the thread for embroidery',
        ],
        correctIndex: 1,
        feedback:
            'Alum acts as a natural bridge (mordant) between cellulose fibers and botanical dye molecules.',
      ),
      CraftQuizQuestion(
        question:
            'Which over-dyeing sequence produces a deep forest green from natural materials?',
        options: [
          'Turmeric yellow followed by fermented indigo',
          'Lime juice followed by ash',
          'Beeswax followed by clay',
          'Lac red followed by salt water',
        ],
        correctIndex: 0,
        feedback:
            'Layering warm turmeric yellow with a brief dip in a fermented indigo vat yields rich traditional greens.',
      ),
    ],
  ),
  CraftQuizActivity(
    id: 'quiz_2',
    title: 'Terracotta Clay & Kiln Craft',
    category: 'Pottery',
    skillLevel: 'Beginner',
    description:
        'Check your knowledge of clay conditioning, wheel centering, and wood-ash firing.',
    accentColor: AppTheme.indigoDye,
    icon: Icons.blur_circular_rounded,
    questions: [
      CraftQuizQuestion(
        question:
            'Why do Mannar potters temper riverbed clay with fine sieved river sand?',
        options: [
          'To make the clay heavier',
          'To reduce shrinkage and prevent cracking during kiln firing',
          'To turn the clay bright blue',
          'To replace the need for water',
        ],
        correctIndex: 1,
        feedback:
            'Sand opens the clay body so moisture escapes evenly and vessels survive thermal shock in open kilns.',
      ),
      CraftQuizQuestion(
        question: 'What is the main purpose of spiral wedging before throwing?',
        options: [
          'Removing trapped air pockets and aligning clay particles',
          'Glazing the outside of the pot',
          'Cooling the kiln',
          'Drying the clay completely',
        ],
        correctIndex: 0,
        feedback:
            'Spiral wedging expels air bubbles that could otherwise burst during firing and ensures uniform plasticity.',
      ),
      CraftQuizQuestion(
        question:
            'How do traditional potters seal porous terracotta surfaces without synthetic glazes?',
        options: [
          'Plastic resin coating',
          'Pebble burnishing and controlled smoke/wood-ash reduction',
          'Freezing the vessel overnight',
          'Soaking in vinegar',
        ],
        correctIndex: 1,
        feedback:
            'Burnishing with smooth agate pebbles plus wood-ash smoke reduction seals pores naturally.',
      ),
    ],
  ),
  CraftQuizActivity(
    id: 'quiz_3',
    title: 'Madhubani Motifs & Pigments',
    category: 'Folk Art',
    skillLevel: 'Intermediate',
    description:
        'Explore Mithila Kachni linework, natural binders, and symbolic border geometry.',
    accentColor: AppTheme.leafGreen,
    icon: Icons.palette_rounded,
    questions: [
      CraftQuizQuestion(
        question:
            'Which natural binder is traditionally mixed with mineral pigments in Madhubani art?',
        options: [
          'Neem gum or milk',
          'Acrylic medium',
          'Linseed varnish',
          'Pine tar',
        ],
        correctIndex: 0,
        feedback:
            'Neem gum (or milk) binds ground ochre, indigo, and lampblack gently to handmade cotton paper.',
      ),
      CraftQuizQuestion(
        question: 'What distinguishes the Kachni style of Mithila painting?',
        options: [
          'Thick oil impasto',
          'Fine parallel hatching and delicate linework',
          'Carved woodblock stamping',
          'Molten wax resist',
        ],
        correctIndex: 1,
        feedback:
            'Kachni relies on intricate parallel line hatching rather than solid color blocks (Bharni).',
      ),
    ],
  ),
];
