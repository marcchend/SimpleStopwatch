import AppIntents

// ─────────────────────────────────────────────────────────────────────────────
// MARK: - 1. Démarrer le chronomètre
// ─────────────────────────────────────────────────────────────────────────────

struct StartStopwatchIntent: AppIntent {

    static var title: LocalizedStringResource = "Démarrer le chronomètre"
    static var description = IntentDescription(
        "Démarre le chronomètre de l'application Chronomètre.",
        categoryName: "Contrôle"
    )

    /// Icône affichée dans l'app Raccourcis
    static var openAppWhenRun = false

    @MainActor
    func perform() async throws -> some IntentResult & ProvidesDialog {
        let manager = StopwatchManager.shared
        if manager.isRunning {
            return .result(dialog: "Le chronomètre est déjà en marche.")
        }
        manager.start()
        return .result(dialog: "Chronomètre démarré !")
    }
}

// ─────────────────────────────────────────────────────────────────────────────
// MARK: - 2. Arrêter le chronomètre
// ─────────────────────────────────────────────────────────────────────────────

struct StopStopwatchIntent: AppIntent {

    static var title: LocalizedStringResource = "Arrêter le chronomètre"
    static var description = IntentDescription(
        "Arrête le chronomètre de l'application Chronomètre.",
        categoryName: "Contrôle"
    )

    static var openAppWhenRun = false

    @MainActor
    func perform() async throws -> some IntentResult & ProvidesDialog {
        let manager = StopwatchManager.shared
        if !manager.isRunning {
            return .result(dialog: "Le chronomètre est déjà arrêté.")
        }
        manager.stop()
        let time = manager.formattedTime
        return .result(dialog: "Chronomètre arrêté. Temps : \(time).")
    }
}

// ─────────────────────────────────────────────────────────────────────────────
// MARK: - 3. Obtenir la valeur du chronomètre
// ─────────────────────────────────────────────────────────────────────────────

struct GetStopwatchValueIntent: AppIntent {

    static var title: LocalizedStringResource = "Obtenir la valeur du chronomètre"
    static var description = IntentDescription(
        "Retourne la valeur actuelle du chronomètre en secondes (décimales).",
        categoryName: "Information"
    )

    static var openAppWhenRun = false

    @MainActor
    func perform() async throws -> some IntentResult
                                    & ReturnsValue<Double>
                                    & ProvidesDialog {
        let manager = StopwatchManager.shared
        let elapsed = manager.elapsedTime
        let formatted = manager.formattedTime
        let stateLabel = manager.isRunning ? "en marche" : "arrêté"
        return .result(
            value: elapsed,
            dialog: "Le chronomètre (\(stateLabel)) affiche \(formatted)."
        )
    }
}

// ─────────────────────────────────────────────────────────────────────────────
// MARK: - Déclaration des raccourcis suggérés (App Shortcuts)
// ─────────────────────────────────────────────────────────────────────────────
// Ces phrases permettent à Siri de reconnaître les raccourcis sans que
// l'utilisateur ait besoin de les créer manuellement dans l'app Raccourcis.

struct ChronometreShortcuts: AppShortcutsProvider {

    static var appShortcuts: [AppShortcut] {
        AppShortcut(
            intent: StartStopwatchIntent(),
            phrases: [
                "Démarre le chronomètre dans \(.applicationName)",
                "Lance le chronomètre \(.applicationName)",
                "Démarrer chronomètre"
            ],
            shortTitle: "Démarrer",
            systemImageName: "play.fill"
        )
        AppShortcut(
            intent: StopStopwatchIntent(),
            phrases: [
                "Arrête le chronomètre dans \(.applicationName)",
                "Stoppe le chronomètre \(.applicationName)",
                "Arrêter chronomètre"
            ],
            shortTitle: "Arrêter",
            systemImageName: "stop.fill"
        )
        AppShortcut(
            intent: GetStopwatchValueIntent(),
            phrases: [
                "Quel est le temps du chronomètre dans \(.applicationName)",
                "Temps du chronomètre \(.applicationName)",
                "Valeur chronomètre"
            ],
            shortTitle: "Lire le temps",
            systemImageName: "timer"
        )
    }
}
