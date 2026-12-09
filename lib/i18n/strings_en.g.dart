///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

part of 'strings.g.dart';

// Path: <root>
typedef TranslationsEn = Translations; // ignore: unused_element
class Translations with BaseTranslations<AppLocale, Translations> {
	/// Returns the current translations of the given [context].
	///
	/// Usage:
	/// final t = Translations.of(context);
	static Translations of(BuildContext context) => InheritedLocaleData.of<AppLocale, Translations>(context).translations;

	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	Translations({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.en,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <en>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	dynamic operator[](String key) => _meta.getTranslation(key);

	late final Translations _root = this; // ignore: unused_field

	Translations $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => Translations(meta: meta ?? this.$meta);

	// Translations
	late final Translations$app$en app = Translations$app$en.internal(_root);
	late final Translations$common$en common = Translations$common$en.internal(_root);
	late final Translations$clock$en clock = Translations$clock$en.internal(_root);
	late final Translations$presets$en presets = Translations$presets$en.internal(_root);
	late final Translations$presetEditor$en presetEditor = Translations$presetEditor$en.internal(_root);
	late final Translations$history$en history = Translations$history$en.internal(_root);
	late final Translations$settings$en settings = Translations$settings$en.internal(_root);
	late final Translations$errors$en errors = Translations$errors$en.internal(_root);
}

// Path: app
class Translations$app$en {
	Translations$app$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Mock Exam Clock'
	String get title => 'Mock Exam Clock';
}

// Path: common
class Translations$common$en {
	Translations$common$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Cancel'
	String get cancel => 'Cancel';

	/// en: 'Save'
	String get save => 'Save';

	/// en: 'Delete'
	String get delete => 'Delete';

	/// en: 'Edit'
	String get edit => 'Edit';

	/// en: 'Duplicate'
	String get duplicate => 'Duplicate';

	/// en: 'Retry'
	String get retry => 'Retry';

	/// en: 'Confirm'
	String get confirm => 'Confirm';

	/// en: 'Clear'
	String get clear => 'Clear';

	/// en: '${hours}h'
	String hoursShort({required Object hours}) => '${hours}h';

	/// en: '${minutes}m'
	String minutesShort({required Object minutes}) => '${minutes}m';

	/// en: '${hours}h ${minutes}m'
	String hoursMinutes({required Object hours, required Object minutes}) => '${hours}h ${minutes}m';
}

// Path: clock
class Translations$clock$en {
	Translations$clock$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Mock Exam Clock'
	String get title => 'Mock Exam Clock';

	/// en: 'Select Exam Preset'
	String get selectPreset => 'Select Exam Preset';

	/// en: 'Wall Clock Mode'
	String get noPresetSelected => 'Wall Clock Mode';

	/// en: 'Start'
	String get start => 'Start';

	/// en: 'Pause'
	String get pause => 'Pause';

	/// en: 'Resume'
	String get resume => 'Resume';

	/// en: 'Stop'
	String get stop => 'Stop';

	/// en: 'Reset'
	String get reset => 'Reset';

	/// en: 'Tap clock to hide controls'
	String get tapToHideControls => 'Tap clock to hide controls';

	/// en: 'Tap clock to show controls'
	String get tapToShowControls => 'Tap clock to show controls';

	/// en: 'Exam time is up!'
	String get examCompleted => 'Exam time is up!';

	/// en: 'Last ${minutes} minutes'
	String reminderLastMinutes({required Object minutes}) => 'Last ${minutes} minutes';

	/// en: 'Stop Exam Session?'
	String get stopSessionTitle => 'Stop Exam Session?';

	/// en: 'Your elapsed time will be saved to session history.'
	String get stopSessionMessage => 'Your elapsed time will be saved to session history.';

	/// en: 'Exam Presets'
	String get presetsTooltip => 'Exam Presets';

	/// en: 'Session History'
	String get historyTooltip => 'Session History';

	/// en: 'Settings'
	String get settingsTooltip => 'Settings';

	/// en: 'Analog exam clock showing ${time}'
	String clockSemanticLabel({required Object time}) => 'Analog exam clock showing ${time}';
}

// Path: presets
class Translations$presets$en {
	Translations$presets$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Exam Presets'
	String get title => 'Exam Presets';

	/// en: 'Official Exams'
	String get officialSection => 'Official Exams';

	/// en: 'My Presets'
	String get customSection => 'My Presets';

	/// en: 'No custom presets yet.'
	String get emptyCustom => 'No custom presets yet.';

	/// en: 'New Preset'
	String get createNew => 'New Preset';

	/// en: 'Predefined'
	String get officialBadge => 'Predefined';

	/// en: 'Selected Preset'
	String get selectedPreviewTitle => 'Selected Preset';

	/// en: '${count} reminders'
	String remindersCount({required Object count}) => '${count} reminders';

	/// en: 'No reminders'
	String get noReminders => 'No reminders';

	/// en: 'Delete Preset?'
	String get deleteTitle => 'Delete Preset?';

	/// en: 'Remove "${name}" from your presets? Past session history will be preserved.'
	String deleteMessage({required Object name}) => 'Remove "${name}" from your presets? Past session history will be preserved.';

	/// en: 'Switch Exam Preset?'
	String get switchActiveTitle => 'Switch Exam Preset?';

	/// en: 'An exam session is currently active. Switching to "${name}" will stop the current session and save elapsed time to history.'
	String switchActiveMessage({required Object name}) => 'An exam session is currently active. Switching to "${name}" will stop the current session and save elapsed time to history.';

	/// en: 'Switch'
	String get switchConfirm => 'Switch';
}

// Path: presetEditor
class Translations$presetEditor$en {
	Translations$presetEditor$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'New Exam Preset'
	String get createTitle => 'New Exam Preset';

	/// en: 'Edit Exam Preset'
	String get editTitle => 'Edit Exam Preset';

	/// en: 'Exam Name'
	String get nameLabel => 'Exam Name';

	/// en: 'e.g. TYT Mock 1'
	String get nameHint => 'e.g. TYT Mock 1';

	/// en: 'Start Time'
	String get startTime => 'Start Time';

	/// en: 'End Time'
	String get endTime => 'End Time';

	/// en: 'Duration'
	String get durationLabel => 'Duration';

	/// en: 'Reminders (before exam ends)'
	String get remindersSection => 'Reminders (before exam ends)';

	/// en: 'Quick Add'
	String get quickAdd => 'Quick Add';

	/// en: 'Custom'
	String get addCustomReminder => 'Custom';

	/// en: 'Add Reminder'
	String get customReminderTitle => 'Add Reminder';

	/// en: 'Minutes before end (e.g. 20)'
	String get customReminderHint => 'Minutes before end (e.g. 20)';

	/// en: 'Last ${minutes} min'
	String reminderLabel({required Object minutes}) => 'Last ${minutes} min';

	/// en: 'End time must be after start time.'
	String get invalidEndTime => 'End time must be after start time.';
}

// Path: history
class Translations$history$en {
	Translations$history$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Session History'
	String get title => 'Session History';

	/// en: 'No Sessions Yet'
	String get emptyTitle => 'No Sessions Yet';

	/// en: 'Completed and stopped exam sessions will appear here.'
	String get emptySubtitle => 'Completed and stopped exam sessions will appear here.';

	/// en: 'Completed'
	String get statusCompleted => 'Completed';

	/// en: 'Stopped Early'
	String get statusStoppedEarly => 'Stopped Early';

	/// en: 'Planned: ${window}'
	String plannedLabel({required Object window}) => 'Planned: ${window}';

	/// en: 'Elapsed: ${elapsed}'
	String elapsedLabel({required Object elapsed}) => 'Elapsed: ${elapsed}';

	/// en: 'Delete Session?'
	String get deleteTitle => 'Delete Session?';

	/// en: 'Permanently delete this session record? This cannot be undone.'
	String get deleteMessage => 'Permanently delete this session record? This cannot be undone.';

	/// en: 'Clear All History?'
	String get clearAllTitle => 'Clear All History?';

	/// en: 'Permanently delete all session history records? This cannot be undone.'
	String get clearAllMessage => 'Permanently delete all session history records? This cannot be undone.';

	/// en: 'Clear History'
	String get clearAllTooltip => 'Clear History';
}

// Path: settings
class Translations$settings$en {
	Translations$settings$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Settings'
	String get title => 'Settings';

	/// en: 'Alerts'
	String get alertsSection => 'Alerts';

	/// en: 'Reminder & End Feedback'
	String get alertModeTitle => 'Reminder & End Feedback';

	/// en: 'Sound'
	String get alertSound => 'Sound';

	/// en: 'Vibration'
	String get alertVibration => 'Vibration';

	/// en: 'Both'
	String get alertBoth => 'Both';

	/// en: 'Silent'
	String get alertSilent => 'Silent';

	/// en: 'Test Alert'
	String get testAlert => 'Test Alert';

	/// en: 'Display & Appearance'
	String get displaySection => 'Display & Appearance';

	/// en: 'Theme'
	String get themeTitle => 'Theme';

	/// en: 'System'
	String get themeSystem => 'System';

	/// en: 'Light'
	String get themeLight => 'Light';

	/// en: 'Dark'
	String get themeDark => 'Dark';

	/// en: 'Keep Screen On'
	String get keepScreenOnTitle => 'Keep Screen On';

	/// en: 'Prevent the screen from turning off while the app is open.'
	String get keepScreenOnSubtitle => 'Prevent the screen from turning off while the app is open.';

	/// en: 'Language'
	String get languageTitle => 'Language';

	/// en: 'System'
	String get languageSystem => 'System';

	/// en: 'English'
	String get languageEn => 'English';

	/// en: 'Türkçe'
	String get languageTr => 'Türkçe';

	/// en: 'Exam Focus'
	String get focusSection => 'Exam Focus';

	/// en: 'Do Not Disturb During Session'
	String get dndTitle => 'Do Not Disturb During Session';

	/// en: 'Automatically silence notifications while an exam session is running.'
	String get dndSubtitle => 'Automatically silence notifications while an exam session is running.';

	/// en: 'Do Not Disturb Access Required'
	String get dndPermissionTitle => 'Do Not Disturb Access Required';

	/// en: 'To automatically enable Do Not Disturb during exam sessions, please allow Exam Clock in Android's Do Not Disturb settings.'
	String get dndPermissionMessage => 'To automatically enable Do Not Disturb during exam sessions, please allow Exam Clock in Android\'s Do Not Disturb settings.';

	/// en: 'Open Settings'
	String get dndOpenSettings => 'Open Settings';

	/// en: 'Privacy & Diagnostics'
	String get privacySection => 'Privacy & Diagnostics';

	/// en: 'Share Diagnostic Logs'
	String get shareDiagnosticsTitle => 'Share Diagnostic Logs';

	/// en: 'Allow sending diagnostic and error logs to help improve the app.'
	String get shareDiagnosticsSubtitle => 'Allow sending diagnostic and error logs to help improve the app.';
}

// Path: errors
class Translations$errors$en {
	Translations$errors$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'An unexpected error occurred.'
	String get unknown => 'An unexpected error occurred.';

	/// en: 'Invalid input.'
	String get validation => 'Invalid input.';

	/// en: 'Could not access local storage.'
	String get storage => 'Could not access local storage.';

	/// en: 'Device control action failed.'
	String get platform => 'Device control action failed.';
}

/// The flat map containing all translations for locale <en>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on Translations {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'app.title' => 'Mock Exam Clock',
			'common.cancel' => 'Cancel',
			'common.save' => 'Save',
			'common.delete' => 'Delete',
			'common.edit' => 'Edit',
			'common.duplicate' => 'Duplicate',
			'common.retry' => 'Retry',
			'common.confirm' => 'Confirm',
			'common.clear' => 'Clear',
			'common.hoursShort' => ({required Object hours}) => '${hours}h',
			'common.minutesShort' => ({required Object minutes}) => '${minutes}m',
			'common.hoursMinutes' => ({required Object hours, required Object minutes}) => '${hours}h ${minutes}m',
			'clock.title' => 'Mock Exam Clock',
			'clock.selectPreset' => 'Select Exam Preset',
			'clock.noPresetSelected' => 'Wall Clock Mode',
			'clock.start' => 'Start',
			'clock.pause' => 'Pause',
			'clock.resume' => 'Resume',
			'clock.stop' => 'Stop',
			'clock.reset' => 'Reset',
			'clock.tapToHideControls' => 'Tap clock to hide controls',
			'clock.tapToShowControls' => 'Tap clock to show controls',
			'clock.examCompleted' => 'Exam time is up!',
			'clock.reminderLastMinutes' => ({required Object minutes}) => 'Last ${minutes} minutes',
			'clock.stopSessionTitle' => 'Stop Exam Session?',
			'clock.stopSessionMessage' => 'Your elapsed time will be saved to session history.',
			'clock.presetsTooltip' => 'Exam Presets',
			'clock.historyTooltip' => 'Session History',
			'clock.settingsTooltip' => 'Settings',
			'clock.clockSemanticLabel' => ({required Object time}) => 'Analog exam clock showing ${time}',
			'presets.title' => 'Exam Presets',
			'presets.officialSection' => 'Official Exams',
			'presets.customSection' => 'My Presets',
			'presets.emptyCustom' => 'No custom presets yet.',
			'presets.createNew' => 'New Preset',
			'presets.officialBadge' => 'Predefined',
			'presets.selectedPreviewTitle' => 'Selected Preset',
			'presets.remindersCount' => ({required Object count}) => '${count} reminders',
			'presets.noReminders' => 'No reminders',
			'presets.deleteTitle' => 'Delete Preset?',
			'presets.deleteMessage' => ({required Object name}) => 'Remove "${name}" from your presets? Past session history will be preserved.',
			'presets.switchActiveTitle' => 'Switch Exam Preset?',
			'presets.switchActiveMessage' => ({required Object name}) => 'An exam session is currently active. Switching to "${name}" will stop the current session and save elapsed time to history.',
			'presets.switchConfirm' => 'Switch',
			'presetEditor.createTitle' => 'New Exam Preset',
			'presetEditor.editTitle' => 'Edit Exam Preset',
			'presetEditor.nameLabel' => 'Exam Name',
			'presetEditor.nameHint' => 'e.g. TYT Mock 1',
			'presetEditor.startTime' => 'Start Time',
			'presetEditor.endTime' => 'End Time',
			'presetEditor.durationLabel' => 'Duration',
			'presetEditor.remindersSection' => 'Reminders (before exam ends)',
			'presetEditor.quickAdd' => 'Quick Add',
			'presetEditor.addCustomReminder' => 'Custom',
			'presetEditor.customReminderTitle' => 'Add Reminder',
			'presetEditor.customReminderHint' => 'Minutes before end (e.g. 20)',
			'presetEditor.reminderLabel' => ({required Object minutes}) => 'Last ${minutes} min',
			'presetEditor.invalidEndTime' => 'End time must be after start time.',
			'history.title' => 'Session History',
			'history.emptyTitle' => 'No Sessions Yet',
			'history.emptySubtitle' => 'Completed and stopped exam sessions will appear here.',
			'history.statusCompleted' => 'Completed',
			'history.statusStoppedEarly' => 'Stopped Early',
			'history.plannedLabel' => ({required Object window}) => 'Planned: ${window}',
			'history.elapsedLabel' => ({required Object elapsed}) => 'Elapsed: ${elapsed}',
			'history.deleteTitle' => 'Delete Session?',
			'history.deleteMessage' => 'Permanently delete this session record? This cannot be undone.',
			'history.clearAllTitle' => 'Clear All History?',
			'history.clearAllMessage' => 'Permanently delete all session history records? This cannot be undone.',
			'history.clearAllTooltip' => 'Clear History',
			'settings.title' => 'Settings',
			'settings.alertsSection' => 'Alerts',
			'settings.alertModeTitle' => 'Reminder & End Feedback',
			'settings.alertSound' => 'Sound',
			'settings.alertVibration' => 'Vibration',
			'settings.alertBoth' => 'Both',
			'settings.alertSilent' => 'Silent',
			'settings.testAlert' => 'Test Alert',
			'settings.displaySection' => 'Display & Appearance',
			'settings.themeTitle' => 'Theme',
			'settings.themeSystem' => 'System',
			'settings.themeLight' => 'Light',
			'settings.themeDark' => 'Dark',
			'settings.keepScreenOnTitle' => 'Keep Screen On',
			'settings.keepScreenOnSubtitle' => 'Prevent the screen from turning off while the app is open.',
			'settings.languageTitle' => 'Language',
			'settings.languageSystem' => 'System',
			'settings.languageEn' => 'English',
			'settings.languageTr' => 'Türkçe',
			'settings.focusSection' => 'Exam Focus',
			'settings.dndTitle' => 'Do Not Disturb During Session',
			'settings.dndSubtitle' => 'Automatically silence notifications while an exam session is running.',
			'settings.dndPermissionTitle' => 'Do Not Disturb Access Required',
			'settings.dndPermissionMessage' => 'To automatically enable Do Not Disturb during exam sessions, please allow Exam Clock in Android\'s Do Not Disturb settings.',
			'settings.dndOpenSettings' => 'Open Settings',
			'settings.privacySection' => 'Privacy & Diagnostics',
			'settings.shareDiagnosticsTitle' => 'Share Diagnostic Logs',
			'settings.shareDiagnosticsSubtitle' => 'Allow sending diagnostic and error logs to help improve the app.',
			'errors.unknown' => 'An unexpected error occurred.',
			'errors.validation' => 'Invalid input.',
			'errors.storage' => 'Could not access local storage.',
			'errors.platform' => 'Device control action failed.',
			_ => null,
		};
	}
}
