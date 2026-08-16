part of 'register.dart';

extension _RegisterPageDialogs on _RegisterPageState {
  // ── Dialog helpers ────────────────────────────────────────────────────────

  double _dialogWidth(BuildContext context) =>
      MediaQuery.of(context).size.width < 600
          ? MediaQuery.of(context).size.width * 0.88
          : 420;

  Widget _dialogHeader(BuildContext context, String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Flexible(
          child: Text(
            title,
            style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: Color(0xFF046EB8)),
            overflow: TextOverflow.ellipsis,
          ),
        ),
        MouseRegion(
          cursor: SystemMouseCursors.click,
          child: IconButton(
            icon: const Icon(Icons.close, size: 20),
            onPressed: () => Navigator.pop(context),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
          ),
        ),
      ],
    );
  }

  // ── Dialogs ───────────────────────────────────────────────────────────────

  void _showAvatarPickerDialog() {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.white,
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Container(
          width: _dialogWidth(context),
          // CHANGE: taller avatar dialog
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(context).size.height * 0.70,
          ),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16)),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _dialogHeader(context, "Choose Your Avatar"),
              const SizedBox(height: 12),
              Flexible(
                child: GridView.builder(
                  shrinkWrap: true,
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                    // CHANGE: slightly taller cells for icon+text
                    childAspectRatio: 0.85,
                  ),
                  itemCount: _getAvatarList().length,
                  itemBuilder: (context, index) {
                    final avatarName = _getAvatarList()[index];
                    final avatarPath =
                        "assets/images-avatars/$avatarName.png";
                    final isSelected = selectedAvatar == avatarPath;
                    return _AvatarGridItem(
                      avatarName: avatarName,
                      avatarPath: avatarPath,
                      isSelected: isSelected,
                      onTap: () {
                        _playClickSound();
                        setState(() {
                          selectedAvatar = avatarPath;
                          avatarError = false;
                          _hasFormChanged = true;
                        });
                        Navigator.pop(context);
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showAgePickerDialog() {
    final ageRanges = ["0-12", "13-17", "18-22", "23-29", "30-39", "40+"];
    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Container(
          // CHANGE: narrower age dialog
          width: (_dialogWidth(context) * 0.75).clamp(260.0, 340.0),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16)),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _dialogHeader(context, "Select Age Range"),
              const SizedBox(height: 12),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                  // CHANGE: smaller, more compact cells
                  childAspectRatio: 2.8,
                ),
                itemCount: ageRanges.length,
                itemBuilder: (context, index) {
                  final age = ageRanges[index];
                  return _SelectionGridItem(
                    label: age,
                    isSelected: selectedAge == age,
                    onTap: () {
                      _playClickSound();
                      setState(() {
                        selectedAge = age;
                        ageError = false;
                        _hasFormChanged = true;
                      });
                      Navigator.pop(context);
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showSexPickerDialog() {
    final sexOptions = ["Male", "Female", "Prefer Not to Say"];
    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Container(
          // CHANGE: narrower, taller sex dialog
          width: (_dialogWidth(context) * 0.65).clamp(220.0, 300.0),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16)),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _dialogHeader(context, "Select Sex"),
              const SizedBox(height: 12),
              Column(
                children: sexOptions
                    .map((sex) => Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          // CHANGE: taller sex option items
                          child: _SelectionGridItemTall(
                            label: sex,
                            isSelected: selectedSex == sex,
                            onTap: () {
                              _playClickSound();
                              setState(() {
                                selectedSex = sex;
                                sexError = false;
                                _hasFormChanged = true;
                              });
                              Navigator.pop(context);
                            },
                          ),
                        ))
                    .toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showCategoryPickerDialog() {
    final categories = [
      "Student",
      "Government Employee",
      "Private Employee",
      "Self-Employed",
      "Not Employed",
      "Others"
    ];
    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Container(
          // CHANGE: narrower category dialog
          width: (_dialogWidth(context) * 0.70).clamp(240.0, 320.0),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16)),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _dialogHeader(context, "Select Category"),
              const SizedBox(height: 12),
              Column(
                children: categories
                    .map((category) => Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: _SelectionGridItem(
                            label: category,
                            isSelected: selectedCategory == category,
                            onTap: () {
                              _playClickSound();
                              setState(() {
                                selectedCategory = category;
                                categoryError = false;
                                _hasFormChanged = true;
                                if (category != "Student") {
                                  selectedStudentCategory = null;
                                  studentCategoryError = false;
                                }
                              });
                              Navigator.pop(context);
                            },
                          ),
                        ))
                    .toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showStudentCategoryPickerDialog() {
    final studentCategories = [
      "Grade 1-6 (Elementary)",
      "Grade 7-10 (Junior High)",
      "Grade 11-12 (Senior High)",
      "College",
      "Graduate School"
    ];
    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Container(
          width: (_dialogWidth(context) * 0.80).clamp(260.0, 360.0),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16)),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _dialogHeader(context, "Select Student Category"),
              const SizedBox(height: 12),
              Column(
                children: studentCategories
                    .map((category) => Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: _SelectionGridItem(
                            label: category,
                            isSelected:
                                selectedStudentCategory == category,
                            onTap: () {
                              _playClickSound();
                              setState(() {
                                selectedStudentCategory = category;
                                studentCategoryError = false;
                                _hasFormChanged = true;
                              });
                              Navigator.pop(context);
                            },
                          ),
                        ))
                    .toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showRegionPickerDialog() {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Container(
          // CHANGE: narrower region/province/city dialogs
          width: (_dialogWidth(context) * 0.75).clamp(260.0, 360.0),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16)),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _dialogHeader(context, "Select Region"),
              const SizedBox(height: 12),
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.45,
                child: ListView.builder(
                  itemCount: region.length,
                  itemBuilder: (context, index) {
                    final reg = region[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: _SelectionGridItem(
                        label: reg['name']!,
                        isSelected: selectedRegionId == reg['id'],
                        onTap: () {
                          _playClickSound();
                          Navigator.pop(context);
                          setState(() {
                            selectedRegionId = reg['id'];
                            selectedRegionName = reg['name'];
                            selectedProvinceId = null;
                            selectedProvinceName = null;
                            selectedCityId = null;
                            selectedCityName = null;
                            province = [];
                            city = [];
                            regionError = false;
                            _hasFormChanged = true;
                          });
                          fetchProvinces(reg['id']!);
                        },
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showProvincePickerDialog() {
    if (province.isEmpty) {
      _showError('Please select a region first');
      return;
    }
    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Container(
          width: (_dialogWidth(context) * 0.75).clamp(260.0, 360.0),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16)),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _dialogHeader(context, "Select Province"),
              const SizedBox(height: 12),
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.45,
                child: ListView.builder(
                  itemCount: province.length,
                  itemBuilder: (context, index) {
                    final prov = province[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: _SelectionGridItem(
                        label: prov['name']!,
                        isSelected: selectedProvinceId == prov['id'],
                        onTap: () {
                          _playClickSound();
                          Navigator.pop(context);
                          setState(() {
                            selectedProvinceId = prov['id'];
                            selectedProvinceName = prov['name'];
                            selectedCityId = null;
                            selectedCityName = null;
                            city = [];
                            provinceError = false;
                            _hasFormChanged = true;
                          });
                          fetchCities(prov['id']!);
                        },
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showCityPickerDialog() {
    if (city.isEmpty) {
      _showError('Please select a province first');
      return;
    }
    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Container(
          width: (_dialogWidth(context) * 0.75).clamp(260.0, 360.0),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16)),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _dialogHeader(context, "Select City"),
              const SizedBox(height: 12),
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.45,
                child: ListView.builder(
                  itemCount: city.length,
                  itemBuilder: (context, index) {
                    final cty = city[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: _SelectionGridItem(
                        label: cty['name']!,
                        isSelected: selectedCityId == cty['id'],
                        onTap: () {
                          _playClickSound();
                          setState(() {
                            selectedCityId = cty['id'];
                            selectedCityName = cty['name'];
                            cityError = false;
                            _hasFormChanged = true;
                          });
                          Navigator.pop(context);
                        },
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}