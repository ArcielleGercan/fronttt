part of 'register.dart';

extension _RegisterPageContent on _RegisterPageState {
  // ── Error indicator widget ────────────────────────────────────────────────
  Widget _buildErrorMessage(String message) {
    return Padding(
      padding: const EdgeInsets.only(left: 2, top: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 16,
            height: 16,
            decoration: const BoxDecoration(
              color: Colors.red,
              shape: BoxShape.circle,
            ),
            child: const Center(
              child: Text(
                '!',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  height: 1.0,
                ),
              ),
            ),
          ),
          const SizedBox(width: 6),
          Text(
            message,
            style: const TextStyle(
              color: Colors.red,
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  // ── Form widgets ──────────────────────────────────────────────────────────

  // CHANGE: all text fields scaled to 90%
  Widget _buildTextField(IconData icon, String hint,
      {TextEditingController? controller,
      bool hasError = false,
      void Function(String)? onChanged}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: _isMobile ? 5 : 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            controller: controller,
            style: const TextStyle(fontSize: 12, fontFamily: "Poppins"),
            decoration: _inputDecoration(hint, icon: icon, hasError: hasError),
            onChanged: onChanged,
          ),
          // CHANGE: ! error indicator below field on page 3 (school)
          if (hasError)
            _buildErrorMessage('Required'),
        ],
      ),
    );
  }

  Widget _buildPasswordField(
      IconData icon,
      String hint,
      bool hide,
      void Function(bool) toggle,
      TextEditingController controller,
      bool hasError,
      {void Function(String)? onChanged}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: _isMobile ? 5 : 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            controller: controller,
            obscureText: hide,
            style: const TextStyle(fontSize: 12, fontFamily: "Poppins"),
            decoration: _inputDecoration(hint, icon: icon, hasError: hasError)
                .copyWith(
              suffixIcon: MouseRegion(
                cursor: SystemMouseCursors.click,
                child: IconButton(
                  icon: Icon(hide ? Icons.visibility : Icons.visibility_off,
                      size: 18, color: hasError ? Colors.red : null),
                  onPressed: () => toggle(!hide),
                ),
              ),
            ),
            onChanged: onChanged,
          ),
          if (hasError)
            _buildErrorMessage('Required'),
        ],
      ),
    );
  }

  // CHANGE: clickable fields with ! error indicator and pointer cursor
  Widget _buildClickableField(String label, String? value, VoidCallback onTap,
      {bool hasError = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MouseRegion(
            cursor: SystemMouseCursors.click,
            child: GestureDetector(
              onTap: onTap,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                      color: hasError ? Colors.red : Colors.grey,
                      width: hasError ? 2 : 1),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        value ?? label,
                        style: TextStyle(
                            fontSize: 12,
                            color: value != null ? Colors.black : Colors.grey),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const Icon(Icons.arrow_drop_down, size: 20),
                  ],
                ),
              ),
            ),
          ),
          if (hasError)
            _buildErrorMessage('Required'),
        ],
      ),
    );
  }

  InputDecoration _inputDecoration(String hint,
      {IconData? icon, bool hasError = false}) {
    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(
          fontSize: 12,
          fontFamily: "Poppins",
          color: hasError ? Colors.red.shade300 : null),
      prefixIcon: icon != null
          ? Icon(icon, size: 17, color: hasError ? Colors.red : null)
          : null,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
      enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(
              color: hasError ? Colors.red : Colors.grey,
              width: hasError ? 2 : 1)),
      focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(
              color: hasError ? Colors.red : const Color(0xFF046EB8),
              width: 2)),
      errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: const BorderSide(color: Colors.red, width: 2)),
      focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: const BorderSide(color: Colors.red, width: 2)),
      // CHANGE: slightly reduced content padding for 90% feel
      contentPadding:
          const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
    );
  }

  // ── Step content ──────────────────────────────────────────────────────────

  Widget _buildPrivacyStepContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(
          child: Text("Register",
              style: TextStyle(
                  fontWeight: FontWeight.w700,
                  // CHANGE: 90% of original sizes
                  fontSize: _isMobile ? 14 : 18,
                  color: const Color(0xFF046EB8))),
        ),
        SizedBox(height: _isMobile ? 4 : 8),
        Center(
          child: Image.asset("assets/images-logo/bird1.png",
              // CHANGE: 90% of original heights
              height: _isMobile ? 76 : 99),
        ),
        SizedBox(height: _isMobile ? 4 : 8),
        Center(
          child: Text("Terms and Conditions",
              style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: _isMobile ? 12 : 13.5)),
        ),
        SizedBox(height: _isMobile ? 4 : 6),
        Text(
          "By accessing STARBOOKS WHIZ CHALLENGE, you agree to these terms and conditions. "
          "We collect personal information and usage data to improve our services and efficiency. "
          "We prioritize data security and do not share personal information with third parties without consent, "
          "except as required by law. Users must provide accurate information and comply with all laws while using our site. "
          "For questions, contact us at support@starbookswhizbee.com",
          // CHANGE: 90% font size
          style: TextStyle(fontSize: _isMobile ? 11 : 12, height: 1.5),
          textAlign: TextAlign.justify,
        ),
      ],
    );
  }

  Widget _buildPersonalInfoContent() {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text("Personal Information",
              style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: _isMobile ? 14 : 18,
                  color: const Color(0xFF046EB8))),
          SizedBox(height: _isMobile ? 8 : 14),

          // ── Avatar + fields ──────────────────────────────────────────
          if (_isMobile) ...[
            MouseRegion(
              cursor: SystemMouseCursors.click,
              child: GestureDetector(
                onTap: _showAvatarPickerDialog,
                child: CircleAvatar(
                  // CHANGE: smaller avatar on mobile
                  radius: 40,
                  backgroundColor:
                      avatarError ? Colors.red : const Color(0xFFFDD000),
                  child: CircleAvatar(
                    radius: 37,
                    backgroundColor: Colors.white,
                    backgroundImage: selectedAvatar != null
                        ? AssetImage(selectedAvatar!)
                        : null,
                    child: selectedAvatar == null
                        ? const Icon(Icons.person, size: 33, color: Colors.grey)
                        : null,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 6),
            ElevatedButton(
              onPressed: _showAvatarPickerDialog,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFDD000),
                foregroundColor: const Color(0xFF816A03),
                padding: const EdgeInsets.symmetric(
                    horizontal: 12, vertical: 6),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20)),
                elevation: 2,
              ),
              child: const Text("Select Avatar",
                  style: TextStyle(
                      fontSize: 10, fontWeight: FontWeight.w600)),
            ),
            if (avatarError)
              _buildErrorMessage('Required'),
            const SizedBox(height: 12),
            _buildTextField(Icons.person, "Username",
                controller: usernameController,
                hasError: usernameError,
                onChanged: (_) =>
                    setState(() => usernameError = false)),
            _buildPasswordField(
                Icons.lock,
                "Password",
                hidePassword,
                (val) => setState(() => hidePassword = !hidePassword),
                passwordController,
                passwordError,
                onChanged: (_) =>
                    setState(() => passwordError = false)),
            _buildPasswordField(
                Icons.lock,
                "Confirm Password",
                hideConfirmPassword,
                (val) => setState(
                    () => hideConfirmPassword = !hideConfirmPassword),
                confirmPasswordController,
                confirmPasswordError,
                onChanged: (_) =>
                    setState(() => confirmPasswordError = false)),
          ] else ...[
            // DESKTOP: avatar left, fields right — Username/Password/Confirm
            // Password/Sex all share the same column & width; Age sits under
            // the avatar since it's the odd one out.
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 3,
                  child: Column(
                    children: [
                      MouseRegion(
                        cursor: SystemMouseCursors.click,
                        child: GestureDetector(
                          onTap: _showAvatarPickerDialog,
                          child: CircleAvatar(
                            // CHANGE: smaller avatar circle (90% → ~58 from 70 would be 63)
                            radius: 58,
                            backgroundColor: avatarError
                                ? Colors.red
                                : const Color(0xFFFDD000),
                            child: CircleAvatar(
                              radius: 55,
                              backgroundColor: Colors.white,
                              backgroundImage: selectedAvatar != null
                                  ? AssetImage(selectedAvatar!)
                                  : null,
                              child: selectedAvatar == null
                                  ? const Icon(Icons.person,
                                      size: 50, color: Colors.grey)
                                  : null,
                            ),
                          ),
                        ),
                      ),
                      // CHANGE: reduced spacing between avatar and button
                      const SizedBox(height: 8),
                      ElevatedButton(
                        onPressed: _showAvatarPickerDialog,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFFDD000),
                          foregroundColor: const Color(0xFF816A03),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 7),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20)),
                          elevation: 2,
                        ),
                        child: const Text("Select Avatar",
                            style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600)),
                      ),
                      if (avatarError)
                        _buildErrorMessage('Required'),
                      // CHANGE: Age now lives under the avatar column so the
                      // right-hand column stays a clean, evenly aligned stack.
                      const SizedBox(height: 12),
                      MouseRegion(
                        cursor: SystemMouseCursors.click,
                        child: GestureDetector(
                          onTap: _showAgePickerDialog,
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 11),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                  color:
                                      ageError ? Colors.red : Colors.grey,
                                  width: ageError ? 2 : 1),
                            ),
                            child: Row(
                              mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                              children: [
                                Flexible(
                                  child: Text(selectedAge ?? "Age",
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                          fontSize: 12,
                                          color: selectedAge != null
                                              ? Colors.black
                                              : Colors.grey)),
                                ),
                                const Icon(Icons.arrow_drop_down, size: 20),
                              ],
                            ),
                          ),
                        ),
                      ),
                      if (ageError) _buildErrorMessage('Required'),
                    ],
                  ),
                ),
                const SizedBox(width: 18),
                Expanded(
                  flex: 7,
                  child: Column(
                    children: [
                      _buildTextField(Icons.person, "Username",
                          controller: usernameController,
                          hasError: usernameError,
                          onChanged: (_) =>
                              setState(() => usernameError = false)),
                      _buildPasswordField(
                          Icons.lock,
                          "Password",
                          hidePassword,
                          (val) => setState(
                              () => hidePassword = !hidePassword),
                          passwordController,
                          passwordError,
                          onChanged: (_) =>
                              setState(() => passwordError = false)),
                      _buildPasswordField(
                          Icons.lock,
                          "Confirm Password",
                          hideConfirmPassword,
                          (val) => setState(() =>
                              hideConfirmPassword = !hideConfirmPassword),
                          confirmPasswordController,
                          confirmPasswordError,
                          onChanged: (_) => setState(
                              () => confirmPasswordError = false)),
                      // CHANGE: Sex now sits in this column, same width and
                      // left edge as Username/Password/Confirm Password.
                      const SizedBox(height: 4),
                      MouseRegion(
                        cursor: SystemMouseCursors.click,
                        child: GestureDetector(
                          onTap: _showSexPickerDialog,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 11),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                  color:
                                      sexError ? Colors.red : Colors.grey,
                                  width: sexError ? 2 : 1),
                            ),
                            child: Row(
                              mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                              children: [
                                Text(selectedSex ?? "Sex",
                                    style: TextStyle(
                                        fontSize: 12,
                                        color: selectedSex != null
                                            ? Colors.black
                                            : Colors.grey)),
                                const Icon(Icons.arrow_drop_down, size: 20),
                              ],
                            ),
                          ),
                        ),
                      ),
                      if (sexError) _buildErrorMessage('Required'),
                    ],
                  ),
                ),
              ],
            ),
          ],

          // CHANGE: on mobile only, Age & Sex still sit side by side below
          // everything since there's no avatar column to split them into.
          if (_isMobile) ...[
            const SizedBox(height: 8),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      MouseRegion(
                        cursor: SystemMouseCursors.click,
                        child: GestureDetector(
                          onTap: _showAgePickerDialog,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 11),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                  color:
                                      ageError ? Colors.red : Colors.grey,
                                  width: ageError ? 2 : 1),
                            ),
                            child: Row(
                              mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                              children: [
                                Text(selectedAge ?? "Age",
                                    style: TextStyle(
                                        fontSize: 12,
                                        color: selectedAge != null
                                            ? Colors.black
                                            : Colors.grey)),
                                const Icon(Icons.arrow_drop_down, size: 20),
                              ],
                            ),
                          ),
                        ),
                      ),
                      if (ageError) _buildErrorMessage('Required'),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      MouseRegion(
                        cursor: SystemMouseCursors.click,
                        child: GestureDetector(
                          onTap: _showSexPickerDialog,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 11),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                  color:
                                      sexError ? Colors.red : Colors.grey,
                                  width: sexError ? 2 : 1),
                            ),
                            child: Row(
                              mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                              children: [
                                Text(selectedSex ?? "Sex",
                                    style: TextStyle(
                                        fontSize: 12,
                                        color: selectedSex != null
                                            ? Colors.black
                                            : Colors.grey)),
                                const Icon(Icons.arrow_drop_down, size: 20),
                              ],
                            ),
                          ),
                        ),
                      ),
                      if (sexError) _buildErrorMessage('Required'),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildSchoolLocationContent() {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text("Personal Information",
              style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: _isMobile ? 14 : 18,
                  color: const Color(0xFF046EB8))),
          SizedBox(height: _isMobile ? 8 : 14),
          _buildTextField(Icons.school, "School",
              controller: schoolController,
              hasError: schoolError,
              onChanged: (_) => setState(() => schoolError = false)),
          _buildClickableField(
              "Category", selectedCategory, _showCategoryPickerDialog,
              hasError: categoryError),
          if (selectedCategory == "Student")
            _buildClickableField("Student Category",
                selectedStudentCategory, _showStudentCategoryPickerDialog,
                hasError: studentCategoryError)
          else
            Opacity(
              opacity: 0.4,
              child: IgnorePointer(
                child: _buildClickableField(
                    "Student Category", null, () {},
                    hasError: false),
              ),
            ),
          const SizedBox(height: 4),
          // Region / Province / City
          if (_isMobile) ...[
            _buildClickableField(
                "Region", selectedRegionName, _showRegionPickerDialog,
                hasError: regionError),
            _buildClickableField("Province", selectedProvinceName,
                _showProvincePickerDialog,
                hasError: provinceError),
            _buildClickableField(
                "City", selectedCityName, _showCityPickerDialog,
                hasError: cityError),
          ] else ...[
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                    child: _buildClickableField("Region",
                        selectedRegionName, _showRegionPickerDialog,
                        hasError: regionError)),
                const SizedBox(width: 10),
                Expanded(
                    child: _buildClickableField("Province",
                        selectedProvinceName, _showProvincePickerDialog,
                        hasError: provinceError)),
                const SizedBox(width: 10),
                Expanded(
                    child: _buildClickableField("City",
                        selectedCityName, _showCityPickerDialog,
                        hasError: cityError)),
              ],
            ),
          ],
        ],
      ),
    );
  }
}