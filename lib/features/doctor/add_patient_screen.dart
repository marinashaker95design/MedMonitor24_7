import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
class AddPatientScreen extends StatefulWidget {
  const AddPatientScreen({super.key});

  @override
  State<AddPatientScreen> createState() => _AddPatientScreenState();
}

class _AddPatientScreenState extends State<AddPatientScreen> {

  final nameController = TextEditingController();
  final idController = TextEditingController();
  final ageController = TextEditingController();
  final heightController = TextEditingController();
  final weightController = TextEditingController();
  final phoneController = TextEditingController();
  final nurseController = TextEditingController();

  String gender = "Male";
  Future<void> sendPatientRequest() async {
    final url = Uri.parse("http://YOUR_API_URL/api/patient");

    try {
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "name": nameController.text,
          "id": idController.text,
          "age": ageController.text,
          "gender": gender,
          "height": heightController.text,
          "weight": weightController.text,
          "companionPhone": phoneController.text,
          "nurseName": nurseController.text
        }),
      );

      if (!mounted) return;

      if (response.statusCode == 200 || response.statusCode == 201) {
        final responseData = jsonDecode(response.body);
        String status = responseData['status'];
        Navigator.pushNamed(
            context,
            '/patientStatus',
            arguments: status
        );
      }
      else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Failed to send request")),
        );
      }
    } catch (e) {
      print("Error: $e");
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffE9EEF6),

      appBar: AppBar(
        backgroundColor: const Color(0xff6D8FEF),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back,
            color:Colors.white,
          ),
          onPressed: (){
            Navigator.pop(context);
          },
        ),
        centerTitle: true,
        title: const Text(
          "Add patient",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            buildField("Name", nameController),
            buildField("ID", idController),
            buildField("Age", ageController),

            const SizedBox(height: 15),

            const Text(
              "Gender",
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xff2F4F9F)),
            ),

            const SizedBox(height: 10),

            Row(
              children: [

                Checkbox(
                  value: gender == "Male",
                  onChanged: (value) {
                    setState(() {
                      gender = "Male";
                    });
                  },
                ),
                const Text("Male",
                    style: TextStyle(
                        fontSize: 18,
                        color: Color(0xff2F4F9F))),

                const SizedBox(width: 40),

                Checkbox(
                  value: gender == "Female",
                  onChanged: (value) {
                    setState(() {
                      gender = "Female";
                    });
                  },
                ),
                const Text("Female",
                    style: TextStyle(
                        fontSize: 18,
                        color: Color(0xff2F4F9F))),
              ],
            ),

            buildField("Height", heightController),
            buildField("Weight", weightController),
            buildField("Companion Phone", phoneController),
            buildField("Nurse Name", nurseController),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xff6D8FEF),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                onPressed: () {

                  // هنا بعدين هنضيف API
                  sendPatientRequest();
                },
                child: const Text(
                  "Send Request",
                  style: TextStyle(
                      fontSize: 17.54,
                      color: Colors.white,
                      fontWeight: FontWeight.w100),
                ),
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }


  Widget buildField(String title, TextEditingController controller){
    return Padding(
      padding: const EdgeInsets.only(top: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Text(
            title,
            style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xff2F4F9F)),
          ),

          const SizedBox(height: 8),

          TextField(
            controller: controller,
            decoration: InputDecoration(
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: const BorderSide(
                    color: Color(0xff6D8FEF)),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: const BorderSide(
                    color: Color(0xff6D8FEF)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}