///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:slang/generated.dart';
import 'strings.g.dart';

// Path: <root>
class TranslationsTr extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsTr({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.tr,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <tr>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsTr _root = this; // ignore: unused_field

	@override 
	TranslationsTr $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsTr(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$app$tr app = _Translations$app$tr._(_root);
	@override late final _Translations$common$tr common = _Translations$common$tr._(_root);
	@override late final _Translations$clock$tr clock = _Translations$clock$tr._(_root);
	@override late final _Translations$presets$tr presets = _Translations$presets$tr._(_root);
	@override late final _Translations$presetEditor$tr presetEditor = _Translations$presetEditor$tr._(_root);
	@override late final _Translations$history$tr history = _Translations$history$tr._(_root);
	@override late final _Translations$settings$tr settings = _Translations$settings$tr._(_root);
	@override late final _Translations$errors$tr errors = _Translations$errors$tr._(_root);
}

// Path: app
class _Translations$app$tr extends Translations$app$en {
	_Translations$app$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Deneme Sınavı Saati';
}

// Path: common
class _Translations$common$tr extends Translations$common$en {
	_Translations$common$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get cancel => 'İptal';
	@override String get save => 'Kaydet';
	@override String get delete => 'Sil';
	@override String get edit => 'Düzenle';
	@override String get duplicate => 'Çoğalt';
	@override String get retry => 'Tekrar Dene';
	@override String get confirm => 'Onayla';
	@override String get clear => 'Temizle';
	@override String hoursShort({required Object hours}) => '${hours} sa';
	@override String minutesShort({required Object minutes}) => '${minutes} dk';
	@override String hoursMinutes({required Object hours, required Object minutes}) => '${hours} sa ${minutes} dk';
}

// Path: clock
class _Translations$clock$tr extends Translations$clock$en {
	_Translations$clock$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Deneme Sınavı Saati';
	@override String get selectPreset => 'Sınav Ön Ayarı Seç';
	@override String get noPresetSelected => 'Duvar Saati Modu';
	@override String get start => 'Başlat';
	@override String get pause => 'Duraklat';
	@override String get resume => 'Devam Et';
	@override String get stop => 'Bitir';
	@override String get reset => 'Sıfırla';
	@override String get tapToHideControls => 'Kontrolleri gizlemek için saate dokunun';
	@override String get tapToShowControls => 'Kontrolleri göstermek için saate dokunun';
	@override String get examCompleted => 'Sınav süresi doldu!';
	@override String reminderLastMinutes({required Object minutes}) => 'Son ${minutes} dakika';
	@override String get stopSessionTitle => 'Sınav Oturumu Bitirilsin mi?';
	@override String get stopSessionMessage => 'Geçen süre oturum geçmişine kaydedilecektir.';
	@override String get presetsTooltip => 'Sınav Ön Ayarları';
	@override String get historyTooltip => 'Oturum Geçmişi';
	@override String get settingsTooltip => 'Ayarlar';
	@override String clockSemanticLabel({required Object time}) => '${time} saatini gösteren analog sınav saati';
}

// Path: presets
class _Translations$presets$tr extends Translations$presets$en {
	_Translations$presets$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Sınav Ön Ayarları';
	@override String get officialSection => 'Resmi Sınavlar';
	@override String get customSection => 'Özel Ön Ayarlarım';
	@override String get emptyCustom => 'Henüz özel ön ayar yok.';
	@override String get createNew => 'Yeni Ön Ayar';
	@override String get officialBadge => 'Ön Tanımlı';
	@override String get selectedPreviewTitle => 'Seçili Ön Ayar';
	@override String remindersCount({required Object count}) => '${count} hatırlatma';
	@override String get noReminders => 'Hatırlatma yok';
	@override String get deleteTitle => 'Ön Ayar Silinsin mi?';
	@override String deleteMessage({required Object name}) => '"${name}" ön ayarı listeden kaldırılsın mı? Geçmiş oturum kayıtları korunacaktır.';
	@override String get switchActiveTitle => 'Sınav Ön Ayarı Değiştirilsin mi?';
	@override String switchActiveMessage({required Object name}) => 'Aktif bir sınav oturumu var. "${name}" ön ayarına geçmek mevcut oturumu bitirecek ve geçen süreyi geçmişe kaydedecektir.';
	@override String get switchConfirm => 'Değiştir';
}

// Path: presetEditor
class _Translations$presetEditor$tr extends Translations$presetEditor$en {
	_Translations$presetEditor$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get createTitle => 'Yeni Sınav Ön Ayarı';
	@override String get editTitle => 'Sınav Ön Ayarını Düzenle';
	@override String get nameLabel => 'Sınav Adı';
	@override String get nameHint => 'örn. TYT Deneme 1';
	@override String get startTime => 'Başlangıç Saati';
	@override String get endTime => 'Bitiş Saati';
	@override String get durationLabel => 'Süre';
	@override String get remindersSection => 'Hatırlatmalar (sınav bitmeden önce)';
	@override String get quickAdd => 'Hızlı Ekle';
	@override String get addCustomReminder => 'Özel';
	@override String get customReminderTitle => 'Hatırlatma Ekle';
	@override String get customReminderHint => 'Bitişe kalan dakika (örn. 20)';
	@override String reminderLabel({required Object minutes}) => 'Son ${minutes} dk';
	@override String get invalidEndTime => 'Bitiş saati başlangıç saatinden sonra olmalıdır.';
}

// Path: history
class _Translations$history$tr extends Translations$history$en {
	_Translations$history$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Oturum Geçmişi';
	@override String get emptyTitle => 'Henüz Oturum Yok';
	@override String get emptySubtitle => 'Tamamlanan ve erken bitirilen sınav oturumları burada görünür.';
	@override String get statusCompleted => 'Tamamlandı';
	@override String get statusStoppedEarly => 'Erken Bitirildi';
	@override String plannedLabel({required Object window}) => 'Planlanan: ${window}';
	@override String elapsedLabel({required Object elapsed}) => 'Geçen Süre: ${elapsed}';
	@override String get deleteTitle => 'Oturum Silinsin mi?';
	@override String get deleteMessage => 'Bu oturum kaydı kalıcı olarak silinsin mi? Bu işlem geri alınamaz.';
	@override String get clearAllTitle => 'Tüm Geçmiş Temizlensin mi?';
	@override String get clearAllMessage => 'Tüm oturum geçmişi kalıcı olarak silinsin mi? Bu işlem geri alınamaz.';
	@override String get clearAllTooltip => 'Geçmişi Temizle';
}

// Path: settings
class _Translations$settings$tr extends Translations$settings$en {
	_Translations$settings$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ayarlar';
	@override String get alertsSection => 'Uyarılar';
	@override String get alertModeTitle => 'Hatırlatma ve Bitiş Uyarısı';
	@override String get alertSound => 'Ses';
	@override String get alertVibration => 'Titreşim';
	@override String get alertBoth => 'Her İkisi';
	@override String get alertSilent => 'Sessiz';
	@override String get testAlert => 'Uyarıyı Test Et';
	@override String get displaySection => 'Ekran ve Görünüm';
	@override String get themeTitle => 'Tema';
	@override String get themeSystem => 'Sistem';
	@override String get themeLight => 'Açık';
	@override String get themeDark => 'Koyu';
	@override String get keepScreenOnTitle => 'Ekranı Açık Tut';
	@override String get keepScreenOnSubtitle => 'Uygulama açıkken ekranın kapanmasını engeller.';
	@override String get languageTitle => 'Dil';
	@override String get languageSystem => 'Sistem';
	@override String get languageEn => 'English';
	@override String get languageTr => 'Türkçe';
	@override String get focusSection => 'Sınav Odaklanması';
	@override String get dndTitle => 'Oturum Sırasında Rahatsız Etme';
	@override String get dndSubtitle => 'Sınav oturumu aktifken bildirimleri otomatik olarak sessize alır.';
	@override String get dndPermissionTitle => 'Rahatsız Etme İzni Gerekli';
	@override String get dndPermissionMessage => 'Sınav oturumları sırasında Rahatsız Etme modunu otomatik açabilmek için Android ayarlarından Sınav Saati uygulamasına izin verin.';
	@override String get dndOpenSettings => 'Ayarları Aç';
	@override String get privacySection => 'Gizlilik ve Tanılama';
	@override String get shareDiagnosticsTitle => 'Tanılama Kayıtlarını Paylaş';
	@override String get shareDiagnosticsSubtitle => 'Uygulamayı geliştirmeye yardımcı olmak için tanılama ve hata kayıtlarının gönderilmesine izin verin.';
}

// Path: errors
class _Translations$errors$tr extends Translations$errors$en {
	_Translations$errors$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get unknown => 'Beklenmeyen bir hata oluştu.';
	@override String get validation => 'Geçersiz giriş.';
	@override String get storage => 'Yerel depolamaya erişilemedi.';
	@override String get platform => 'Cihaz kontrol işlemi başarısız oldu.';
}

/// The flat map containing all translations for locale <tr>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsTr {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'app.title' => 'Deneme Sınavı Saati',
			'common.cancel' => 'İptal',
			'common.save' => 'Kaydet',
			'common.delete' => 'Sil',
			'common.edit' => 'Düzenle',
			'common.duplicate' => 'Çoğalt',
			'common.retry' => 'Tekrar Dene',
			'common.confirm' => 'Onayla',
			'common.clear' => 'Temizle',
			'common.hoursShort' => ({required Object hours}) => '${hours} sa',
			'common.minutesShort' => ({required Object minutes}) => '${minutes} dk',
			'common.hoursMinutes' => ({required Object hours, required Object minutes}) => '${hours} sa ${minutes} dk',
			'clock.title' => 'Deneme Sınavı Saati',
			'clock.selectPreset' => 'Sınav Ön Ayarı Seç',
			'clock.noPresetSelected' => 'Duvar Saati Modu',
			'clock.start' => 'Başlat',
			'clock.pause' => 'Duraklat',
			'clock.resume' => 'Devam Et',
			'clock.stop' => 'Bitir',
			'clock.reset' => 'Sıfırla',
			'clock.tapToHideControls' => 'Kontrolleri gizlemek için saate dokunun',
			'clock.tapToShowControls' => 'Kontrolleri göstermek için saate dokunun',
			'clock.examCompleted' => 'Sınav süresi doldu!',
			'clock.reminderLastMinutes' => ({required Object minutes}) => 'Son ${minutes} dakika',
			'clock.stopSessionTitle' => 'Sınav Oturumu Bitirilsin mi?',
			'clock.stopSessionMessage' => 'Geçen süre oturum geçmişine kaydedilecektir.',
			'clock.presetsTooltip' => 'Sınav Ön Ayarları',
			'clock.historyTooltip' => 'Oturum Geçmişi',
			'clock.settingsTooltip' => 'Ayarlar',
			'clock.clockSemanticLabel' => ({required Object time}) => '${time} saatini gösteren analog sınav saati',
			'presets.title' => 'Sınav Ön Ayarları',
			'presets.officialSection' => 'Resmi Sınavlar',
			'presets.customSection' => 'Özel Ön Ayarlarım',
			'presets.emptyCustom' => 'Henüz özel ön ayar yok.',
			'presets.createNew' => 'Yeni Ön Ayar',
			'presets.officialBadge' => 'Ön Tanımlı',
			'presets.selectedPreviewTitle' => 'Seçili Ön Ayar',
			'presets.remindersCount' => ({required Object count}) => '${count} hatırlatma',
			'presets.noReminders' => 'Hatırlatma yok',
			'presets.deleteTitle' => 'Ön Ayar Silinsin mi?',
			'presets.deleteMessage' => ({required Object name}) => '"${name}" ön ayarı listeden kaldırılsın mı? Geçmiş oturum kayıtları korunacaktır.',
			'presets.switchActiveTitle' => 'Sınav Ön Ayarı Değiştirilsin mi?',
			'presets.switchActiveMessage' => ({required Object name}) => 'Aktif bir sınav oturumu var. "${name}" ön ayarına geçmek mevcut oturumu bitirecek ve geçen süreyi geçmişe kaydedecektir.',
			'presets.switchConfirm' => 'Değiştir',
			'presetEditor.createTitle' => 'Yeni Sınav Ön Ayarı',
			'presetEditor.editTitle' => 'Sınav Ön Ayarını Düzenle',
			'presetEditor.nameLabel' => 'Sınav Adı',
			'presetEditor.nameHint' => 'örn. TYT Deneme 1',
			'presetEditor.startTime' => 'Başlangıç Saati',
			'presetEditor.endTime' => 'Bitiş Saati',
			'presetEditor.durationLabel' => 'Süre',
			'presetEditor.remindersSection' => 'Hatırlatmalar (sınav bitmeden önce)',
			'presetEditor.quickAdd' => 'Hızlı Ekle',
			'presetEditor.addCustomReminder' => 'Özel',
			'presetEditor.customReminderTitle' => 'Hatırlatma Ekle',
			'presetEditor.customReminderHint' => 'Bitişe kalan dakika (örn. 20)',
			'presetEditor.reminderLabel' => ({required Object minutes}) => 'Son ${minutes} dk',
			'presetEditor.invalidEndTime' => 'Bitiş saati başlangıç saatinden sonra olmalıdır.',
			'history.title' => 'Oturum Geçmişi',
			'history.emptyTitle' => 'Henüz Oturum Yok',
			'history.emptySubtitle' => 'Tamamlanan ve erken bitirilen sınav oturumları burada görünür.',
			'history.statusCompleted' => 'Tamamlandı',
			'history.statusStoppedEarly' => 'Erken Bitirildi',
			'history.plannedLabel' => ({required Object window}) => 'Planlanan: ${window}',
			'history.elapsedLabel' => ({required Object elapsed}) => 'Geçen Süre: ${elapsed}',
			'history.deleteTitle' => 'Oturum Silinsin mi?',
			'history.deleteMessage' => 'Bu oturum kaydı kalıcı olarak silinsin mi? Bu işlem geri alınamaz.',
			'history.clearAllTitle' => 'Tüm Geçmiş Temizlensin mi?',
			'history.clearAllMessage' => 'Tüm oturum geçmişi kalıcı olarak silinsin mi? Bu işlem geri alınamaz.',
			'history.clearAllTooltip' => 'Geçmişi Temizle',
			'settings.title' => 'Ayarlar',
			'settings.alertsSection' => 'Uyarılar',
			'settings.alertModeTitle' => 'Hatırlatma ve Bitiş Uyarısı',
			'settings.alertSound' => 'Ses',
			'settings.alertVibration' => 'Titreşim',
			'settings.alertBoth' => 'Her İkisi',
			'settings.alertSilent' => 'Sessiz',
			'settings.testAlert' => 'Uyarıyı Test Et',
			'settings.displaySection' => 'Ekran ve Görünüm',
			'settings.themeTitle' => 'Tema',
			'settings.themeSystem' => 'Sistem',
			'settings.themeLight' => 'Açık',
			'settings.themeDark' => 'Koyu',
			'settings.keepScreenOnTitle' => 'Ekranı Açık Tut',
			'settings.keepScreenOnSubtitle' => 'Uygulama açıkken ekranın kapanmasını engeller.',
			'settings.languageTitle' => 'Dil',
			'settings.languageSystem' => 'Sistem',
			'settings.languageEn' => 'English',
			'settings.languageTr' => 'Türkçe',
			'settings.focusSection' => 'Sınav Odaklanması',
			'settings.dndTitle' => 'Oturum Sırasında Rahatsız Etme',
			'settings.dndSubtitle' => 'Sınav oturumu aktifken bildirimleri otomatik olarak sessize alır.',
			'settings.dndPermissionTitle' => 'Rahatsız Etme İzni Gerekli',
			'settings.dndPermissionMessage' => 'Sınav oturumları sırasında Rahatsız Etme modunu otomatik açabilmek için Android ayarlarından Sınav Saati uygulamasına izin verin.',
			'settings.dndOpenSettings' => 'Ayarları Aç',
			'settings.privacySection' => 'Gizlilik ve Tanılama',
			'settings.shareDiagnosticsTitle' => 'Tanılama Kayıtlarını Paylaş',
			'settings.shareDiagnosticsSubtitle' => 'Uygulamayı geliştirmeye yardımcı olmak için tanılama ve hata kayıtlarının gönderilmesine izin verin.',
			'errors.unknown' => 'Beklenmeyen bir hata oluştu.',
			'errors.validation' => 'Geçersiz giriş.',
			'errors.storage' => 'Yerel depolamaya erişilemedi.',
			'errors.platform' => 'Cihaz kontrol işlemi başarısız oldu.',
			_ => null,
		};
	}
}
