import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Bmi extends StatefulWidget {
  const Bmi({super.key});

  @override
  State<Bmi> createState() => _BmiState();
}

class _BmiState extends State<Bmi> {
  TextEditingController heightcontroller = TextEditingController();
  TextEditingController weightcontroller = TextEditingController();
  String result="";
  void calculatebmi() {
    double height = double.parse(heightcontroller.text)/100; 
    double weight = double.parse(weightcontroller.text);
    double bmi=weight/(height*height);setState(() {result="your bmi is ${bmi.toStringAsFixed(2)}";
      
    });} 
  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                const Color.fromARGB(255, 255, 255, 255),
                const Color.fromARGB(255, 93, 68, 255),
                const Color.fromARGB(255, 39, 41, 176),
              ],
              begin: Alignment.bottomRight,
              end: Alignment.topLeft,
            ),
            borderRadius: BorderRadius.only(bottomRight: Radius.circular(12)),
          ),
          child: Column(
            children: [
              Text(
                "BMI CALCULATOR",
                style:GoogleFonts.oswald(color: Colors.white, fontSize: 40),
              ),
              SizedBox(
                height: 300,
                width: 300,

                child: Card(
                  color: Colors.white,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      children: [
                        TextField(
                          controller: heightcontroller,
                          decoration: InputDecoration(
                            prefixIcon: Icon(Icons.height),
                            fillColor: Colors.blue,
                            filled: true,
                            hintText: "Height (cm)",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(5),
                            ),
                          ),
                        ),
                        SizedBox(height: 20),

                        TextField(
                          controller: weightcontroller,
                          decoration: InputDecoration(
                            prefixIcon: Icon(Icons.monitor_weight),
                            fillColor: Colors.blue,
                            filled: true,
                            hintText: "Weight",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(5),
                            ),
                          ),
                        ),
                        SizedBox(height: 20),

                        GestureDetector(onTap: () {
                          calculatebmi();
                        },
                          child: Container(
                            height: 50,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5),
                              gradient: LinearGradient(
                                colors: [
                                  const Color.fromARGB(255, 33, 166, 243),
                                  const Color.fromARGB(255, 77, 101, 255),
                                  const Color.fromARGB(255, 130, 68, 255),
                                ],
                                begin: Alignment.bottomRight,
                                end: Alignment.bottomLeft,
                              ),
                            ),
                            child: Center(
                              child: Text(
                                "CALCULATE",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                ),
                              ),
                            ),
                          ),
                        ),
                        Text(result)
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
