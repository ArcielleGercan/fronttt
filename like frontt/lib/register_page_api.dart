part of 'register.dart';

extension _RegisterPageApi on _RegisterPageState {
  Future<void> fetchRegions() async {
    if (!mounted) return;
    try {
      final response =
          await http.get(Uri.parse('${AppConfig.baseUrl}/region'));
      if (response.statusCode == 200) {
        final List data = jsonDecode(response.body);
        setState(() {
          region = data
              .map((r) => {
                    'id': r['id'].toString(),
                    'name': r['name'].toString(),
                  })
              .toList();
        });
      }
    } catch (e) {
      debugPrint('Error fetching regions: $e');
    }
  }

  Future<void> fetchProvinces(String regionId) async {
    if (!mounted) return;
    LoadingHelper.showLoadingDialog(context,
        message: 'Loading provinces...', width: 300, height: 200);
    try {
      final response = await http
          .get(Uri.parse('${AppConfig.baseUrl}/province/$regionId'));
      if (response.statusCode == 200) {
        final List data = jsonDecode(response.body);
        setState(() {
          province = data
              .map((p) => {
                    'id': p['id'].toString(),
                    'name': p['name'].toString(),
                  })
              .toList();
        });
      }
    } catch (e) {
      debugPrint('Error fetching provinces: $e');
    } finally {
      if (mounted) LoadingHelper.hideLoading(context);
    }
  }

  Future<void> fetchCities(String provinceId) async {
    if (!mounted) return;
    LoadingHelper.showLoadingDialog(context,
        message: 'Loading cities...', width: 300, height: 200);
    try {
      final response = await http
          .get(Uri.parse('${AppConfig.baseUrl}/city/$provinceId'));
      if (response.statusCode == 200) {
        final List data = jsonDecode(response.body);
        setState(() {
          city = data
              .map((c) => {
                    'id': c['id'].toString(),
                    'name': c['name'].toString(),
                  })
              .toList();
        });
      }
    } catch (e) {
      debugPrint('Error fetching cities: $e');
    } finally {
      if (mounted) LoadingHelper.hideLoading(context);
    }
  }

  // ── Register API ──────────────────────────────────────────────────────────

  Future<void> registerUser() async {
    if (!_hasFormChanged) {
      _showError('No changes have been made');
      return;
    }
    _playClickSound();
    await _buttonScaleController.forward();
    await _buttonScaleController.reverse();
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
    if (selectedAvatar == null) {
      setState(() => avatarError = true);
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
    if (schoolController.text.trim().isEmpty) {
      setState(() => schoolError = true);
      hasError = true;
    }
    if (selectedCategory == null) {
      setState(() => categoryError = true);
      hasError = true;
    }
    if (selectedCategory == "Student" && selectedStudentCategory == null) {
      setState(() => studentCategoryError = true);
      hasError = true;
    }
    if (selectedRegionId == null) {
      setState(() => regionError = true);
      hasError = true;
    }
    if (selectedProvinceId == null) {
      setState(() => provinceError = true);
      hasError = true;
    }
    if (selectedCityId == null) {
      setState(() => cityError = true);
      hasError = true;
    }

    if (hasError) {
      _showError('Please fill in all required fields');
      return;
    }

    String? usernameErrorMsg =
        _validateUsername(usernameController.text);
    if (usernameErrorMsg != null) {
      setState(() => usernameError = true);
      _showError(usernameErrorMsg);
      return;
    }
    String? passwordErrorMsg =
        _validatePassword(passwordController.text);
    if (passwordErrorMsg != null) {
      setState(() => passwordError = true);
      _showError(passwordErrorMsg);
      return;
    }
    if (passwordController.text != confirmPasswordController.text) {
      setState(() {
        passwordError = true;
        confirmPasswordError = true;
      });
      _showError('Passwords do not match');
      return;
    }
    String? schoolErrorMsg = _validateSchool(schoolController.text);
    if (schoolErrorMsg != null) {
      setState(() => schoolError = true);
      _showError(schoolErrorMsg);
      return;
    }

    final payload = {
      "username": usernameController.text.trim(),
      "password": passwordController.text,
      "school": schoolController.text.trim(),
      "age": selectedAge ?? "",
      "avatar": selectedAvatar ?? "",
      "category": selectedCategory ?? "",
      "student_category":
          selectedCategory == "Student" ? selectedStudentCategory : null,
      "sex": selectedSex ?? "",
      "region": selectedRegionId,
      "province": selectedProvinceId,
      "city": selectedCityId,
    };

    if (!mounted) return;
    LoadingHelper.showLoadingDialog(context,
        message: 'Creating account...', width: 300, height: 200);

    final url = Uri.parse('${AppConfig.baseUrl}/user/register');
    try {
      final resp = await http.post(url,
          headers: {
            'Content-Type': 'application/json',
            'Accept': 'application/json'
          },
          body: jsonEncode(payload));
      if (mounted) LoadingHelper.hideLoading(context);

      if (resp.statusCode == 201 || resp.statusCode == 200) {
        if (!mounted) return;
        await showDialog(
          context: context,
          barrierDismissible: false,
          builder: (context) => Dialog(
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16)),
            child: Container(
              width: _isMobile
                  ? MediaQuery.of(context).size.width * 0.82
                  : 340,
              padding: EdgeInsets.symmetric(
                  horizontal: _isMobile ? 20 : 28,
                  vertical: _isMobile ? 24 : 32),
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16)),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // CHANGE: "Registration Successful!" text ABOVE the check icon
                  const Text("Registration Successful!",
                      style: TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: Color(0xDD000000))),
                  const SizedBox(height: 14),
                  Container(
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                        color: Colors.green.shade50,
                        shape: BoxShape.circle),
                    child: const Icon(Icons.check_circle,
                        color: Colors.green, size: 50),
                  ),
                  const SizedBox(height: 14),
                  Text("Welcome, ${usernameController.text.trim()}!",
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                          fontFamily: 'Poppins', fontSize: 13)),
                  const SizedBox(height: 6),
                  const Text(
                      "Your account has been created. Please log in to continue.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 12,
                          color: Color(0xCF000000))),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        _playClickSound();
                        Navigator.pop(context);
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const LoginScreen()),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFFDD000),
                        foregroundColor: const Color(0xFF816A03),
                        padding:
                            const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20)),
                      ),
                      child: const Text("Go to Login",
                          style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 13,
                              fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      } else {
        if (mounted) LoadingHelper.hideLoading(context);
        String message = 'Registration failed';
        try {
          final jsonBody = jsonDecode(resp.body);
          if (jsonBody is Map) {
            if (jsonBody['errors'] != null) {
              final errors = jsonBody['errors'] as Map<String, dynamic>;
              final firstError = errors.values.first;
              message = firstError is List
                  ? firstError.first
                  : firstError.toString();
            } else if (jsonBody['message'] != null) {
              message = jsonBody['message'];
            }
          }
        } catch (_) {
          message = resp.body;
        }
        if (!mounted) return;
        _showError(message);
      }
    } catch (e) {
      if (mounted) LoadingHelper.hideLoading(context);
      if (!mounted) return;
      _showError('Network error. Please check your connection.');
    }
  }
}