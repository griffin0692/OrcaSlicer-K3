# Creality K3 / KliTek core port plan

## Current state

- GitHub fork: `griffin0692/OrcaSlicer-K3`
- Local branch: `k3-native`
- Profile milestone commit: `3f8f3829` (`Add native Creality K3 profiles`), pushed to `origin/k3-native`.
- Core schema commit: `3da0f1ab` (`Register Creality K3 nozzle config fields`), pushed to `origin/k3-native`.
- Preset helper commit: `356ce0ce` (`Port Creality K3 nozzle preset capabilities`), pushed to `origin/k3-native`.
- Helper tests commit: `eff1066c` (`Test Creality K3 nozzle preset capabilities`), pushed to `origin/k3-native`.
- The profile milestone contains the K3 machine model, base machine profile, four nozzle-specific machine profiles, and the current CrealityPrint K3 process/filament profiles converted to the OrcaSlicer schema.
- Validation: 6,921 profile checks passed with no errors. Focused C++ tests for `nozzle_preset_capabilities` and `valid_nozzle_diameter_text` were added to `tests/libslic3r/test_multi_nozzle_diameter.cpp`.
- Side-by-side packaging commit: `500a600e` (`Add side-by-side OrcaSlicer-K3 packaging`), pushed to `origin/k3-native`.
- Build tools: CMake and x64 MSVC Build Tools installed. Boost, Eigen, and TBB dependency targets built successfully.
- Build status: the core-only `libslic3r` and `libslic3r_tests` targets built successfully. The focused `[MultiNozzle]` tests passed: **820 assertions in 68 test cases**.
- GUI build: `OrcaSlicer_app_gui` and `OrcaSlicerUpdater` built successfully. The side-by-side executable is `build-k3/src/Release/orca-slicer.exe`.
- Installer: `build-k3/OrcaSlicer-K3_Windows_Installer_V2.6.0-dev_x64.exe` (**141,935,633 bytes**) compiled with Inno Setup and passed the InnoUnpacker integrity test.

## Side-by-side packaging

- Keep the default `orca-slicer.exe` filename so updater and process-launch paths remain compatible.
- Use `OrcaSlicer-K3` as the app/display name and app key, giving the fork a separate `%APPDATA%\OrcaSlicer-K3` user-data directory and `OrcaSlicer-K3.conf` config file.
- Use a separate `OrcaSlicer-K3` install directory and uninstall registry key.
- Name the installer `OrcaSlicer-K3_Windows_Installer_V<version>_<arch>.exe`.

## Remaining core work

The profile milestone does not yet provide native Creality KliTek behavior. The following areas need to be ported and tested:

1. **Configuration definitions** — `src/libslic3r/PrintConfig.cpp` and `PrintConfig.hpp`
   - Nozzle variant parameter tables and config options, including `printer_nozzle_types`, `print_nozzle_types`, `filament_nozzle_types`, `multi_diameter_base_variant`, `filament_allowed_nozzle_variants`, `printer_nozzle_variant`, `print_nozzle_variant`, `filament_nozzle_variant`, and `support_filament_nozzle_mapping`.
   - Preserve existing Orca fields such as `nozzle_hrc`, `required_nozzle_HRC`, and `filament_extruder_compatibility` where they already exist.

2. **Preset inheritance and variant selection** — `src/libslic3r/Preset.cpp` and `PresetBundle.cpp`
   - Port inheritance, compatibility, and nozzle-variant selection behavior needed by the K3 profiles.

3. **Slicing parameter application** — `PrintApply.cpp`, `PrintObject.cpp`, `Model.cpp`, and `Print.cpp`
   - Apply per-nozzle process and filament settings during slicing.

4. **Per-nozzle geometry and support** — `AdhesionPlan.cpp`, `TreeSupport.cpp`, `support_new/SupportMaterial.cpp`, and `PrintObjectSlice.cpp`
   - Port nozzle-specific line-width and support calculations.

5. **G-code and nozzle hardness metadata** — `src/libslic3r/GCode/GCodeProcessor.cpp` and `.hpp`
   - Port K3 nozzle HRC and related G-code metadata handling.

6. **GUI, cloud, and legacy project integration** — optional for basic slicing, required for full Creality Print parity
   - `src/slic3r/GUI/Tab.cpp`, `CreatePresetsDialog.cpp`, `FilamentPanel.cpp`, `GUI_ObjectList.cpp`, `Check3mfVendor.cpp`, `CommunicateWithCXCloud.cpp`, and `src/slic3r/CLI/SliceCommand.cpp`.

## Recommended order

1. Port configuration definitions and preset inheritance.
2. Port `PrintApply` and `PresetBundle` variant selection.
3. Port per-nozzle slicing parameters in `PrintObject` and `Model`.
4. Port support and adhesion calculations.
5. Port G-code/HRC metadata.
6. Build OrcaSlicer and run the relevant tests before attempting GUI/cloud integration.

## Validation status

- Profile JSON and cross-reference audit: 6,921 checks passed.
- Focused C++ tests: **820 assertions in 68 test cases passed**.
- C++ compilation: core-only `libslic3r` and `libslic3r_tests` built successfully; the GUI executable and updater helper also built successfully.
- Installer integrity: InnoUnpacker test passed for `OrcaSlicer-K3_Windows_Installer_V2.6.0-dev_x64.exe`.
- Runtime slicing test: not started.

## Next build step

Run the side-by-side installer and test a standard 0.4 mm K3 slice. Continue the `Preset.cpp` and `PresetBundle.cpp` nozzle-type inheritance and variant-selection port afterward.
