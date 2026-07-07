// import 'package:flutter/material.dart';

// class LupaPasswordPage extends StatefulWidget {
//   const LupaPasswordPage({Key? key}) : super(key: key);

//   @override
//   _LupaPasswordPageState createState() => _LupaPasswordPageState();
// }

// class _LupaPasswordPageState extends State<LupaPasswordPage> {
//   final _formKey = GlobalKey<FormState>();
//   bool _isLoading = false;

//   final _emailTextboxController = TextEditingController();

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       extendBodyBehindAppBar: true,
//       appBar: AppBar(
//         backgroundColor: Colors.transparent,
//         elevation: 0,
//         iconTheme: const IconThemeData(color: Colors.black), 
//       ),
//       body: Stack(
//         children: [
//           Container(
//             decoration: const BoxDecoration(
//               image: DecorationImage(
//                 image: AssetImage('assets/images/gedung_a.png'),
//                 fit: BoxFit.cover,
//               ),
//             ),
//             child: Container(
//               color: Colors.white.withOpacity(0.4),
//             ),
//           ),
          
//           Center(
//             child: SingleChildScrollView(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   const Text(
//                     "Forgot Password",
//                     style: TextStyle(
//                       fontSize: 32,
//                       fontWeight: FontWeight.w900,
//                       color: Colors.black,
//                       shadows: [
//                         Shadow(color: Colors.white, blurRadius: 10)
//                       ]
//                     ),
//                   ),
//                   const SizedBox(height: 20),
                  
//                   Container(
//                     margin: const EdgeInsets.symmetric(horizontal: 30),
//                     padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(15),
//                       boxShadow: const [
//                         BoxShadow(
//                           color: Colors.black26,
//                           blurRadius: 10,
//                           offset: Offset(0, 5),
//                         )
//                       ],
//                     ),
//                     child: Form(
//                       key: _formKey,
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           _emailTextField(),
//                           const SizedBox(height: 25),
//                           _buttonKirim(),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _emailTextField() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text(
//           "Email:",
//           style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
//         ),
//         const SizedBox(height: 5),
//         TextFormField(
//           decoration: InputDecoration(
//             hintText: "*****.stu@pnc.ac.id",
//             hintStyle: const TextStyle(color: Colors.grey),
//             filled: true,
//             fillColor: Colors.grey[300],
//             contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
//             border: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(10),
//               borderSide: BorderSide.none,
//             ),
//           ),
//           keyboardType: TextInputType.emailAddress,
//           controller: _emailTextboxController,
//           validator: (value) {
//             if (value == null || value.isEmpty) {
//               return "Email harus diisi";
//             }
//             if (!value.endsWith('.stu@pnc.ac.id')) {
//               return "Gunakan email berakhiran .stu@pnc.ac.id";
//             }
//             return null;
//           },
//         ),
//       ],
//     );
//   }

//   Widget _buttonKirim() {
//     return SizedBox(
//       width: double.infinity, 
//       height: 45,
//       child: ElevatedButton(
//         style: ElevatedButton.styleFrom(
//           backgroundColor: Colors.orange,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(10), 
//           ),
//         ),
//         onPressed: _isLoading
//             ? null
//             : () {
//                 var validate = _formKey.currentState!.validate();
//                 if (validate) {
//                   _submit();
//                 }
//               },
//         child: _isLoading
//             ? const SizedBox(
//                 height: 20,
//                 width: 20,
//                 child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
//               )
//             : const Text(
//                 "Send Instruction",
//                 style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.white),
//               ),
//       ),
//     );
//   }

//   void _submit() async {
//     FocusScope.of(context).unfocus();
    
//     setState(() {
//       _isLoading = true;
//     });

//     await Future.delayed(const Duration(seconds: 2));

//     setState(() {
//       _isLoading = false;
//     });

//     if (mounted) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text("Instruksi telah dikirim ke email Anda."),
//           backgroundColor: Colors.green,
//         ),
//       );
//       Navigator.pop(context);
//     }
//   }
// }