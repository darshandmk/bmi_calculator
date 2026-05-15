import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const BMICalculatorApp());
}

class BMICalculatorApp extends StatelessWidget {
  const BMICalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "BMI Calculator",
      theme: ThemeData(
        fontFamily: 'Roboto',
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  final nameController = TextEditingController();
  final ageController = TextEditingController();
  final heightController = TextEditingController();
  final weightController = TextEditingController();

  String gender = "Male";
  bool isMetric = true;

  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
  }

  void calculateBMI() {
    if (nameController.text.isEmpty ||
        ageController.text.isEmpty ||
        heightController.text.isEmpty ||
        weightController.text.isEmpty) {
      showError("Please fill all fields");
      return;
    }

    double height;
    double weight;

    try {
      if (isMetric) {
        height = double.parse(heightController.text) / 100;
        weight = double.parse(weightController.text);
      } else {
        height = double.parse(heightController.text) * 0.3048;
        weight = double.parse(weightController.text) * 0.453592;
      }

      if (height <= 0 || weight <= 0) {
        showError("Values must be greater than zero");
        return;
      }

      double bmi = weight / (height * height);

      String result;
      String tip;
      Color color;

      if (bmi < 18.5) {
        result = "Underweight";
        color = Colors.orange;
        tip = "Increase healthy calorie intake and strength training.";
      } else if (bmi < 25) {
        result = "Normal";
        color = Colors.green;
        tip = "Great job! Maintain your healthy lifestyle.";
      } else if (bmi < 30) {
        result = "Overweight";
        color = Colors.deepOrange;
        tip = "Focus on balanced diet and regular exercise.";
      } else {
        result = "Obese";
        color = Colors.red;
        tip = "Consult a health expert and follow a fitness routine.";
      }

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ResultScreen(
            name: nameController.text,
            age: ageController.text,
            gender: gender,
            bmi: bmi,
            result: result,
            color: color,
            tip: tip,
          ),
        ),
      );
    } catch (e) {
      showError("Enter valid numeric values");
    }
  }

  void showError(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: Colors.red,
      ),
    );
  }

  Widget buildTextField({
    required String label,
    required TextEditingController controller,
    required IconData icon,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: TextField(
        controller: controller,
        keyboardType: TextInputType.number,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: Colors.white),
          labelText: label,
          labelStyle: const TextStyle(color: Colors.white70),
          filled: true,
          fillColor: Colors.white.withOpacity(0.15),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xff141E30),
              Color(0xff243B55),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                const SizedBox(height: 20),

                const Text(
                  "BMI Calculator",
                  style: TextStyle(
                    fontSize: 34,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 30),

                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(25),
                    border: Border.all(
                      color: Colors.white24,
                    ),
                  ),
                  child: Column(
                    children: [
                      buildTextField(
                        label: "Enter Name",
                        controller: nameController,
                        icon: Icons.person,
                      ),

                      buildTextField(
                        label: "Enter Age",
                        controller: ageController,
                        icon: Icons.cake,
                      ),

                      buildTextField(
                        label: isMetric
                            ? "Height (cm)"
                            : "Height (ft)",
                        controller: heightController,
                        icon: Icons.height,
                      ),

                      buildTextField(
                        label: isMetric
                            ? "Weight (kg)"
                            : "Weight (lbs)",
                        controller: weightController,
                        icon: Icons.monitor_weight,
                      ),

                      const SizedBox(height: 10),

                      Row(
                        mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            "Metric Units",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                            ),
                          ),
                          Switch(
                            value: isMetric,
                            onChanged: (value) {
                              setState(() {
                                isMetric = value;
                              });
                            },
                          ),
                        ],
                      ),

                      const SizedBox(height: 10),

                      Row(
                        children: [
                          const Text(
                            "Gender:",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                            ),
                          ),

                          Radio(
                            activeColor: Colors.white,
                            value: "Male",
                            groupValue: gender,
                            onChanged: (value) {
                              setState(() {
                                gender = value.toString();
                              });
                            },
                          ),

                          const Text(
                            "Male",
                            style: TextStyle(color: Colors.white),
                          ),

                          Radio(
                            activeColor: Colors.white,
                            value: "Female",
                            groupValue: gender,
                            onChanged: (value) {
                              setState(() {
                                gender = value.toString();
                              });
                            },
                          ),

                          const Text(
                            "Female",
                            style: TextStyle(color: Colors.white),
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),

                      SizedBox(
                        width: double.infinity,
                        height: 55,
                        child: ElevatedButton(
                          onPressed: calculateBMI,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: Colors.black,
                            shape: RoundedRectangleBorder(
                              borderRadius:
                              BorderRadius.circular(18),
                            ),
                          ),
                          child: const Text(
                            "Calculate BMI",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ResultScreen extends StatelessWidget {
  final String name;
  final String age;
  final String gender;
  final double bmi;
  final String result;
  final Color color;
  final String tip;

  const ResultScreen({
    super.key,
    required this.name,
    required this.age,
    required this.gender,
    required this.bmi,
    required this.result,
    required this.color,
    required this.tip,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xff0F2027),
              Color(0xff203A43),
              Color(0xff2C5364),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TweenAnimationBuilder(
                  tween: Tween(begin: 0.0, end: bmi / 40),
                  duration: const Duration(seconds: 2),
                  builder: (context, value, child) {
                    return SizedBox(
                      width: 220,
                      height: 220,
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          CircularProgressIndicator(
                            value: value,
                            strokeWidth: 18,
                            backgroundColor: Colors.white12,
                            valueColor:
                            AlwaysStoppedAnimation(color),
                          ),
                          Center(
                            child: Text(
                              bmi.toStringAsFixed(1),
                              style: const TextStyle(
                                fontSize: 42,
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),

                const SizedBox(height: 30),

                Text(
                  result,
                  style: TextStyle(
                    fontSize: 34,
                    color: color,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                Text(
                  "Name: $name",
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                  ),
                ),

                const SizedBox(height: 10),

                Text(
                  "Age: $age",
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                  ),
                ),

                const SizedBox(height: 10),

                Text(
                  "Gender: $gender",
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                  ),
                ),

                const SizedBox(height: 30),

                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    children: [
                      const Text(
                        "Health Tip",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 10),

                      Text(
                        tip,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: const Icon(Icons.refresh),
                  label: const Text("Calculate Again"),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}