// Intentionally empty.
//
// SwiftPM requires every target to have at least one source file, including a
// target that exists only to carry resources. NyochaVerifyModels carries the
// model weights in Resources/nyocha and has no code. Removing this file makes
// package resolution fail with an error that never mentions resources.
