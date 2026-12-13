# TEST-DocumentIcons: Platform support

**Repository type:** Sample or reproduction target.

This is a sample or reproduction target. Its settings are not the product support policy of another app.

## Build settings observed in source

These are values found in checked-in configurations, not a release matrix. They can differ by target/configuration. Use the actual build settings for the app, extension, package or test under change.

- [project.pbxproj](../TEST-icons.xcodeproj/project.pbxproj): `SDKROOT = macosx`, `MACOSX_DEPLOYMENT_TARGET = 15.2`.

## Source of truth

- [project.pbxproj](../TEST-icons.xcodeproj/project.pbxproj)

Do not raise or lower minimum versions, add device families, or imply shipping support as part of a documentation-only change. Gate newer APIs by availability when needed and test a fallback on the oldest supported destination. Only mark an integration supported after checking the relevant target and runtime.
