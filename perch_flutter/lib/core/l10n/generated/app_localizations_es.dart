// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appName => 'Perch';

  @override
  String get navHome => 'Inicio';

  @override
  String get navActivity => 'Actividad';

  @override
  String get navBudgets => 'Presupuestos';

  @override
  String get navPlans => 'Planes';

  @override
  String get navStats => 'Resumen';

  @override
  String get navAccounts => 'Cuentas';

  @override
  String get navSettings => 'Ajustes';

  @override
  String get addTransaction => 'Agregar movimiento';

  @override
  String get addShort => 'Agregar';

  @override
  String get menu => 'Menú';

  @override
  String get menuOnDevice => 'Tu nido vive en este dispositivo';

  @override
  String get hideAmounts => 'Ocultar montos';

  @override
  String get showAmounts => 'Mostrar montos';

  @override
  String get signInTitle => 'Qué gusto verte';

  @override
  String get signInSubtitle =>
      'Inicia sesión para retomar tu nido justo donde lo dejaste.';

  @override
  String get backupSignInSubtitle =>
      'Inicia sesión o crea una cuenta y Perch moverá los datos de este dispositivo a ella.';

  @override
  String get authEmail => 'Correo electrónico';

  @override
  String get authPassword => 'Contraseña';

  @override
  String get authShowPassword => 'Mostrar contraseña';

  @override
  String get authHidePassword => 'Ocultar contraseña';

  @override
  String get authLogIn => 'Iniciar sesión';

  @override
  String get authForgotPassword => '¿Olvidaste tu contraseña?';

  @override
  String get authNoAccount => '¿Nuevo en Perch?';

  @override
  String get authCreateAccount => 'Crear una cuenta';

  @override
  String get createAccountTitle => 'Crear una cuenta';

  @override
  String get createAccountEmailIntro =>
      'Empieza con tu correo. Perch te enviará un código para confirmar que es tuyo.';

  @override
  String get createAccountPasswordIntro =>
      'Último paso: elige una contraseña para tu cuenta.';

  @override
  String get createAccountFinish => 'Crear cuenta';

  @override
  String get resetPasswordTitle => 'Restablecer contraseña';

  @override
  String get resetPasswordEmailIntro =>
      'Ingresa tu correo y Perch te enviará un código para cambiar tu contraseña.';

  @override
  String get resetPasswordNewIntro => 'Elige una nueva contraseña.';

  @override
  String get resetPasswordFinish => 'Guardar contraseña';

  @override
  String get authSendCode => 'Enviar código';

  @override
  String authCodeIntro(String email) {
    return 'Ingresa el código enviado a $email. Funciona por unos minutos.';
  }

  @override
  String get authCode => 'Código';

  @override
  String get authCheckCode => 'Verificar código';

  @override
  String get authSendNewCode => 'Enviar un nuevo código';

  @override
  String get authNewCodeSent => 'Nuevo código enviado.';

  @override
  String get authNewPassword => 'Nueva contraseña';

  @override
  String get authPasswordRule =>
      'Al menos 8 caracteres, sin espacios al principio ni al final.';

  @override
  String get authEmailInvalid =>
      'Eso no parece un correo válido. Revísalo e intenta de nuevo.';

  @override
  String get authPasswordMissing => 'Ingresa tu contraseña.';

  @override
  String get authPasswordTooWeak =>
      'Usa al menos 8 caracteres, sin espacios al principio ni al final.';

  @override
  String get authCodeMissing => 'Ingresa el código.';

  @override
  String get authWrongCredentials =>
      'Correo o contraseña incorrectos. Revísalos e intenta de nuevo.';

  @override
  String get authTooManyAttempts =>
      'Demasiados intentos. Espera unos minutos e intenta de nuevo.';

  @override
  String get authCodeWrong =>
      'Ese código no funcionó. Revísalo e intenta de nuevo.';

  @override
  String get createAccountCodeWrong =>
      'Ese código no funcionó. Revísalo, o inicia sesión si ya tienes cuenta.';

  @override
  String get authCodeExpired =>
      'Ese código venció. Envía uno nuevo e intenta de nuevo.';

  @override
  String get authPasswordRejected =>
      'No se puede usar esa contraseña. Elige otra e intenta de nuevo.';

  @override
  String get signOut => 'Cerrar sesión';

  @override
  String get signOutTitle => '¿Cerrar sesión?';

  @override
  String get signOutMessage =>
      'Tu nido está respaldado: vuelve a iniciar sesión cuando quieras para seguir donde te quedaste. Elige qué pasa con la copia en este dispositivo.';

  @override
  String get signOutKeepData => 'Mantener datos en este dispositivo';

  @override
  String get signOutClearData => 'Cerrar sesión y limpiar este dispositivo';

  @override
  String get signOutClearedDone => 'Sesión cerrada y dispositivo limpiado.';

  @override
  String get accountGoneTitle => 'Esta cuenta ya no está disponible';

  @override
  String get accountGoneMessage =>
      'La cuenta con sesión iniciada en este dispositivo fue eliminada o bloqueada. Tus datos siguen aquí: exporta un respaldo antes de limpiar, o empieza de cero.';

  @override
  String get accountGoneExportFirst => 'Exportar un respaldo';

  @override
  String get accountGoneSkipExport => 'Limpiar sin exportar';

  @override
  String get deleteConfirmWord => 'ELIMINAR';

  @override
  String get deleteMyAccountAction => 'Eliminar mi información del servidor';

  @override
  String get deleteMyAccountTitle => '¿Eliminar mi cuenta?';

  @override
  String get deleteMyAccountMessage =>
      'Esto elimina de forma permanente tu cuenta y todo lo que contiene: cuentas, movimientos, presupuestos y planes. No se puede deshacer.';

  @override
  String deleteConfirmLabel(String word) {
    return 'Escribe $word para confirmar';
  }

  @override
  String get deleteMyAccountExportFirst => 'Exportar respaldo y luego eliminar';

  @override
  String get deleteMyAccountSkipExport => 'Eliminar sin exportar';

  @override
  String get deleteMyAccountDone => 'Tu cuenta ha sido eliminada.';

  @override
  String get clearDeviceAction => 'Empezar de cero';

  @override
  String get clearDeviceTitle => '¿Empezar de cero en este dispositivo?';

  @override
  String get clearDeviceMessage =>
      'Esto borra todo en este dispositivo: cuentas, movimientos, presupuestos y planes. No se puede deshacer y nada queda respaldado a menos que exportes antes.';

  @override
  String get clearDeviceExportFirst => 'Exportar respaldo y luego limpiar';

  @override
  String get clearDeviceSkipExport => 'Limpiar sin exportar';

  @override
  String get clearDeviceDone => 'Este dispositivo se restableció.';

  @override
  String get welcomeTitle => 'Bienvenido a Perch';

  @override
  String get welcomeSubtitle =>
      'Tu dinero, en casa en este dispositivo. Sin necesidad de cuenta: todo vive aquí hasta que decidas respaldarlo.';

  @override
  String get welcomeStartOnDevice => 'Empezar en este dispositivo';

  @override
  String get welcomeSignIn => 'Ya tengo cuenta';

  @override
  String get backupSection => 'Respaldo y sincronización';

  @override
  String get backupGuestPitch =>
      'Perch funciona por completo en este dispositivo. Crea una cuenta para guardar una copia segura y usar tu nido en otros dispositivos.';

  @override
  String get backupStart => 'Respaldar este dispositivo';

  @override
  String get backupAdoptTitle => '¿Mover tus datos a esta cuenta?';

  @override
  String get backupAdoptMessage =>
      'Todo lo que registraste en este dispositivo se subirá a tu cuenta, y este dispositivo se mantendrá sincronizado desde ahora.';

  @override
  String get backupAdoptConfirm => 'Mover mis datos';

  @override
  String get backupSyncNow => 'Sincronizar ahora';

  @override
  String get backupSynced => 'Respaldado y sincronizado';

  @override
  String get backupNeverSynced => 'Aún sin sincronizar';

  @override
  String backupLastSynced(String when) {
    return 'Última sincronización: $when';
  }

  @override
  String backupPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cambios pendientes de sincronizar',
      one: '1 cambio pendiente de sincronizar',
    );
    return '$_temp0';
  }

  @override
  String get backupUpToDate => 'Todo está respaldado';

  @override
  String get syncSignedOutKeepCopy =>
      'Sesión cerrada. Tus datos siguen en este dispositivo.';

  @override
  String get dataSection => 'Exportar e importar';

  @override
  String get exportData => 'Exportar a JSON';

  @override
  String get exportDataHint => 'Guarda una copia de todo en un solo archivo.';

  @override
  String get importData => 'Importar desde JSON';

  @override
  String get importDataHint =>
      'Agrega todo lo de un respaldo de Perch como registros nuevos, sin tocar lo que ya tienes.';

  @override
  String get importConfirmTitle => '¿Importar este archivo?';

  @override
  String get importConfirmMessage =>
      'Todo lo del archivo se agregará a tu nido como registros nuevos; nada de lo que ya tienes se cambia ni se borra. Importar el mismo archivo dos veces lo agrega dos veces.';

  @override
  String get importAction => 'Importar';

  @override
  String get exportDone => 'Respaldo guardado.';

  @override
  String get importInvalidFile => 'Ese archivo no parece un respaldo de Perch.';

  @override
  String importSummaryAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count registros agregados.',
      one: '1 registro agregado.',
    );
    return '$_temp0';
  }

  @override
  String importSummaryWithSkipped(int imported, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      imported,
      locale: localeName,
      other: '$imported registros agregados',
      one: '1 registro agregado',
    );
    String _temp1 = intl.Intl.pluralLogic(
      skipped,
      locale: localeName,
      other: '$skipped no se pudieron incluir',
      one: '1 no se pudo incluir',
    );
    return '$_temp0; $_temp1.';
  }

  @override
  String get goodMorning => 'Buenos días';

  @override
  String get goodAfternoon => 'Buenas tardes';

  @override
  String get goodEvening => 'Buenas noches';

  @override
  String get bootstrapErrorTitle => 'No pudimos cargar tus ajustes';

  @override
  String get onboardingNameTitle => '¿Cómo te llamamos?';

  @override
  String get onboardingNameSubtitle => 'Lo usaremos para saludarte en Perch.';

  @override
  String get onboardingNameHint => 'Tu nombre';

  @override
  String get onboardingNameRequired => 'Dinos cómo llamarte primero.';

  @override
  String get onboardingCurrencyTitle => '¿Cuál es tu moneda principal?';

  @override
  String get onboardingCurrencySubtitle =>
      'Los totales de todas tus cuentas se convierten a esta moneda. Puedes ajustar la tasa de USD después en Ajustes.';

  @override
  String get onboardingCurrencyHnl => 'HNL (Lempira)';

  @override
  String get onboardingCurrencyHnlHint => 'Recomendada';

  @override
  String get onboardingCurrencyUsd => 'USD (Dólar)';

  @override
  String get onboardingBack => 'Atrás';

  @override
  String get onboardingContinue => 'Continuar';

  @override
  String get onboardingStart => 'Empezar mi nido';

  @override
  String get onboardingImportInstead => '¿Tienes un respaldo? Impórtalo';

  @override
  String get onboardingImportIncomplete =>
      'Importado, pero ese archivo no incluía tu perfil; termina de configurarlo abajo.';

  @override
  String get errorNetwork =>
      'No pudimos conectar con el servidor. Revisa tu conexión e intenta de nuevo.';

  @override
  String get errorServer => 'Algo salió mal de nuestro lado. Intenta de nuevo.';

  @override
  String get errorAuth => 'Tu sesión venció. Inicia sesión de nuevo.';

  @override
  String get errorUnexpected => 'Ocurrió algo inesperado. Intenta de nuevo.';

  @override
  String get loading => 'Cargando';

  @override
  String ofTotal(String total) {
    return 'de $total';
  }

  @override
  String get save => 'Guardar';

  @override
  String get cancel => 'Cancelar';

  @override
  String get delete => 'Eliminar';

  @override
  String get retry => 'Intentar de nuevo';

  @override
  String get done => 'Listo';

  @override
  String get edit => 'Editar';

  @override
  String get today => 'Hoy';

  @override
  String get yesterday => 'Ayer';

  @override
  String get typeExpense => 'Gasto';

  @override
  String get typeIncome => 'Ingreso';

  @override
  String get typeTransfer => 'Transferencia';

  @override
  String get activityIncome => 'Ingresos';

  @override
  String get activityExpenses => 'Gastos';

  @override
  String get activityNet => 'Neto';

  @override
  String get previousMonth => 'Mes anterior';

  @override
  String get nextMonth => 'Mes siguiente';

  @override
  String get backToThisMonth => 'Volver a este mes';

  @override
  String get searchNotes => 'Buscar notas';

  @override
  String get clearSearch => 'Limpiar búsqueda';

  @override
  String get filterAllAccounts => 'Todas las cuentas';

  @override
  String get filterAllCategories => 'Todas las categorías';

  @override
  String get filterAllTypes => 'Todos los tipos';

  @override
  String get clearFilters => 'Limpiar filtros';

  @override
  String get activityEmptyTitle => 'Un mes nuevo';

  @override
  String get activityEmptyMessage =>
      'Aún no hay nada registrado. Agrega tu primer movimiento y Perch llevará la historia al día.';

  @override
  String get activityFilteredEmptyTitle => 'Sin resultados este mes';

  @override
  String get activityFilteredEmptyMessage =>
      'Nada coincide con esos filtros; prueba quitando uno o dos.';

  @override
  String get newEntryTitle => 'Nuevo movimiento';

  @override
  String get editEntryTitle => 'Editar movimiento';

  @override
  String get amountLabel => 'Monto';

  @override
  String get amountHint => '0.00';

  @override
  String get amountInvalid => 'Ingresa un monto mayor a cero.';

  @override
  String get accountLabel => 'Cuenta';

  @override
  String get fromAccountLabel => 'Desde';

  @override
  String get toAccountLabel => 'Hacia';

  @override
  String receivedInLabel(String currency) {
    return 'Recibido en $currency';
  }

  @override
  String get receivedInvalid => 'Ingresa el monto que llegó.';

  @override
  String conversionRateNote(String from, String to) {
    return 'Monedas distintas: dile a Perch cuánto en $to llegó por los $from que enviaste.';
  }

  @override
  String get categoryLabel => 'Categoría';

  @override
  String get dateLabel => 'Fecha';

  @override
  String get pickDate => 'Elegir fecha';

  @override
  String get noteLabel => 'Nota';

  @override
  String get noteHint => 'Agrega una nota (opcional)';

  @override
  String get saveEntry => 'Guardar movimiento';

  @override
  String get entrySaved => 'Movimiento guardado.';

  @override
  String get entryDeleted => 'Movimiento eliminado.';

  @override
  String get deleteEntryTitle => '¿Eliminar este movimiento?';

  @override
  String get deleteEntryAction => 'Eliminar movimiento';

  @override
  String get deleteEntryMessage =>
      'Saldrá de tus saldos y totales. Esto no se puede deshacer.';

  @override
  String get needAccountTitle => 'Agrega una cuenta primero';

  @override
  String get needAccountMessage =>
      'Los movimientos viven en una cuenta. Crea la primera para empezar a registrar.';

  @override
  String get transferNeedsTwoAccounts =>
      'Las transferencias mueven dinero entre dos cuentas; agrega otra cuenta primero.';

  @override
  String get homeNetWorth => 'Todo lo que tienes';

  @override
  String get homeNetThisMonth => 'este mes';

  @override
  String get homeBudgetsLeft => 'Presupuesto restante';

  @override
  String get homeThisMonth => 'Este mes';

  @override
  String get homeAccounts => 'Cuentas';

  @override
  String get homeRecent => 'Movimientos recientes';

  @override
  String get seeAll => 'Ver todo';

  @override
  String get homeNoRecent =>
      'Tus últimos movimientos aparecerán aquí en cuanto agregues algunos.';

  @override
  String get accountsTitle => 'Cuentas';

  @override
  String get acrossAllAccounts => 'En todas tus cuentas';

  @override
  String get addAccount => 'Agregar cuenta';

  @override
  String get accountsPickTitle => 'Elige una cuenta';

  @override
  String get accountsPickMessage =>
      'Su saldo y sus movimientos aparecerán aquí.';

  @override
  String get newAccountTitle => 'Nueva cuenta';

  @override
  String get editAccountTitle => 'Editar cuenta';

  @override
  String get accountNameLabel => 'Nombre';

  @override
  String get accountNameHint => 'ej. BAC cheques';

  @override
  String get accountNameRequired => 'Dale un nombre a la cuenta.';

  @override
  String get accountTypeLabel => 'Tipo';

  @override
  String get accountTypeChecking => 'Corriente';

  @override
  String get accountTypeSavings => 'Ahorros';

  @override
  String get accountTypeCash => 'Efectivo';

  @override
  String get accountTypeCard => 'Tarjeta';

  @override
  String get accountCurrencyLabel => 'Moneda';

  @override
  String get accountCurrencyLocked => 'La moneda se define al crear la cuenta.';

  @override
  String get openingBalanceLabel => 'Saldo inicial';

  @override
  String get openingDateLabel => 'Al';

  @override
  String get openingBalanceHelp =>
      'El saldo con el que arranca esta cuenta, sin necesidad de historial.';

  @override
  String get openingBalanceInvalid => 'Ingresa el saldo inicial.';

  @override
  String get accountIconLabel => 'Ícono';

  @override
  String get accountColorLabel => 'Color';

  @override
  String get archivedLabel => 'Archivada';

  @override
  String get archiveHelp =>
      'Las cuentas archivadas conservan su historial y cuentan en tu total, pero se apartan de la vista.';

  @override
  String get archivedSection => 'Archivadas';

  @override
  String get accountSaved => 'Cuenta guardada.';

  @override
  String get accountDeleted => 'Cuenta eliminada.';

  @override
  String get deleteAccountTitle => '¿Eliminar esta cuenta?';

  @override
  String get deleteAccountAction => 'Eliminar cuenta';

  @override
  String get saveAccount => 'Guardar cuenta';

  @override
  String get deleteAccountMessage =>
      'Sus movimientos se van con ella; las transferencias recibidas en otras cuentas permanecen. Si podrías volver a usarla, archívala mejor.';

  @override
  String get accountsEmptyTitle => 'Tu nido empieza aquí';

  @override
  String get accountsEmptyMessage =>
      'Agrega cada lugar donde vive tu dinero —banco, ahorros, efectivo— con el saldo que tiene hoy.';

  @override
  String startedAt(String amount, String date) {
    return 'Inició con $amount el $date';
  }

  @override
  String get budgetsTitle => 'Presupuestos';

  @override
  String get budgetsLeftToSpend => 'Disponible para gastar';

  @override
  String budgetsLeftToSpendIn(String month) {
    return 'Disponible en $month';
  }

  @override
  String daysToGo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'faltan $days días',
      one: 'último día del mes',
    );
    return '$_temp0';
  }

  @override
  String get saveBudget => 'Guardar presupuesto';

  @override
  String budgetLeft(String amount) {
    return 'quedan $amount';
  }

  @override
  String budgetOver(String amount) {
    return '$amount de más';
  }

  @override
  String budgetSpentOf(String spent, String budget) {
    return '$spent de $budget';
  }

  @override
  String get budgetsNotBudgeted => 'Sin presupuesto aún';

  @override
  String get budgetsEmptyTitle => 'Dale forma a tus meses';

  @override
  String get budgetsEmptyMessage =>
      'Define un monto mensual para una categoría y Perch te mostrará cuánto margen queda; sin regaños, solo el número.';

  @override
  String get setBudget => 'Fijar presupuesto';

  @override
  String get editBudget => 'Editar presupuesto';

  @override
  String get budgetAmountLabel => 'Monto mensual';

  @override
  String get budgetAmountInvalid => 'Ingresa un monto mayor a cero.';

  @override
  String get removeBudget => 'Quitar presupuesto';

  @override
  String get budgetSaved => 'Presupuesto guardado.';

  @override
  String get budgetRemoved => 'Presupuesto quitado.';

  @override
  String spentThisMonth(String amount) {
    return '$amount gastados este mes';
  }

  @override
  String get plansTitle => 'Planes';

  @override
  String get plansEmptyTitle => 'Sueña un poco';

  @override
  String get plansEmptyMessage =>
      'Crea un plan —un viaje, una laptop, un fondo de emergencia— y míralo llenarse poco a poco.';

  @override
  String get addPlan => 'Nuevo plan';

  @override
  String get newPlanTitle => 'Nuevo plan';

  @override
  String get editPlanTitle => 'Editar plan';

  @override
  String get planNameLabel => 'Nombre';

  @override
  String get planNameHint => 'ej. Viaje de diciembre';

  @override
  String get planNameRequired => 'Dale un nombre al plan.';

  @override
  String get planTargetLabel => 'Meta';

  @override
  String get planTargetInvalid => 'Fija una meta mayor a cero.';

  @override
  String get planTargetDateLabel => 'Fecha meta (opcional)';

  @override
  String get planClearTargetDate => 'Sin fecha meta';

  @override
  String get planIconLabel => 'Ícono';

  @override
  String get planNoteLabel => 'Nota';

  @override
  String get planArchiveHelp =>
      'Los planes archivados conservan su historial pero salen de la lista principal.';

  @override
  String get planSaved => 'Plan guardado.';

  @override
  String get planDeleted => 'Plan eliminado.';

  @override
  String get deletePlanTitle => '¿Eliminar este plan?';

  @override
  String get deletePlanAction => 'Eliminar plan';

  @override
  String get savePlan => 'Guardar plan';

  @override
  String get deletePlanMessage =>
      'Su historial de aportes se va con él. Si podrías retomarlo, archívalo mejor.';

  @override
  String savedOfTarget(String saved, String target) {
    return '$saved de $target';
  }

  @override
  String get planReached => 'Alcanzado. Bien hecho.';

  @override
  String get plansSavedSoFar => 'Ahorrado en tus planes';

  @override
  String get plansPickTitle => 'Elige un plan';

  @override
  String get plansPickMessage => 'Su progreso y su historial aparecerán aquí.';

  @override
  String planToGo(String amount) {
    return 'faltan $amount';
  }

  @override
  String planMonthlyPace(String amount, String month) {
    return '$amount al mes llega en $month';
  }

  @override
  String get addContribution => 'Agregar dinero';

  @override
  String get contributionSaved => 'Agregado al plan.';

  @override
  String get contributionDeleted => 'Aporte eliminado.';

  @override
  String get deleteContributionTitle => '¿Quitar este aporte?';

  @override
  String get deleteContributionAction => 'Quitar aporte';

  @override
  String get deleteContributionMessage => 'Saldrá del progreso del plan.';

  @override
  String get contributionsHeader => 'Historial';

  @override
  String get noContributions =>
      'Aún no hay nada aquí; agrega el primer aporte.';

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get profileSection => 'Perfil';

  @override
  String get saveProfile => 'Guardar perfil';

  @override
  String get saveRate => 'Guardar tasa';

  @override
  String get dangerZone => 'Zona de peligro';

  @override
  String get currencyHnlLabel => 'L · HNL';

  @override
  String get currencyUsdLabel => '\$ · USD';

  @override
  String get displayNameLabel => 'Nombre';

  @override
  String get baseCurrencyLabel => 'Moneda principal';

  @override
  String get baseCurrencyHelp =>
      'Los totales en toda la app se convierten a esta moneda.';

  @override
  String get settingsSaved => 'Ajustes guardados.';

  @override
  String get exchangeRateSection => 'Tasa de cambio';

  @override
  String ratePerUnit(String base, String quote) {
    return '$base por 1 $quote';
  }

  @override
  String get exchangeRateHelp =>
      'Se usa para convertir entre tus monedas; pon la tasa que realmente recibes.';

  @override
  String get rateSaved => 'Tasa guardada.';

  @override
  String get rateInvalid => 'Ingresa una tasa mayor a cero.';

  @override
  String get recurringSection => 'Recurrentes';

  @override
  String get recurringManage => 'Movimientos recurrentes';

  @override
  String get recurringManageHint => 'Salario, alquiler, suscripciones';

  @override
  String get recurringTitle => 'Movimientos recurrentes';

  @override
  String get recurringEmptyTitle => 'Configúralo y olvídate';

  @override
  String get recurringEmptyMessage =>
      'Salario, alquiler, suscripciones: Perch puede registrarlos por ti o recordarte cuando toquen.';

  @override
  String get addRule => 'Nuevo movimiento recurrente';

  @override
  String get newRuleTitle => 'Nuevo movimiento recurrente';

  @override
  String get editRuleTitle => 'Editar movimiento recurrente';

  @override
  String get ruleDescriptionLabel => 'Descripción';

  @override
  String get ruleDescriptionHint => 'ej. Alquiler';

  @override
  String get ruleDescriptionRequired => 'Agrega una descripción.';

  @override
  String get frequencyLabel => 'Se repite';

  @override
  String get frequencyWeekly => 'Semanal';

  @override
  String get frequencyBiweekly => 'Cada 2 semanas';

  @override
  String get frequencyMonthly => 'Mensual';

  @override
  String get frequencyYearly => 'Anual';

  @override
  String get nextDueLabel => 'Próxima fecha';

  @override
  String get endDateLabel => 'Termina (opcional)';

  @override
  String get noEndDate => 'Sin fecha fin';

  @override
  String foreignPriceLabel(String currency) {
    return 'Cobrado en $currency';
  }

  @override
  String foreignPriceHelp(String currency) {
    return 'Para suscripciones cobradas en $currency, como Netflix. Perch te recuerda cuando toca y tú confirmas el monto exacto que cobró el banco ese día, porque la tasa cambia.';
  }

  @override
  String foreignAmountLabel(String currency) {
    return 'Precio en $currency';
  }

  @override
  String get autoPostLabel => 'Registrar automáticamente';

  @override
  String get autoPostHelp =>
      'Desactivado significa que Perch te pide confirmar ese día.';

  @override
  String get autoPostForeignPriceHelp =>
      'No disponible aquí: el monto exacto se confirma a mano cada vez, porque está en otra moneda.';

  @override
  String get activeLabel => 'Activa';

  @override
  String get activeHelp =>
      'Las reglas pausadas conservan su lugar pero dejan de registrarse.';

  @override
  String get ruleSaved => 'Regla guardada.';

  @override
  String get ruleDeleted => 'Regla eliminada.';

  @override
  String get deleteRuleTitle => '¿Eliminar esta regla?';

  @override
  String get deleteRuleAction => 'Eliminar regla';

  @override
  String get saveRule => 'Guardar regla';

  @override
  String get deleteRuleMessage =>
      'Los movimientos que ya registró siguen en tu historial.';

  @override
  String get pausedLabel => 'Pausada';

  @override
  String nextDueOn(String date) {
    return 'próximo $date';
  }

  @override
  String get statsInVsOut => 'Seis meses de entradas y salidas';

  @override
  String statsYouSpent(String amount) {
    return 'Gastaste $amount';
  }

  @override
  String statsLessThan(String amount, String month) {
    return '$amount menos que en $month. Bien.';
  }

  @override
  String statsMoreThan(String amount, String month) {
    return '$amount más que en $month.';
  }

  @override
  String statsSameAs(String month) {
    return 'Casi igual que en $month.';
  }

  @override
  String get statsWhereItWent => 'En qué se fue';

  @override
  String get statsOther => 'Otros';

  @override
  String get statsNoSpending => 'Sin gastos registrados este mes.';

  @override
  String get statsEmptyTitle => 'Los números necesitan algo de alimento';

  @override
  String get statsEmptyMessage =>
      'Agrega algunos movimientos y las gráficas se dibujarán solas.';

  @override
  String get dueSection => 'Listos para confirmar';

  @override
  String get confirmAction => 'Confirmar';

  @override
  String get skipAction => 'Omitir';

  @override
  String get confirmedMessage => 'Registrado en tus movimientos.';

  @override
  String get foreignConfirmTitle => '¿Cuánto fue el cobro?';

  @override
  String get foreignPriceReferenceTag => 'referencia';

  @override
  String foreignConfirmMessage(String reference) {
    return 'Precio de referencia: $reference. Escribe lo que realmente se cobró.';
  }

  @override
  String get foreignConfirmEstimateNote =>
      'Estimado con tu tasa de cambio actual; ajústalo para que coincida con tu banco.';

  @override
  String get foreignConfirmRateMissing =>
      'No hay tasa de cambio configurada, así que empieza vacío; agrega una en Ajustes para ver un estimado la próxima vez.';

  @override
  String get skippedMessage => 'Omitido por esta vez.';

  @override
  String get webNoticeTitle => 'Perch vive en tu dispositivo';

  @override
  String get webNoticeBodyPrimary =>
      'Perch guarda tus notas de dinero en un nido privado en tu teléfono o computadora; nada queda en una pestaña del navegador. Así funciona sin conexión y tus datos siguen siendo tuyos.';

  @override
  String get webNoticeBodySecondary =>
      'Para empezar, abre la app en tu teléfono o computadora.';

  @override
  String get spokenPlus => 'más';

  @override
  String get spokenMinus => 'menos';

  @override
  String get spokenHidden => 'monto oculto';

  @override
  String get spokenCurrencyHnl => 'lempiras';

  @override
  String get spokenCurrencyUsd => 'dólares';

  @override
  String get themeModeTooltip => 'Apariencia';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeDark => 'Oscuro';

  @override
  String get languageSection => 'Idioma';

  @override
  String get languageTooltip => 'Idioma';

  @override
  String get languageSystem => 'Sistema';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageSpanish => 'Español';

  @override
  String get categoriesSection => 'Categorías';

  @override
  String get categoriesManage => 'Tus categorías';

  @override
  String get categoriesManageHint =>
      'Agrega, renombra, reordena u organiza dónde van tus movimientos.';

  @override
  String get categoriesTitle => 'Categorías';

  @override
  String get expenseCategories => 'Gastos';

  @override
  String get incomeCategories => 'Ingresos';

  @override
  String get archivedCategories => 'Archivadas';

  @override
  String get showArchived => 'Mostrar';

  @override
  String get hideArchived => 'Ocultar';

  @override
  String get addCategory => 'Agregar categoría';

  @override
  String get newCategoryChip => 'Nueva categoría';

  @override
  String get newCategoryTitle => 'Nueva categoría';

  @override
  String get editCategoryTitle => 'Editar categoría';

  @override
  String get categoryNameLabel => 'Nombre';

  @override
  String get categoryNameRequired => 'Dale un nombre a la categoría.';

  @override
  String get categoryKindLabel => 'Tipo';

  @override
  String get categoryKindExpense => 'Gasto';

  @override
  String get categoryKindIncome => 'Ingreso';

  @override
  String get categoryIconLabel => 'Ícono';

  @override
  String categoryIconOption(int n, int of) {
    return 'Ícono $n de $of';
  }

  @override
  String get saveCategory => 'Guardar categoría';

  @override
  String get reorderHandle => 'Arrastra para reordenar';

  @override
  String get noCategoriesOfKind => 'Ninguna aún.';

  @override
  String get categoryArchivedMeta => 'Archivada';

  @override
  String categoryUsageEntries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count movimientos',
      one: '1 movimiento',
    );
    return '$_temp0';
  }

  @override
  String categoryUsageRules(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reglas recurrentes',
      one: '1 regla recurrente',
    );
    return '$_temp0';
  }

  @override
  String categoryUsageAnd(String entries, String rules) {
    return '$entries y $rules';
  }

  @override
  String get archiveCategoryAction => 'Archivar categoría';

  @override
  String get unarchiveCategoryAction => 'Desarchivar categoría';

  @override
  String get deleteCategoryAction => 'Eliminar categoría';

  @override
  String get mergeCategoryAction => 'Combinar con otra';

  @override
  String get mergeCategoriesConfirm => 'Combinar categorías';

  @override
  String archiveCategoryTitle(String name) {
    return '¿Archivar $name?';
  }

  @override
  String get archiveCategoryMessage =>
      'Saldrá de tus selectores. Los movimientos pasados conservan la etiqueta y puedes desarchivarla cuando quieras.';

  @override
  String deleteCategoryTitle(String name) {
    return '¿Eliminar $name?';
  }

  @override
  String get deleteCategoryMessage =>
      'Nada la usa todavía. Esto no se puede deshacer.';

  @override
  String get categoryBudgetEnds => ' Su presupuesto también termina.';

  @override
  String mergePickTitle(String name) {
    return 'Combinar $name en…';
  }

  @override
  String get mergeNoTargets =>
      'No hay otra categoría de este tipo para combinar.';

  @override
  String mergeConfirmTitle(String from, String into) {
    return '¿Combinar $from en $into?';
  }

  @override
  String mergeConfirmEverything(String from, String into, String budget) {
    return 'Todo se moverá a $into y luego se eliminará $from.$budget Esto no se puede deshacer.';
  }

  @override
  String mergeConfirmSingle(
    String what,
    String from,
    String into,
    String budget,
  ) {
    return 'Se moverá $what a $into y luego se eliminará $from.$budget Esto no se puede deshacer.';
  }

  @override
  String mergeConfirmMultiple(
    String what,
    String from,
    String into,
    String budget,
  ) {
    return 'Se moverán $what a $into y luego se eliminará $from.$budget Esto no se puede deshacer.';
  }

  @override
  String mergeBudgetMoves(String from, String into) {
    return ' El presupuesto de $from también pasa a $into, salvo que ya tenga uno.';
  }

  @override
  String get categorySaved => 'Categoría guardada.';

  @override
  String get categoryArchived => 'Categoría archivada.';

  @override
  String get categoryDeleted => 'Categoría eliminada.';

  @override
  String categoryMerged(String into) {
    return 'Combinada en $into.';
  }

  @override
  String get categoriesReorderFailed =>
      'Perch no pudo guardar ese orden. Intenta de nuevo.';

  @override
  String get valOnboardingRequired =>
      'Completa la configuración inicial antes de usar cuentas.';

  @override
  String get valSettingsNotFound =>
      'No se encontraron tus ajustes; completa la configuración inicial primero.';

  @override
  String valMissingExchangeRate(String currency) {
    return 'No hay tasa de cambio para $currency. Agrega una en Ajustes primero.';
  }

  @override
  String valUnsupportedCurrency(String code) {
    return 'Moneda no admitida: \"$code\".';
  }

  @override
  String get valDisplayNameRequired => 'El nombre no puede estar vacío.';

  @override
  String get valRateMustBePositive => 'La tasa debe ser mayor a cero.';

  @override
  String get valAccountNotFound => 'Cuenta no encontrada.';

  @override
  String get valCategoryNotFound => 'Categoría no encontrada.';

  @override
  String get valCategoryInUse =>
      'Esta categoría tiene movimientos o reglas recurrentes. Archívala o combínala mejor.';

  @override
  String get valCategoryMergeIntoSelf =>
      'Elige una categoría distinta para combinar.';

  @override
  String get valCategoryMergeAcrossKinds =>
      'Solo puedes combinar categorías del mismo tipo.';

  @override
  String valCategoryDuplicate(String name) {
    return 'Ya tienes una categoría llamada $name.';
  }

  @override
  String valCategoryNotIncome(String name) {
    return '\"$name\" no es una categoría de ingresos.';
  }

  @override
  String valCategoryNotExpense(String name) {
    return '\"$name\" no es una categoría de gastos.';
  }

  @override
  String get valInvalidMonth => 'El mes debe estar entre 1 y 12.';

  @override
  String get valAmountMustBePositive => 'El monto debe ser mayor a cero.';

  @override
  String get valTransferNoCategory => 'Las transferencias no llevan categoría.';

  @override
  String get valTransferDestinationRequired =>
      'Elige la cuenta destino de la transferencia.';

  @override
  String get valTransferSameAccount =>
      'Una transferencia necesita dos cuentas distintas.';

  @override
  String valCrossCurrencyAmountRequired(String from, String to) {
    return 'Esta transferencia cruza monedas ($from → $to); ingresa el monto recibido en $to.';
  }

  @override
  String get valDestinationOnlyForTransfers =>
      'Solo las transferencias usan cuenta destino.';

  @override
  String get valProjectNotFound => 'Plan no encontrado.';

  @override
  String get valEntryNotFound => 'Movimiento no encontrado.';

  @override
  String get valBudgetAmountMustBePositive =>
      'El presupuesto necesita un monto mayor a cero.';

  @override
  String get valBudgetExpenseCategoriesOnly =>
      'Los presupuestos aplican solo a categorías de gastos.';

  @override
  String get valContributionNotFound => 'Aporte no encontrado.';

  @override
  String get valPlanNotFound => 'Plan no encontrado.';

  @override
  String get valRecurringNotDueYet => 'Este movimiento todavía no vence.';

  @override
  String get valRecurringDescriptionRequired =>
      'Agrega una descripción a la regla.';

  @override
  String get valRecurringTransfersUnsupported =>
      'Las transferencias recurrentes aún no están disponibles.';

  @override
  String get valForeignPriceIncomplete =>
      'Un precio en moneda extranjera necesita tanto monto como moneda.';

  @override
  String get valForeignPriceRequiresManualConfirm =>
      'Las reglas con precio en otra moneda requieren confirmación manual, porque el cobro exacto se conoce hasta el día del cargo.';

  @override
  String valForeignPriceSameCurrency(String currency) {
    return 'El precio extranjero debe estar en una moneda distinta a la de la cuenta ($currency).';
  }

  @override
  String get valRecurringRuleNotFound => 'Regla recurrente no encontrada.';
}
