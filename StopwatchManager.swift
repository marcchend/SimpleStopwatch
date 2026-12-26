import Foundation
import Combine

/// Gestionnaire partagé du chronomètre.
/// Le singleton `.shared` est utilisé à la fois par l'UI SwiftUI
/// et par les App Intents (raccourcis Siri/Shortcuts).
@MainActor
class StopwatchManager: ObservableObject {

    // MARK: - Singleton

    static let shared = StopwatchManager()

    // MARK: - État publié

    @Published var elapsedTime: TimeInterval = 0
    @Published var isRunning: Bool = false

    // MARK: - État interne

    private var timer: Timer?
    private var startDate: Date?
    private var accumulatedTime: TimeInterval = 0

    private init() {}

    // MARK: - Contrôles

    /// Démarre le chronomètre. Sans effet s'il est déjà en marche.
    func start() {
        guard !isRunning else { return }
        isRunning = true
        startDate = Date()
        timer = Timer.scheduledTimer(withTimeInterval: 0.01, repeats: true) { [weak self] _ in
            guard let self, let startDate = self.startDate else { return }
            Task { @MainActor in
                self.elapsedTime = self.accumulatedTime + Date().timeIntervalSince(startDate)
            }
        }
        RunLoop.main.add(timer!, forMode: .common)
    }

    /// Arrête le chronomètre. Sans effet s'il est déjà arrêté.
    func stop() {
        guard isRunning else { return }
        timer?.invalidate()
        timer = nil
        accumulatedTime = elapsedTime
        startDate = nil
        isRunning = false
    }

    /// Remet le chronomètre à zéro (arrête si en marche).
    func reset() {
        stop()
        elapsedTime = 0
        accumulatedTime = 0
    }

    // MARK: - Formatage

    /// Valeur formatée sous la forme MM:SS.cc
    var formattedTime: String {
        let total = elapsedTime
        let minutes   = Int(total) / 60
        let seconds   = Int(total) % 60
        let hundredths = Int((total * 100).truncatingRemainder(dividingBy: 100))
        return String(format: "%02d:%02d.%02d", minutes, seconds, hundredths)
    }
}
