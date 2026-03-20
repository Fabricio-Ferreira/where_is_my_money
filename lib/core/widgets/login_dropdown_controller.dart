/// Controls the login dropdown in [AppHeader] so other widgets can open it
/// programmatically (e.g. "Analisar agora" without auth).
class LoginDropdownController {
  void Function()? _ensureOpen;

  void attach(void Function() ensureOpen) {
    _ensureOpen = ensureOpen;
  }

  void detach() {
    _ensureOpen = null;
  }

  void open() {
    _ensureOpen?.call();
  }
}
