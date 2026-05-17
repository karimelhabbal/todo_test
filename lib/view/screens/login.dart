// import 'package:flutter/material.dart';

// import 'package:country_code_picker/country_code_picker.dart';
// import 'package:todo_test/view/screens/signup.dart';

// import '../widgets/custom_button.dart';

// class Login extends StatelessWidget {
//   const Login({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Padding(
//         padding: const EdgeInsets.all(8.0),
//         child: ListView(
//           children: [
//             Image.asset('assets/images/image1.png'),
//             Text('Login ', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),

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
//                   flagDecoration: BoxDecoration(borderRadius: BorderRadius.circular(10), color: Colors.grey),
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
//             CustomButton(txt: 'Sign In', onPressed: () {}),
//             SizedBox(height: 20),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Text('Didn\'t have any account?', style: TextStyle(color: Colors.grey)),
//                 TextButton(
//                   onPressed: () {
//                     Navigator.of(context).push(MaterialPageRoute(builder: (context) => Signup()));
//                   },
//                   child: Text(
//                     'Sign Up here',
//                     style: TextStyle(decoration: TextDecoration.underline, color: Color.fromARGB(255, 73, 36, 222)),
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

// second

// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:country_code_picker/country_code_picker.dart';
// import 'package:todo_test/view/screens/home.dart';
// import 'package:todo_test/view/screens/signup.dart';
// import '../../controller/auth/auth_cubit.dart';
// import '../widgets/custom_button.dart';

// class Login extends StatefulWidget {
//   const Login({super.key});

//   @override
//   State<Login> createState() => _LoginState();
// }

// class _LoginState extends State<Login> {
//   final _phoneController = TextEditingController();
//   final _passwordController = TextEditingController();
//   String _countryCode = '+20';
//   bool _obscurePassword = true;

//   @override
//   void dispose() {
//     _phoneController.dispose();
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
//               const Text('Login', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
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
//                     txt: 'Sign In',
//                     onPressed: () {
//                       context.read<AuthCubit>().signIn(
//                         phone: '$_countryCode${_phoneController.text}',
//                         password: _passwordController.text,
//                       );
//                     },
//                   );
//                 },
//               ),
//               const SizedBox(height: 20),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   const Text("Didn't have any account?", style: TextStyle(color: Colors.grey)),
//                   TextButton(
//                     onPressed: () {
//                       Navigator.of(
//                         context,
//                       ).pushReplacement(MaterialPageRoute(builder: (_) => const Signup()));
//                     },
//                     child: const Text(
//                       'Sign Up here',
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

//third

// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:country_code_picker/country_code_picker.dart';
// import 'package:todo_test/view/screens/home.dart';
// import 'package:todo_test/view/screens/signup.dart';
// import '../../controller/auth/auth_cubit.dart';
// import '../widgets/custom_button.dart';

// class Login extends StatefulWidget {
//   const Login({super.key});

//   @override
//   State<Login> createState() => _LoginState();
// }

// class _LoginState extends State<Login> {
//   final _formKey = GlobalKey<FormState>();
//   final _phoneController = TextEditingController();
//   final _passwordController = TextEditingController();
//   String _countryCode = '+20';
//   bool _obscurePassword = true;

//   @override
//   void dispose() {
//     _phoneController.dispose();
//     _passwordController.dispose();
//     super.dispose();
//   }

//   void _onSignIn() {
//     if (_formKey.currentState!.validate()) {
//       context.read<AuthCubit>().signIn(
//         phone: '$_countryCode${_phoneController.text.trim()}',
//         password: _passwordController.text,
//       );
//     }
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
//           child: Form(
//             key: _formKey,
//             child: ListView(
//               children: [
//                 Image.asset('assets/images/image1.png', height: 200),
//                 const Text('Login', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
//                 const SizedBox(height: 20),

//                 // Phone Field
//                 TextFormField(
//                   controller: _phoneController,
//                   validator: (v) {
//                     if (v!.trim().isEmpty) return 'Phone is required';
//                     if (v.trim().length < 9) return 'Enter valid phone number';
//                     if (!RegExp(r'^[0-9]+$').hasMatch(v.trim())) {
//                       return 'Phone must contain numbers only';
//                     }
//                     return null;
//                   },
//                   keyboardType: TextInputType.phone,
//                   decoration: _inputDecoration('123 456-7890').copyWith(
//                     prefixIcon: CountryCodePicker(
//                       padding: EdgeInsets.zero,
//                       showDropDownButton: true,
//                       initialSelection: 'EG',
//                       onChanged: (code) => _countryCode = code.dialCode!,
//                       flagDecoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(10),
//                       ),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 20),

//                 // Password Field
//                 TextFormField(
//                   controller: _passwordController,
//                   obscureText: _obscurePassword,
//                   validator: (v) {
//                     if (v!.isEmpty) return 'Password is required';
//                     if (v.length < 6) return 'Password must be 6+ characters';
//                     return null;
//                   },
//                   decoration: _inputDecoration('Password...').copyWith(
//                     suffixIcon: InkWell(
//                       child: Icon(
//                         _obscurePassword ? Icons.visibility_off : Icons.visibility,
//                         color: Colors.grey,
//                       ),
//                       onTap: () => setState(() => _obscurePassword = !_obscurePassword),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 20),

//                 BlocBuilder<AuthCubit, AuthState>(
//                   builder: (context, state) {
//                     if (state is AuthLoading) {
//                       return const Center(child: CircularProgressIndicator());
//                     }
//                     return CustomButton(txt: 'Sign In', onPressed: _onSignIn);
//                   },
//                 ),
//                 const SizedBox(height: 20),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     const Text("Didn't have an account?", style: TextStyle(color: Colors.grey)),
//                     TextButton(
//                       onPressed: () => Navigator.of(
//                         context,
//                       ).pushReplacement(MaterialPageRoute(builder: (_) => const Signup())),
//                       child: const Text(
//                         'Sign Up here',
//                         style: TextStyle(
//                           decoration: TextDecoration.underline,
//                           color: Color.fromARGB(255, 73, 36, 222),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   InputDecoration _inputDecoration(String hint) => InputDecoration(
//     hintText: hint,
//     hintStyle: const TextStyle(color: Colors.grey),
//     errorBorder: OutlineInputBorder(
//       borderRadius: BorderRadius.circular(10),
//       borderSide: const BorderSide(color: Colors.red),
//     ),
//     focusedErrorBorder: OutlineInputBorder(
//       borderRadius: BorderRadius.circular(10),
//       borderSide: const BorderSide(color: Colors.red, width: 2),
//     ),
//     enabledBorder: OutlineInputBorder(
//       borderRadius: BorderRadius.circular(10),
//       borderSide: BorderSide(color: Colors.grey.shade400),
//     ),
//     focusedBorder: OutlineInputBorder(
//       borderRadius: BorderRadius.circular(10),
//       borderSide: const BorderSide(color: Color.fromARGB(255, 73, 36, 222), width: 2),
//     ),
//     border: OutlineInputBorder(
//       borderRadius: BorderRadius.circular(10),
//       borderSide: BorderSide(color: Colors.grey.shade400),
//     ),
//   );
// }

//final

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:country_code_picker/country_code_picker.dart';
import 'package:todo_test/view/screens/home.dart';
import 'package:todo_test/view/screens/signup.dart';
import '../../controller/auth/auth_cubit.dart';
import '../widgets/custom_button.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final _formKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  String _countryCode = '+20';
  bool _obscurePassword = true;

  @override
  void dispose() {
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _onSignIn() {
    if (_formKey.currentState!.validate()) {
      // نشيل الصفر من أول الرقم لو موجود
      String phoneNumber = _phoneController.text.trim();
      if (phoneNumber.startsWith('0')) {
        phoneNumber = phoneNumber.substring(1);
      }

      final fullPhone = '$_countryCode$phoneNumber';
      debugPrint('Trying to login with: $fullPhone'); // للديبج

      // context.read<AuthCubit>().signIn(
      //   phone: fullPhone,
      //   password: _passwordController.text,
      // );
      context.read<AuthCubit>().signIn(phone: fullPhone, password: _passwordController.text);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is AuthFailure) {
            // ده اللي بيعرض الـ Error
            ScaffoldMessenger.of(context).clearSnackBars();
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.error),
                backgroundColor: Colors.red,
                duration: const Duration(seconds: 3),
                behavior: SnackBarBehavior.floating,
              ),
            );
          }
          if (state is AuthSuccess) {
            Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(builder: (_) => const Home()),
              (route) => false,
            );
          }
        },
        builder: (context, state) {
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: Form(
              key: _formKey,
              child: ListView(
                children: [
                  Image.asset('assets/images/image1.png', height: 200),
                  const Text('Login', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 20),
                  TextFormField(
                    controller: _phoneController,
                    validator: (v) {
                      if (v == null || v.trim().isEmpty) {
                        return 'Phone is required';
                      }
                      if (v.trim().length < 9) {
                        return 'Enter valid phone number';
                      }
                      if (!RegExp(r'^[0-9]+$').hasMatch(v.trim())) {
                        return 'Phone must contain numbers only';
                      }
                      return null;
                    },
                    keyboardType: TextInputType.phone,
                    decoration: _inputDecoration('123 456-7890').copyWith(
                      prefixIcon: CountryCodePicker(
                        padding: EdgeInsets.zero,
                        showDropDownButton: true,
                        initialSelection: 'EG',
                        onChanged: (code) => _countryCode = code.dialCode!,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  TextFormField(
                    controller: _passwordController,
                    obscureText: _obscurePassword,
                    validator: (v) {
                      if (v == null || v.isEmpty) return 'Password is required';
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
                  if (state is AuthLoading)
                    const Center(child: CircularProgressIndicator())
                  else
                    CustomButton(txt: 'Sign In', onPressed: _onSignIn),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("Didn't have an account?", style: TextStyle(color: Colors.grey)),
                      TextButton(
                        onPressed: () => Navigator.of(
                          context,
                        ).pushReplacement(MaterialPageRoute(builder: (_) => const Signup())),
                        child: const Text(
                          'Sign Up here',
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
          );
        },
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
