import 'package:get/get.dart';
import 'package:flutter/material.dart';

class SymptomsController extends GetxController {
  RxString selectedArea = "".obs;
  RxList<String> symptomsList = <String>[].obs;
  RxList<String> filteredSymptoms = <String>[].obs;
  RxList<String> selectedSymptoms = <String>[].obs;

  // final List<Map<String, dynamic>> bodyParts = [
  //   {"name": "Head", "icon": Icons.tag_faces},
  //   {"name": "Chest", "icon": Icons.monitor_heart},
  //   {"name": "Stomach", "icon": Icons.lunch_dining},
  //   {"name": "Back", "icon": Icons.accessibility_new},
  //   {"name": "Arm", "icon": Icons.pan_tool},
  //   {"name": "Leg", "icon": Icons.directions_walk},
  // ];
  final List<Map<String, dynamic>> bodyParts = [
    {"name": "Head", "icon": Icons.tag_faces},
    {"name": "Chest", "icon": Icons.monitor_heart},
    {"name": "Stomach", "icon": Icons.lunch_dining},
    {"name": "Back", "icon": Icons.accessibility_new},
    {"name": "Arm", "icon": Icons.pan_tool},
    {"name": "Leg", "icon": Icons.directions_walk},
    {"name": "Skin", "icon": Icons.bubble_chart},
    {"name": "General", "icon": Icons.health_and_safety},
  ];

  // Map<String, List<String>> symptomsByArea = {
  //   "Head": [
  //     "Headache",
  //     "Migraine",
  //     "Dizziness",
  //     "Blurred vision",
  //     "Double vision",
  //     "Hearing loss",
  //     "Ear pain",
  //     "Ringing in ears",
  //     "Sinus pressure",
  //     "Nasal congestion",
  //     "Runny nose",
  //     "Sneezing",
  //     "Sore throat",
  //     "Fever",
  //     "Face pain",
  //     "Jaw pain",
  //     "Scalp tenderness",
  //     "Light sensitivity",
  //     "Nausea",
  //     "Vomiting",
  //   ],

  //   "Chest": [
  //     "Chest pain",
  //     "Shortness of breath",
  //     "Chest tightness",
  //     "Heart palpitations",
  //     "Cough",
  //     "Dry cough",
  //     "Wheezing",
  //     "Upper back pain",
  //     "Rib pain",
  //     "Difficulty breathing",
  //     "Fast heartbeat",
  //     "Cold sweat",
  //     "Fatigue",
  //     "Bluish lips",
  //     "Chest burning",
  //     "Sharp stabbing pain",
  //   ],

  //   "Abdomen": [
  //     "Abdominal pain",
  //     "Bloating",
  //     "Nausea",
  //     "Vomiting",
  //     "Diarrhea",
  //     "Constipation",
  //     "Acid reflux",
  //     "Loss of appetite",
  //     "Stomach cramps",
  //     "Gas",
  //     "Indigestion",
  //     "Lower abdominal pain",
  //     "Upper abdominal pain",
  //     "Side abdominal pain",
  //     "Bloody stool",
  //     "Dark stool",
  //   ],

  //   "Back": [
  //     "Lower back pain",
  //     "Upper back pain",
  //     "Stiffness",
  //     "Muscle spasm",
  //     "Burning sensation",
  //     "Numbness",
  //     "Shooting pain to leg",
  //     "Pain worsens with movement",
  //     "Difficulty standing",
  //     "Difficulty bending",
  //     "Back weakness",
  //   ],

  //   "Arm": [
  //     "Arm pain",
  //     "Weakness",
  //     "Tingling",
  //     "Numbness",
  //     "Shoulder pain",
  //     "Elbow pain",
  //     "Wrist pain",
  //     "Finger numbness",
  //     "Swelling",
  //     "Bruising",
  //     "Limited motion",
  //     "Sharp pain",
  //     "Muscle cramps",
  //   ],

  //   "Leg": [
  //     "Leg pain",
  //     "Calf pain",
  //     "Knee pain",
  //     "Ankle pain",
  //     "Foot pain",
  //     "Swelling",
  //     "Numbness",
  //     "Tingling",
  //     "Leg weakness",
  //     "Difficulty walking",
  //     "Muscle cramps",
  //     "Varicose veins",
  //     "Cold feet",
  //     "Burning sensation",
  //   ],

  //   "Skin": [
  //     "Rash",
  //     "Itching",
  //     "Redness",
  //     "Dry skin",
  //     "Peeling",
  //     "Swelling",
  //     "Blisters",
  //     "Skin discoloration",
  //     "Bruising",
  //     "Hives",
  //     "Warm skin",
  //   ],

  //   "General": [
  //     "Fever",
  //     "Fatigue",
  //     "Weakness",
  //     "Sudden weight loss",
  //     "Sudden weight gain",
  //     "Dehydration",
  //     "Night sweats",
  //     "Chills",
  //     "Loss of appetite",
  //     "Body aches",
  //     "Sleep disturbance",
  //     "Joint pain",
  //   ],
  // };
  Map<String, List<String>> symptomsByArea = {
    "Head": [
      "dizziness",
      "diminished_hearing",
      "hoarse_voice",
      "sore_throat",
      "difficulty_speaking",
      "nasal_congestion",
      "lump_in_throat",
      "throat_swelling",
      "headache",
      "migraine",
      "blurred_vision",
      "double_vision",
      "hearing_loss",
      "ear_pain",
      "ringing_in_ears",
      "sinus_pressure",
      "runny_nose",
      "sneezing",
      "face_pain",
      "jaw_pain",
      "light_sensitivity",
    ],

    "Chest": [
      "shortness_of_breath",
      "sharp_chest_pain",
      "chest_tightness",
      "palpitations",
      "irregular_heartbeat",
      "breathing_fast",
      "cough",
      "difficulty_breathing",
      "chest_burning",
      "heart_palpitations",
      "wheezing",
      "dry_cough",
      "fast_heartbeat",
      "cold_sweat",
    ],

    "Stomach": [
      "abdominal_pain",
      "nausea",
      "vomiting",
      "diarrhea",
      "constipation",
      "acid_reflux",
      "stomach_cramps",
      "bloating",
      "gas",
      "indigestion",
      "loss_of_appetite",
      "upper_abdominal_pain",
      "lower_abdominal_pain",
      "bloody_stool",
      "dark_stool",
    ],

    "Back": [
      "lower_back_pain",
      "upper_back_pain",
      "back_pain",
      "back_stiffness",
      "back_weakness",
      "difficulty_standing",
      "difficulty_bending",
      "muscle_spasm",
    ],

    "Arm": [
      "arm_pain",
      "shoulder_pain",
      "wrist_pain",
      "finger_numbness",
      "tingling_in_arm",
      "arm_weakness",
      "elbow_pain",
      "hand_swelling",
    ],

    "Leg": [
      "leg_pain",
      "knee_pain",
      "ankle_pain",
      "foot_pain",
      "swelling_in_leg",
      "varicose_veins",
      "leg_weakness",
      "difficulty_walking",
      "muscle_cramps",
      "cold_feet",
      "tingling_in_leg",
    ],

    "Skin": [
      "rash",
      "itching",
      "hives",
      "skin_discoloration",
      "warm_skin",
      "skin_peeling",
      "blisters",
      "dry_skin",
      "skin_swelling",
      "bruising",
    ],

    "General": [
      "anxiety_and_nervousness",
      "depression",
      "insomnia",
      "fatigue",
      "weakness",
      "night_sweats",
      "chills",
      "sleep_disturbance",
      "body_aches",
      "joint_pain",
      "weight_loss",
      "weight_gain",
      "dehydration",
      "fever",
    ],
  };

  void filterSymptoms(String text) {
    filteredSymptoms.value = symptomsList
        .where((s) => s.toLowerCase().contains(text.toLowerCase()))
        .toList();
  }

  void toggleSymptom(String symptom) {
    if (selectedSymptoms.contains(symptom)) {
      selectedSymptoms.remove(symptom);
    } else {
      selectedSymptoms.add(symptom);
    }
  }

  List<String>? getareasymptoms(name) {
    return symptomsByArea[name];
  }

  void chooseArea(String area) {
    selectedArea.value = area;
    symptomsList.value = symptomsByArea[area] ?? [];
    filteredSymptoms.value = symptomsList;
  }
}
