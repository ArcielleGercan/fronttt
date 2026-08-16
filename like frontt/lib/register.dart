import 'audio_service.dart';
import 'package:flutter/material.dart';
import 'login.dart';
import 'admin_auth_gate.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'config.dart';
import 'loading_page.dart';

part 'register_page_dialogs.dart';
part 'register_page_api.dart';
part 'register_page_content.dart';
part 'register_page_supporting_widgets.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage>
    with TickerProviderStateMixin {
  int step = 0;

  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final TextEditingController schoolController = TextEditingController();

  String? selectedAvatar;
  String? selectedAge;
  String? selectedCategory;
  String? selectedStudentCategory;
  String? selectedSex;
  String? selectedRegionId;
  String? selectedProvinceId;
  String? selectedCityId;
  String? selectedRegionName;
  String? selectedProvinceName;
  String? selectedCityName;

  bool usernameError = false;
  bool passwordError = false;
  bool confirmPasswordError = false;
  bool schoolError = false;
  bool ageError = false;
  bool avatarError = false;
  bool categoryError = false;
  bool studentCategoryError = false;
  bool sexError = false;
  bool regionError = false;
  bool provinceError = false;
  bool cityError = false;

  bool hidePassword = true;
  bool hideConfirmPassword = true;
  bool _hasFormChanged = false;

  List<Map<String, String>> region = [];
  List<Map<String, String>> province = [];
  List<Map<String, String>> city = [];

  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;
  late AnimationController _buttonScaleController;
  late Animation<double> _buttonScale;

  bool get _isMobile => MediaQuery.of(context).size.width < 600;

  @override
  void initState() {
    super.initState();
    usernameController
        .addListener(() => setState(() => _hasFormChanged = true));
    passwordController
        .addListener(() => setState(() => _hasFormChanged = true));
    confirmPasswordController
        .addListener(() => setState(() => _hasFormChanged = true));
    schoolController
        .addListener(() => setState(() => _hasFormChanged = true));

    _fadeController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 300));
    _fadeAnimation =
        CurvedAnimation(parent: _fadeController, curve: Curves.easeIn);

    _buttonScaleController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 150));
    _buttonScale = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(
          parent: _buttonScaleController, curve: Curves.easeInOut),
    );

    fetchRegions();
    _fadeController.forward();
  }

  @override
  void dispose() {
    usernameController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    schoolController.dispose();
    _fadeController.dispose();
    _buttonScaleController.dispose();
    super.dispose();
  }

  void _clearErrors() {
    setState(() {
      usernameError = false;
      passwordError = false;
      confirmPasswordError = false;
      schoolError = false;
      ageError = false;
      avatarError = false;
      categoryError = false;
      studentCategoryError = false;
      sexError = false;
      regionError = false;
      provinceError = false;
      cityError = false;
    });
  }

  void _playClickSound() async {
    try {
      await AudioService().playClickSound();
    } catch (e) {
      debugPrint('Click sound error: $e');
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message), backgroundColor: Colors.red));
  }

  String? _validateUsername(String username) {
    if (username.length < 3) return 'Username must be at least 3 characters';
    if (username.length > 20)
      return 'Username must not exceed 20 characters';
    if (!RegExp(r'^[a-zA-Z0-9_]+$').hasMatch(username))
      return 'Username can only contain letters, numbers, and underscores';
    return null;
  }

  String? _validatePassword(String password) {
    if (password.length < 8)
      return 'Password must be at least 8 characters';
    if (!password.contains(RegExp(r'[A-Z]')))
      return 'Password must contain at least one uppercase letter';
    if (!password.contains(RegExp(r'[a-z]')))
      return 'Password must contain at least one lowercase letter';
    if (!password.contains(RegExp(r'[0-9]')))
      return 'Password must contain at least one number';
    if (!password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]')))
      return 'Password must contain at least one special character';
    return null;
  }

  String? _validateSchool(String school) {
    if (school.length < 3) return 'School name must be at least 3 characters';
    if (school.length > 100) return 'School name is too long';
    return null;
  }

  bool _validateStep1() {
    _clearErrors();
    bool hasError = false;
    if (usernameController.text.trim().isEmpty) {
      setState(() => usernameError = true);
      hasError = true;
    }
    if (passwordController.text.isEmpty) {
      setState(() => passwordError = true);
      hasError = true;
    }
    if (confirmPasswordController.text.isEmpty) {
      setState(() => confirmPasswordError = true);
      hasError = true;
    }
    if (selectedAge == null) {
      setState(() => ageError = true);
      hasError = true;
    }
    if (selectedSex == null) {
      setState(() => sexError = true);
      hasError = true;
    }
    if (selectedAvatar == null) {
      setState(() => avatarError = true);
      hasError = true;
    }
    if (hasError) {
      _showError('Please fill in all required fields');
      return false;
    }
    String? usernameErrorMsg =
        _validateUsername(usernameController.text);
    if (usernameErrorMsg != null) {
      setState(() => usernameError = true);
      _showError(usernameErrorMsg);
      return false;
    }
    String? passwordErrorMsg =
        _validatePassword(passwordController.text);
    if (passwordErrorMsg != null) {
      setState(() => passwordError = true);
      _showError(passwordErrorMsg);
      return false;
    }
    if (passwordController.text != confirmPasswordController.text) {
      setState(() {
        passwordError = true;
        confirmPasswordError = true;
      });
      _showError('Passwords do not match');
      return false;
    }
    return true;
  }

  // ── Stepper ───────────────────────────────────────────────────────────────

  Widget _buildStepper() {
    return Column(
      children: [
        Row(
          children: [
            _buildStepCircle(0),
            Expanded(
              child: Container(
                height: 2,
                color: step >= 1
                    ? const Color(0xFF046EB8)
                    : Colors.grey.shade400,
              ),
            ),
            _buildStepCircle(1),
          ],
        ),
        const SizedBox(height: 6),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                "Privacy Notice",
                textAlign: TextAlign.left,
                style: TextStyle(
                    fontSize: _isMobile ? 11 : 13,
                    fontWeight: FontWeight.w600),
              ),
            ),
            Expanded(
              child: Text(
                "Personal Information",
                textAlign: TextAlign.right,
                style: TextStyle(
                    fontSize: _isMobile ? 11 : 13,
                    fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildStepCircle(int stepIndex) {
    final bool isCompleted = step > stepIndex;
    final bool isActive =
        step == stepIndex || (stepIndex == 1 && step >= 1);
    final Color circleColor =
        (isActive || isCompleted) ? const Color(0xFF046EB8) : Colors.grey.shade400;
    return CircleAvatar(radius: 7, backgroundColor: circleColor);
  }

  List<String> _getAvatarList() {
    return const [
      "Adventurer", "Astronaut", "Boy", "Brainy", "Cool-Monkey",
      "Cute-Elephant", "Doctor-Boy", "Doctor-Girl", "Engineer-Boy",
      "Engineer-Girl", "Girl", "Hacker", "Leonel", "Scientist-Boy",
      "Scientist-Girl", "Sly-Fox", "Sneaky-Snake", "Teacher-Boy",
      "Teacher-Girl", "Twirky", "Whiz-Achiever", "Whiz-Busy",
      "Whiz-Happy", "Whiz-Ready", "Wise-Turtle",
    ];
  }

  void _handleBack(BuildContext context) {
    if (step > 0) {
      setState(() => step--);
    } else {
      Navigator.pushReplacement(context,
          MaterialPageRoute(builder: (context) => const LoginScreen()));
    }
  }

  Widget _buildOutlinedButton(String label, VoidCallback onPressed) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          side: const BorderSide(color: Color(0xFF046EB8), width: 1),
          padding: EdgeInsets.symmetric(
              horizontal: _isMobile ? 22 : 32,
              vertical: _isMobile ? 9 : 11),
        ),
        onPressed: () {
          _playClickSound();
          onPressed();
        },
        child: Text(label,
            style: TextStyle(
                fontWeight: FontWeight.normal,
                fontSize: _isMobile ? 12 : 13)),
      ),
    );
  }

  // ── Main build ────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return AnimatedBuilder(
      animation:
          Listenable.merge([_buttonScaleController, _fadeController]),
      builder: (context, child) {
        return Scaffold(
          backgroundColor: const Color(0xFF94D2FD),
          appBar: AppBar(
            automaticallyImplyLeading: false,
            backgroundColor: Colors.white,
            toolbarHeight: 48,
            title: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Image.asset("assets/images-logo/starbooksnewlogo.png",
                    height: 38),
                if (!_isMobile)
                MouseRegion(
                  cursor: SystemMouseCursors.click,
                  child: InkWell(
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const AdminAuthGate()),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.person,
                            color: Color(0xFF046EB8), size: 16),
                        SizedBox(width: 4),
                        Text("ADMIN",
                            style: TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 12,
                                color: Color(0xFF046EB8))),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          body: Stack(
            children: [
              Image.asset("assets/images-icons/background1.png",
                  width: screenWidth,
                  height: screenHeight,
                  fit: BoxFit.cover),
              Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 900),
                  child: Container(
                    // CHANGE: 90% width of original
                    width: screenWidth * 0.83,
                    constraints: BoxConstraints(
                        maxHeight: screenHeight * 0.84),
                    padding: EdgeInsets.symmetric(
                        horizontal: _isMobile ? 14 : 22,
                        vertical: _isMobile ? 11 : 16),
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16)),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _buildStepper(),
                        const SizedBox(height: 10),
                        Flexible(
                          child: AnimatedSwitcher(
                            duration: const Duration(milliseconds: 600),
                            transitionBuilder: (child, animation) =>
                                FadeTransition(
                                    opacity: animation, child: child),
                            child: step == 0
                                ? SingleChildScrollView(
                                    key: const ValueKey(0),
                                    child: _buildPrivacyStepContent(),
                                  )
                                : SingleChildScrollView(
                                    key: ValueKey(step),
                                    child: step == 1
                                        ? _buildPersonalInfoContent()
                                        : _buildSchoolLocationContent(),
                                  ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment.spaceBetween,
                          children: [
                            _buildOutlinedButton(
                                "Back", () => _handleBack(context)),
                            if (step == 0)
                              _buildOutlinedButton("Proceed", () {
                                _fadeController.reset();
                                setState(() => step = 1);
                                _fadeController.forward();
                              })
                            else if (step == 1)
                              _buildOutlinedButton("Next", () {
                                if (_validateStep1()) {
                                  _fadeController.reset();
                                  setState(() => step = 2);
                                  _fadeController.forward();
                                }
                              })
                            else
                              Transform.scale(
                                scale: _buttonScale.value,
                                child: MouseRegion(
                                  cursor: SystemMouseCursors.click,
                                  child: ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor:
                                          const Color(0xFFFDD000),
                                      foregroundColor:
                                          const Color(0xFFAC8337),
                                      padding: EdgeInsets.symmetric(
                                          horizontal:
                                              _isMobile ? 25 : 40,
                                          vertical:
                                              _isMobile ? 9 : 11),
                                    ),
                                    onPressed: (!_hasFormChanged)
                                        ? null
                                        : registerUser,
                                    child: Text(
                                      _hasFormChanged
                                          ? "REGISTER"
                                          : "NO CHANGES",
                                      style: TextStyle(
                                          fontWeight: FontWeight.w700,
                                          fontSize:
                                              _isMobile ? 12 : 13),
                                    ),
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
            ],
          ),
        );
      },
    );
  }
}