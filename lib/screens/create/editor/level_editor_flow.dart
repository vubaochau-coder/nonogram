part of 'level_editor_screen.dart';

/// Saving, checking and sharing from the level editor.
mixin _EditorFlow on State<LevelEditorScreen> {
  CustomLevelRepository get repository;
  LevelEditorController get controller;
  AnimationController get wave;

  /// Saved entry being edited; null until the first save.
  String? entryId;
  String title = '';
  String author = '';
  bool checking = false;
  bool _namesChanged = false;

  /// Cells players would have to guess (canvas coordinates), from the last
  /// check.
  Set<CellPosition> guessCells = const {};

  /// The check shows its wave at least this long, so it never just flickers.
  static const _minCheckTime = Duration(milliseconds: 900);

  bool get hasUnsavedChanges => controller.isDirty || _namesChanged;

  CustomLevel _level() => controller.toLevel(title: title, author: author);

  /// "Lưu nháp": saves as is, without checking the rules.
  Future<void> saveDraft() async {
    final l10n = context.l10n;
    if (controller.isEmpty) {
      return ToastUtils.info(title: l10n.createEmptyCanvas);
    }
    if (!await _ensureNames()) return;
    final entry = await repository.saveDraft(_level(), id: entryId);
    if (!mounted) return;
    setState(() => _saved(entry));
    ToastUtils.success(title: l10n.createDraftSaved);
  }

  /// "Chia sẻ": checks the level, offers pins if needed, then saves it and
  /// opens the share screen.
  Future<void> share() async {
    if (!_sizeIsValid()) return;
    final result = await _runCheck();
    if (!mounted || result == null) return;
    if (!result.passes && !await _acceptPins(result)) return;
    if (!await _ensureNames()) return;
    final entry = await repository.saveChecked(_level(), id: entryId);
    if (!mounted) return;
    setState(() => _saved(entry));
    Navigator.of(context).pushReplacement(
      ShareLevelIntent(entryId: entry.id, justSaved: true).route(),
    );
  }

  void _saved(CustomLevelEntry entry) {
    entryId = entry.id;
    _namesChanged = false;
    controller.markSaved();
  }

  bool _sizeIsValid() {
    final l10n = context.l10n;
    final b = controller.bounds;
    if (b == null) {
      ToastUtils.info(title: l10n.createEmptyCanvas);
      return false;
    }
    final rows = b.bottom - b.top + 1;
    final cols = b.right - b.left + 1;
    if (rows < CustomLevelRules.minSize || cols < CustomLevelRules.minSize) {
      ToastUtils.warning(
        title: l10n.createIssueTooSmall(CustomLevelRules.minSize),
      );
      return false;
    }
    if (rows > CustomLevelRules.maxSize || cols > CustomLevelRules.maxSize) {
      ToastUtils.warning(
        title: l10n.createIssueTooLarge(CustomLevelRules.maxSize),
      );
      return false;
    }
    return true;
  }

  /// Runs the rule check in an isolate while the wave plays.
  Future<LevelCheckResult?> _runCheck() async {
    setState(() {
      checking = true;
      guessCells = const {};
    });
    wave.repeat();
    // Names are asked after the check: any placeholder passes the rules.
    final probe = controller.toLevel(title: 'level');
    final results = await Future.wait([
      checkLevelForSharing(probe),
      Future<void>.delayed(_minCheckTime),
    ]);
    if (!mounted) return null;
    wave
      ..stop()
      ..value = 0;
    setState(() => checking = false);
    return results.first as LevelCheckResult;
  }

  /// Shows the cells to guess and asks whether to pin. True when pinned.
  Future<bool> _acceptPins(LevelCheckResult result) async {
    final pins = result.suggestedPins;
    final b = controller.bounds!;
    setState(() {
      guessCells = {
        for (final cell in result.undetermined) controller.toCanvas(cell),
      };
    });
    final choice = await showEditorGuessSheet(
      context,
      pinCount: pins == null ? null : pins.length - controller.pinned.length,
      maxPins: CustomLevelRules.maxPinsFor(
        b.bottom - b.top + 1,
        b.right - b.left + 1,
      ),
    );
    if (!mounted || choice != GuessSheetChoice.pinAndContinue) return false;
    controller.setPins(pins!.map(controller.toCanvas));
    setState(() => guessCells = const {});
    return true;
  }

  /// Asks for the names once; later saves reuse them.
  Future<bool> _ensureNames() async {
    if (title.isNotEmpty) return true;
    return _askNames();
  }

  Future<void> rename() async {
    if (await _askNames()) setState(() => _namesChanged = true);
  }

  Future<bool> _askNames() async {
    final names = await showEditorNameDialog(
      context,
      title: title,
      author: author,
    );
    if (names == null || !mounted) return false;
    setState(() {
      title = names.title;
      author = names.author;
    });
    await repository.saveAuthorName(names.author);
    return true;
  }

  /// Plays the current drawing without saving anything.
  void testPlay() {
    final l10n = context.l10n;
    if (controller.isEmpty) {
      return ToastUtils.info(title: l10n.createEmptyCanvas);
    }
    final now = DateTime.now();
    final entry = CustomLevelEntry(
      id: 'test',
      origin: CustomLevelOrigin.mine,
      level: controller.toLevel(
        title: title.isEmpty ? l10n.createEditorNewTitle : title,
        author: author,
      ),
      createdAt: now,
      updatedAt: now,
    );
    // A throwaway store: the test game is never kept.
    final scratch = CustomLevelRepository(CustomLevelStore.inMemory());
    context.navigate(
      CustomPlayIntent(customLevel: CustomLevelPlay(scratch, entry)),
    );
  }

  Future<void> deleteLevel() async {
    final id = entryId;
    if (id == null || !await confirmDelete(context, title)) return;
    await repository.delete(id);
    if (mounted) Navigator.of(context).pop();
  }

  Future<void> confirmLeave() async {
    final l10n = context.l10n;
    final leave = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.createLeaveTitle),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.commonCancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.createLeaveAction),
          ),
        ],
      ),
    );
    if (leave == true && mounted) {
      controller.markSaved();
      _namesChanged = false;
      Navigator.of(context).pop();
    }
  }
}
