String mapFirebaseError(Object error) {
  final err = error.toString();

  if (err.contains('invalid-credential') ||
      err.contains('wrong-password') ||
      err.contains('user-not-found')) {
    return 'Invalid username or password. Please try again.';
  }

  if (err.contains('email-already-in-use')) {
    return 'User already exists. Please login.';
  }

  if (err.contains('weak-password')) {
    return 'Password should be at least 6 characters.';
  }

  return 'Something went wrong. Please try again.';
}