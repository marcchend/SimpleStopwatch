import SwiftUI

struct ContentView: View {

    @EnvironmentObject private var manager: StopwatchManager

    // Animation du ring de progression
    @State private var ringRotation: Double = 0

    var body: some View {
        ZStack {
            // ── Fond ──────────────────────────────────────────────────────
            Color(uiColor: .systemBackground)
                .ignoresSafeArea()

            VStack(spacing: 48) {

                // ── Titre ─────────────────────────────────────────────────
                Text("Chronomètre")
                    .font(.system(size: 17, weight: .semibold, design: .rounded))
                    .foregroundStyle(.secondary)

                // ── Affichage principal ───────────────────────────────────
                ZStack {
                    // Cercle de fond
                    Circle()
                        .stroke(Color.secondary.opacity(0.12), lineWidth: 8)
                        .frame(width: 260, height: 260)

                    // Arc animé (tourne quand en marche)
                    Circle()
                        .trim(from: 0, to: manager.isRunning ? 1 : 0)
                        .stroke(
                            AngularGradient(
                                colors: [.blue, .cyan, .blue],
                                center: .center
                            ),
                            style: StrokeStyle(lineWidth: 8, lineCap: .round)
                        )
                        .frame(width: 260, height: 260)
                        .rotationEffect(.degrees(ringRotation - 90))
                        .animation(
                            manager.isRunning
                                ? .linear(duration: 2).repeatForever(autoreverses: false)
                                : .easeOut(duration: 0.3),
                            value: ringRotation
                        )

                    // Temps
                    VStack(spacing: 4) {
                        Text(manager.formattedTime)
                            .font(.system(size: 52, weight: .thin, design: .monospaced))
                            .monospacedDigit()
                            .contentTransition(.numericText())
                            .animation(.linear(duration: 0.05), value: manager.formattedTime)

                        Text(manager.isRunning ? "En marche" : "Arrêté")
                            .font(.system(size: 13, weight: .medium, design: .rounded))
                            .foregroundStyle(manager.isRunning ? .green : .secondary)
                            .animation(.easeInOut(duration: 0.2), value: manager.isRunning)
                    }
                }
                .onChange(of: manager.isRunning) { _, running in
                    if running {
                        withAnimation(.linear(duration: 2).repeatForever(autoreverses: false)) {
                            ringRotation += 360
                        }
                    } else {
                        withAnimation(.easeOut(duration: 0.3)) {
                            ringRotation = 0
                        }
                    }
                }

                // ── Boutons ───────────────────────────────────────────────
                HStack(spacing: 24) {
                    // Réinitialiser
                    Button {
                        manager.reset()
                    } label: {
                        Image(systemName: "arrow.counterclockwise")
                            .font(.system(size: 20, weight: .medium))
                            .frame(width: 60, height: 60)
                            .background(Color.secondary.opacity(0.12), in: Circle())
                    }
                    .foregroundStyle(.primary)
                    .disabled(manager.elapsedTime == 0)

                    // Démarrer / Arrêter (bouton principal)
                    Button {
                        if manager.isRunning {
                            manager.stop()
                        } else {
                            manager.start()
                        }
                    } label: {
                        Image(systemName: manager.isRunning ? "stop.fill" : "play.fill")
                            .font(.system(size: 28, weight: .medium))
                            .frame(width: 80, height: 80)
                            .background(manager.isRunning ? Color.red : Color.blue, in: Circle())
                            .foregroundStyle(.white)
                    }
                    .buttonStyle(.plain)
                    .animation(.spring(duration: 0.25), value: manager.isRunning)

                    // Espace symétrique
                    Color.clear.frame(width: 60, height: 60)
                }
            }
            .padding()
        }
    }
}

#Preview {
    ContentView()
        .environmentObject(StopwatchManager.shared)
}
