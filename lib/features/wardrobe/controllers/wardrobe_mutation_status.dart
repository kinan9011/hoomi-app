// Shared mutation-status enum for every Wardrobe Phase 3 controller
// (dashboard/items/detail). Kept in its own file so multiple controller
// files can import one definition instead of each declaring a colliding
// `WardrobeMutationStatus` enum.
enum WardrobeMutationStatus { idle, submitting, success, failure }
