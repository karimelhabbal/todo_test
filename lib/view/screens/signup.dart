// import 'package:country_code_picker/country_code_picker.dart';
// import 'package:flutter/material.dart';
// import 'package:todo_test/view/screens/home.dart';
// import 'package:todo_test/view/screens/login.dart';

// import '../widgets/custom_button.dart';

// class Signup extends StatelessWidget {
//   const Signup({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Padding(
//         padding: const EdgeInsets.all(8.0),
//         child: ListView(
//           children: [
//             Image.asset('assets/images/image1.png', height: 200),
//             Text('Login ', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),

//             SizedBox(height: 20),
//             TextField(
//               decoration: InputDecoration(
//                 hintText: 'name',
//                 hintStyle: TextStyle(color: Colors.grey),
//                 enabledBorder: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(10),
//                   borderSide: BorderSide(color: Colors.grey.shade400),
//                 ),
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(10),
//                   borderSide: BorderSide(color: Colors.grey.shade400),
//                 ),
//               ),
//             ),
//             SizedBox(height: 20),
//             TextField(
//               keyboardType: TextInputType.phone,
//               decoration: InputDecoration(
//                 hintText: '123 456-7890',
//                 prefixIcon: CountryCodePicker(
//                   padding: EdgeInsets.all(0),
//                   showDropDownButton: true,
//                   initialSelection: 'Eg',
//                   // flagWidth: 30,
//                   flagDecoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(10),
//                     color: Colors.grey,
//                   ),
//                 ),
//                 hintStyle: TextStyle(color: Colors.grey),
//                 enabledBorder: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(10),
//                   borderSide: BorderSide(color: Colors.grey.shade400),
//                 ),
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(10),
//                   borderSide: BorderSide(color: Colors.grey.shade400),
//                 ),
//               ),
//             ),

//             SizedBox(height: 20),
//             TextField(
//               decoration: InputDecoration(
//                 hintText: 'years of experience...',
//                 hintStyle: TextStyle(color: Colors.grey),
//                 enabledBorder: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(10),
//                   borderSide: BorderSide(color: Colors.grey.shade400),
//                 ),
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(10),
//                   borderSide: BorderSide(color: Colors.grey.shade400),
//                 ),
//               ),
//             ),
//             SizedBox(height: 20),
//             TextField(
//               decoration: InputDecoration(
//                 hintText: 'choose experience level',
//                 hintStyle: TextStyle(color: Colors.grey),
//                 enabledBorder: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(10),
//                   borderSide: BorderSide(color: Colors.grey.shade400),
//                 ),
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(10),
//                   borderSide: BorderSide(color: Colors.grey.shade400),
//                 ),
//               ),
//             ),
//             SizedBox(height: 20),
//             TextField(
//               decoration: InputDecoration(
//                 hintText: 'Address...',
//                 hintStyle: TextStyle(color: Colors.grey),
//                 enabledBorder: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(10),
//                   borderSide: BorderSide(color: Colors.grey.shade400),
//                 ),
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(10),
//                   borderSide: BorderSide(color: Colors.grey.shade400),
//                 ),
//               ),
//             ),
//             SizedBox(height: 20),
//             TextField(
//               decoration: InputDecoration(
//                 suffixIcon: InkWell(
//                   child: Icon(Icons.remove_red_eye_outlined, color: Colors.grey),
//                   onTap: () {},
//                 ),
//                 hintText: 'Password...',
//                 hintStyle: TextStyle(color: Colors.grey),
//                 enabledBorder: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(10),
//                   borderSide: BorderSide(color: Colors.grey.shade400),
//                 ),
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(10),
//                   borderSide: BorderSide(color: Colors.grey.shade400),
//                 ),
//               ),
//             ),
//             SizedBox(height: 20),
//             CustomButton(
//               txt: 'Sign up',
//               onPressed: () {
//                 Navigator.of(context).push(MaterialPageRoute(builder: (context) => Home()));
//               },
//             ),
//             SizedBox(height: 20),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Text('Already have any account?', style: TextStyle(color: Colors.grey)),
//                 TextButton(
//                   onPressed: () {
//                     Navigator.of(context).push(MaterialPageRoute(builder: (context) => Login()));
//                   },
//                   child: Text(
//                     'Sign in',
//                     style: TextStyle(
//                       decoration: TextDecoration.underline,
//                       color: Color.fromARGB(255, 73, 36, 222),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

//second

// import 'package:country_code_picker/country_code_picker.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:todo_test/view/screens/home.dart';
// import 'package:todo_test/view/screens/login.dart';
// import '../../controller/auth/auth_cubit.dart';
// import '../widgets/custom_button.dart';

// class Signup extends StatefulWidget {
//   const Signup({super.key});

//   @override
//   State<Signup> createState() => _SignupState();
// }

// class _SignupState extends State<Signup> {
//   final _nameController = TextEditingController();
//   final _phoneController = TextEditingController();
//   final _yearsController = TextEditingController();
//   final _levelController = TextEditingController();
//   final _addressController = TextEditingController();
//   final _passwordController = TextEditingController();
//   String _countryCode = '+20';
//   bool _obscurePassword = true;

//   @override
//   void dispose() {
//     _nameController.dispose();
//     _phoneController.dispose();
//     _yearsController.dispose();
//     _levelController.dispose();
//     _addressController.dispose();
//     _passwordController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: BlocListener<AuthCubit, AuthState>(
//         listener: (context, state) {
//           if (state is AuthSuccess) {
//             Navigator.of(context).pushAndRemoveUntil(
//               MaterialPageRoute(builder: (_) => const Home()),
//               (route) => false,
//             );
//           } else if (state is AuthFailure) {
//             ScaffoldMessenger.of(context).showSnackBar(
//               SnackBar(content: Text(state.error), backgroundColor: Colors.red),
//             );
//           }
//         },
//         child: Padding(
//           padding: const EdgeInsets.all(8.0),
//           child: ListView(
//             children: [
//               Image.asset('assets/images/image1.png', height: 200),
//               const Text('Sign Up', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
//               const SizedBox(height: 20),
//               TextField(
//                 controller: _nameController,
//                 decoration: _inputDecoration('Name'),
//               ),
//               const SizedBox(height: 20),
//               TextField(
//                 controller: _phoneController,
//                 keyboardType: TextInputType.phone,
//                 decoration: _inputDecoration('123 456-7890').copyWith(
//                   prefixIcon: CountryCodePicker(
//                     padding: EdgeInsets.zero,
//                     showDropDownButton: true,
//                     initialSelection: 'EG',
//                     onChanged: (code) => _countryCode = code.dialCode!,
//                     flagDecoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 20),
//               TextField(
//                 controller: _yearsController,
//                 decoration: _inputDecoration('Years of experience...'),
//               ),
//               const SizedBox(height: 20),
//               TextField(
//                 controller: _levelController,
//                 decoration: _inputDecoration('Choose experience level'),
//               ),
//               const SizedBox(height: 20),
//               TextField(
//                 controller: _addressController,
//                 decoration: _inputDecoration('Address...'),
//               ),
//               const SizedBox(height: 20),
//               TextField(
//                 controller: _passwordController,
//                 obscureText: _obscurePassword,
//                 decoration: _inputDecoration('Password...').copyWith(
//                   suffixIcon: InkWell(
//                     child: Icon(
//                       _obscurePassword ? Icons.visibility_off : Icons.visibility,
//                       color: Colors.grey,
//                     ),
//                     onTap: () => setState(() => _obscurePassword = !_obscurePassword),
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 20),
//               BlocBuilder<AuthCubit, AuthState>(
//                 builder: (context, state) {
//                   if (state is AuthLoading) {
//                     return const Center(child: CircularProgressIndicator());
//                   }
//                   return CustomButton(
//                     txt: 'Sign up',
//                     onPressed: () {
//                       context.read<AuthCubit>().signUp(
//                         name: _nameController.text,
//                         phone: '$_countryCode${_phoneController.text}',
//                         password: _passwordController.text,
//                         address: _addressController.text,
//                         experienceYears: _yearsController.text,
//                         experienceLevel: _levelController.text,
//                       );
//                     },
//                   );
//                 },
//               ),
//               const SizedBox(height: 20),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   const Text('Already have an account?', style: TextStyle(color: Colors.grey)),
//                   TextButton(
//                     onPressed: () {
//                       Navigator.of(
//                         context,
//                       ).pushReplacement(MaterialPageRoute(builder: (_) => const Login()));
//                     },
//                     child: const Text(
//                       'Sign in',
//                       style: TextStyle(
//                         decoration: TextDecoration.underline,
//                         color: Color.fromARGB(255, 73, 36, 222),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   InputDecoration _inputDecoration(String hint) => InputDecoration(
//     hintText: hint,
//     hintStyle: const TextStyle(color: Colors.grey),
//     enabledBorder: OutlineInputBorder(
//       borderRadius: BorderRadius.circular(10),
//       borderSide: BorderSide(color: Colors.grey.shade400),
//     ),
//     border: OutlineInputBorder(
//       borderRadius: BorderRadius.circular(10),
//       borderSide: BorderSide(color: Colors.grey.shade400),
//     ),
//   );
// }

import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_test/view/screens/home.dart';
import 'package:todo_test/view/screens/login.dart';
import '../../controller/auth/auth_cubit.dart';
import '../widgets/custom_button.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  // final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _yearsController = TextEditingController();
  final _levelController = TextEditingController();
  final _addressController = TextEditingController();
  final _passwordController = TextEditingController();
  String _countryCode = '+20';
  bool _obscurePassword = true;

  @override
  void dispose() {
    _nameController.dispose();
    // _emailController.dispose();
    _phoneController.dispose();
    _yearsController.dispose();
    _levelController.dispose();
    _addressController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _onSignUp() {
    if (_formKey.currentState!.validate()) {
      context.read<AuthCubit>().signUp(
        name: _nameController.text.trim(),
        // email: _emailController.text.trim(),
        password: _passwordController.text,
        phone: '$_countryCode${_phoneController.text.trim()}',
        address: _addressController.text.trim(),
        experienceYears: _yearsController.text.trim(),
        experienceLevel: _levelController.text.trim(),
      );
    }
  }

  String? _validateEmail(String? value) {
    if (value == null || value.isEmpty) return 'Email is required';
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value)) return 'Enter a valid email';
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocListener<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is AuthSuccess) {
            Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(builder: (_) => const Home()),
              (route) => false,
            );
          } else if (state is AuthFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.error), backgroundColor: Colors.red),
            );
          }
        },
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Form(
            key: _formKey,
            child: ListView(
              children: [
                Image.asset('assets/images/image1.png', height: 200),
                const Text('Sign Up', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 20),

                TextFormField(
                  controller: _nameController,
                  validator: (v) => v!.trim().isEmpty ? 'Name is required' : null,
                  decoration: _inputDecoration('Name'),
                ),
                const SizedBox(height: 20),

                TextFormField(
                  // controller: _emailController,
                  validator: _validateEmail,
                  keyboardType: TextInputType.emailAddress,
                  decoration: _inputDecoration('Email'),
                ),
                const SizedBox(height: 20),

                TextFormField(
                  controller: _phoneController,
                  validator: (v) {
                    if (v!.trim().isEmpty) return 'Phone is required';
                    if (v.length < 9) return 'Enter valid phone number';
                    return null;
                  },
                  keyboardType: TextInputType.phone,
                  decoration: _inputDecoration('123 456-7890').copyWith(
                    prefixIcon: CountryCodePicker(
                      padding: EdgeInsets.zero,
                      showDropDownButton: true,
                      initialSelection: 'EG',
                      onChanged: (code) => _countryCode = code.dialCode!,
                      flagDecoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                TextFormField(
                  controller: _yearsController,
                  validator: (v) {
                    if (v!.trim().isEmpty) return 'Years of experience required';
                    if (int.tryParse(v) == null) return 'Enter a valid number';
                    return null;
                  },
                  keyboardType: TextInputType.number,
                  decoration: _inputDecoration('Years of experience...'),
                ),
                const SizedBox(height: 20),

                TextFormField(
                  controller: _levelController,
                  validator: (v) => v!.trim().isEmpty ? 'Experience level required' : null,
                  decoration: _inputDecoration('Choose experience level'),
                ),
                const SizedBox(height: 20),

                TextFormField(
                  controller: _addressController,
                  validator: (v) => v!.trim().isEmpty ? 'Address is required' : null,
                  decoration: _inputDecoration('Address...'),
                ),
                const SizedBox(height: 20),

                TextFormField(
                  controller: _passwordController,
                  obscureText: _obscurePassword,
                  validator: (v) {
                    if (v!.isEmpty) return 'Password is required';
                    if (v.length < 6) return 'Password must be 6+ characters';
                    return null;
                  },
                  decoration: _inputDecoration('Password...').copyWith(
                    suffixIcon: InkWell(
                      child: Icon(
                        _obscurePassword ? Icons.visibility_off : Icons.visibility,
                        color: Colors.grey,
                      ),
                      onTap: () => setState(() => _obscurePassword = !_obscurePassword),
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                BlocBuilder<AuthCubit, AuthState>(
                  builder: (context, state) {
                    if (state is AuthLoading) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    return CustomButton(txt: 'Sign up', onPressed: _onSignUp);
                  },
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('Already have an account?', style: TextStyle(color: Colors.grey)),
                    TextButton(
                      onPressed: () => Navigator.of(
                        context,
                      ).pushReplacement(MaterialPageRoute(builder: (_) => const Login())),
                      child: const Text(
                        'Sign in',
                        style: TextStyle(
                          decoration: TextDecoration.underline,
                          color: Color.fromARGB(255, 73, 36, 222),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String hint) => InputDecoration(
    hintText: hint,
    hintStyle: const TextStyle(color: Colors.grey),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: const BorderSide(color: Colors.red),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: const BorderSide(color: Colors.red, width: 2),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide(color: Colors.grey.shade400),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: const BorderSide(color: Color.fromARGB(255, 73, 36, 222), width: 2),
    ),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide(color: Colors.grey.shade400),
    ),
  );
}
