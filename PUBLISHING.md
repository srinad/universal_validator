# Publishing Guide for Universal Validator

This guide will help you publish `universal_validator` to pub.dev.

## Pre-Publishing Checklist

### ✅ 1. Update Repository URLs
Before publishing, update the placeholder URLs in `pubspec.yaml`:
- Replace `https://github.com/yourusername/universal_validator` with your actual GitHub repository URL
- Ensure the repository is public and accessible

### ✅ 2. Verify Package Structure
The package should have:
- ✅ `pubspec.yaml` - Package metadata
- ✅ `LICENSE` - MIT License (already created)
- ✅ `README.md` - Comprehensive documentation (already created)
- ✅ `CHANGELOG.md` - Version history (already created)
- ✅ `lib/` - Source code
- ✅ `test/` - Test files
- ✅ `example/` - Example usage

### ✅ 3. Run Tests
```bash
flutter test
```
Ensure all tests pass before publishing.

### ✅ 4. Run Static Analysis
```bash
dart analyze
```
Fix any warnings or errors.

### ✅ 5. Format Code
```bash
dart format .
```

### ✅ 6. Dry Run Publishing
```bash
dart pub publish --dry-run
```
This will check for common issues without actually publishing.

## Publishing Steps

### Step 1: Create a pub.dev Account
1. Go to https://pub.dev/
2. Sign in with your Google account
3. Complete your profile

### Step 2: Verify Package Name Availability
- Check if `universal_validator` is available at: https://pub.dev/packages/universal_validator
- If taken, update the name in `pubspec.yaml`

### Step 3: Update Repository URLs
Edit `pubspec.yaml` and replace:
```yaml
homepage: https://github.com/YOUR_USERNAME/universal_validator
repository: https://github.com/YOUR_USERNAME/universal_validator
issue_tracker: https://github.com/YOUR_USERNAME/universal_validator/issues
```

### Step 4: Final Checks
```bash
# Format code
dart format .

# Run tests
flutter test

# Run analyzer
dart analyze

# Dry run
dart pub publish --dry-run
```

### Step 5: Publish
```bash
dart pub publish
```

You'll be prompted to:
1. Confirm package details
2. Enter OAuth token (if not already authenticated)
3. Confirm publication

### Step 6: Verify Publication
After publishing, check:
- https://pub.dev/packages/universal_validator
- Package should appear within a few minutes

## Post-Publishing

### 1. Add Badge to README
Add this to your README.md:
```markdown
[![pub package](https://img.shields.io/pub/v/universal_validator.svg)](https://pub.dev/packages/universal_validator)
```

### 2. Create GitHub Release
Create a release tag matching the version:
```bash
git tag v1.0.0
git push origin v1.0.0
```

### 3. Share on Social Media
Share your package on:
- Twitter/X
- Reddit (r/FlutterDev)
- Flutter Community

## Common Issues

### Issue: Package name already taken
**Solution**: Choose a different name or add a suffix (e.g., `universal_validator_plus`)

### Issue: Missing LICENSE file
**Solution**: Ensure LICENSE file exists in root directory

### Issue: Repository URL not accessible
**Solution**: Make sure GitHub repository is public

### Issue: Tests failing
**Solution**: Fix all failing tests before publishing

### Issue: Analysis errors
**Solution**: Run `dart analyze` and fix all errors

## Version Management

When updating the package:

1. Update version in `pubspec.yaml`:
   ```yaml
   version: 1.0.1  # Increment based on changes
   ```

2. Update `CHANGELOG.md` with new changes

3. Follow semantic versioning:
   - **MAJOR** (1.0.0 → 2.0.0): Breaking changes
   - **MINOR** (1.0.0 → 1.1.0): New features, backward compatible
   - **PATCH** (1.0.0 → 1.0.1): Bug fixes, backward compatible

4. Publish again using same steps

## Resources

- [Pub.dev Publishing Guide](https://dart.dev/tools/pub/publishing)
- [Package Layout Conventions](https://dart.dev/tools/pub/package-layout)
- [Semantic Versioning](https://semver.org/)
