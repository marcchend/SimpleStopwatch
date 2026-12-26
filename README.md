# Chronomètre — App iOS avec Raccourcis Apple

Application iOS minimaliste de chronomètre exposant **3 raccourcis Siri / Shortcuts** via le framework **App Intents** (iOS 16+).

---

## 📁 Structure du projet

```
Chronometre/
├── StopwatchApp.swift       # Point d'entrée @main
├── ContentView.swift        # Interface SwiftUI
├── StopwatchManager.swift   # Logique et état partagé (singleton @MainActor)
├── StopwatchIntents.swift   # App Intents + AppShortcutsProvider
└── README.md
```

---

## 🔌 Raccourcis disponibles

| Raccourci | Intent Swift | Retour |
|---|---|---|
| **Démarrer le chronomètre** | `StartStopwatchIntent` | Dialogue Siri |
| **Arrêter le chronomètre** | `StopStopwatchIntent` | Dialogue Siri + temps |
| **Obtenir la valeur du chronomètre** | `GetStopwatchValueIntent` | `Double` (secondes) + dialogue |

Les raccourcis apparaissent **automatiquement** dans l'app Raccourcis et sont activables par Siri grâce à `AppShortcutsProvider`.

### Phrases Siri reconnues (exemples)
- *"Démarre le chronomètre dans Chronomètre"*
- *"Arrête le chronomètre dans Chronomètre"*
- *"Quel est le temps du chronomètre dans Chronomètre"*

---

## 🛠 Intégration dans Xcode

1. **Créer un nouveau projet** : `File › New › Project › App` (SwiftUI, Swift).
2. **Copier les 4 fichiers `.swift`** dans le groupe principal du projet.
3. Supprimer le fichier `ContentView.swift` généré par Xcode (remplacé).
4. **Déploiement minimum** : iOS 16.0 (requis pour `AppIntent` et `AppShortcutsProvider`).
5. **Build & Run** sur simulateur ou appareil réel.

### Autorisation Siri (optionnel)
Pour que Siri confirme vocalement, ajoutez dans `Info.plist` :
```xml
<key>NSSiriUsageDescription</key>
<string>Siri peut contrôler votre chronomètre.</string>
```

---

## ⚙️ Architecture

```
StopwatchManager (singleton @MainActor)
        │
        ├── ContentView (SwiftUI) — lecture via @EnvironmentObject
        │
        └── App Intents — lecture/écriture directe via .shared
                ├── StartStopwatchIntent
                ├── StopStopwatchIntent
                └── GetStopwatchValueIntent
```

`StopwatchManager.shared` est le point central : l'UI et les intents partagent le même état, donc un raccourci Siri démarre/arrête le vrai chronomètre visible dans l'app.

---

## 📋 Utilisation dans l'app Raccourcis

1. Ouvrir **Raccourcis** sur l'iPhone.
2. Appuyer sur **+** › **Ajouter une action** › rechercher *"Chronomètre"*.
3. Les 3 actions apparaissent immédiatement.
4. L'action **"Obtenir la valeur"** retourne un `Double` qui peut être passé à d'autres actions (ex. : enregistrer dans un fichier, envoyer par message…).
