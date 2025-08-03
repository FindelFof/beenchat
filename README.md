# BeenChat

Une application de chat moderne construite avec Flutter et une architecture propre (Clean Architecture).

## 🚀 Fonctionnalités

- **Interface utilisateur épurée** : Design minimaliste et moderne
- **Authentification** : Connexion et inscription avec email/mot de passe
- **Connexion Google** : Authentification via Google (à implémenter)
- **Architecture propre** : Séparation claire des responsabilités
- **Gestion d'état** : Utilisation de Provider pour la gestion d'état
- **Validation des formulaires** : Validation côté client robuste

## 📱 Écrans implémentés

1. **Page de démarrage (Splash)** : Logo BeenChat avec bouton d'acceptation
2. **Page d'authentification** : Onglets pour connexion et inscription
3. **Formulaire de connexion** : Email, mot de passe avec validation
4. **Formulaire d'inscription** : Email, mot de passe, confirmation avec validation

## 🏗️ Architecture

Le projet suit les principes de Clean Architecture avec une séparation claire des couches :

```
lib/
├── core/                    # Couche centrale partagée
│   ├── constants/          # Constantes de l'application
│   ├── errors/             # Gestion des erreurs
│   ├── network/            # Configuration réseau
│   └── utils/              # Utilitaires
├── data/                   # Couche données
│   ├── datasources/        # Sources de données
│   ├── models/             # Modèles de données
│   └── repositories/       # Implémentation des repositories
├── domain/                 # Couche métier
│   ├── entities/           # Entités métier
│   ├── repositories/       # Interfaces des repositories
│   └── usecases/           # Cas d'usage
├── features/               # Fonctionnalités
│   └── auth/               # Authentification
├── presentation/           # Couche présentation
│   ├── pages/              # Pages de l'application
│   └── widgets/            # Widgets réutilisables
└── shared/                 # Éléments partagés
    └── widgets/            # Widgets partagés
```

## 🛠️ Technologies utilisées

- **Flutter** : Framework de développement mobile
- **Dart** : Langage de programmation
- **Provider** : Gestion d'état
- **HTTP** : Client HTTP pour les API
- **Shared Preferences** : Stockage local
- **Get It** : Injection de dépendances

## 📦 Installation et Configuration

### Prérequis

Avant de commencer, assurez-vous d'avoir installé :

- **Flutter SDK** (version 3.8.1 ou supérieure)
  ```bash
  # Vérifier la version de Flutter
  flutter --version
  ```
- **Dart SDK** (inclus avec Flutter)
- **IDE** : Android Studio, VS Code ou IntelliJ IDEA
- **Git** pour cloner le projet

### Installation

1. **Cloner le projet**
   ```bash
   git clone <repository-url>
   cd beenchat
   ```

2. **Vérifier que vous êtes dans le bon répertoire**
   ```bash
   # Vous devriez voir le fichier pubspec.yaml
   ls pubspec.yaml
   ```

3. **Installer les dépendances**
   ```bash
   flutter pub get
   ```

4. **Vérifier la configuration Flutter**
   ```bash
   flutter doctor
   ```

## 🚀 Lancement de l'application

### Option 1 : iOS Simulator (macOS)

1. **Ouvrir le simulateur iOS**
   ```bash
   open -a Simulator
   ```

2. **Vérifier les appareils disponibles**
   ```bash
   flutter devices
   ```

3. **Lancer l'application**
   ```bash
   # Si vous avez un iPhone simulé
   flutter run -d ios
   
   # Ou avec l'ID spécifique de l'appareil
   flutter run -d [DEVICE_ID]
   ```

### Option 2 : Android Emulator

1. **Ouvrir Android Studio**
2. **Créer un émulateur Android** (AVD Manager)
3. **Lancer l'émulateur**
4. **Lancer l'application**
   ```bash
   flutter run -d android
   ```

### Option 3 : Appareil physique

1. **Connecter votre appareil** via USB
2. **Activer le mode développeur** sur l'appareil
3. **Lancer l'application**
   ```bash
   flutter run
   ```

### Option 4 : Web (pour le développement)

```bash
flutter run -d chrome
```

## 🔧 Configuration avancée

### Variables d'environnement
Créez un fichier `.env` à la racine du projet :
```env
API_BASE_URL=https://api.beenchat.com
```

### Dépendances iOS (macOS uniquement)
Si vous développez pour iOS, assurez-vous d'avoir :
- **Xcode** installé
- **CocoaPods** installé
  ```bash
  # Installer CocoaPods si nécessaire
  sudo gem install cocoapods
  
  # Ou via Homebrew
  brew install cocoapods
  ```

### Dépendances Android
Si vous développez pour Android, assurez-vous d'avoir :
- **Android Studio** installé
- **Android SDK** configuré
- **Émulateur Android** créé

## 🐛 Résolution des problèmes

### Erreur "No pubspec.yaml file found"
```bash
# Assurez-vous d'être dans le bon répertoire
pwd
ls pubspec.yaml

# Si le fichier n'existe pas, vous n'êtes pas dans le bon répertoire
cd beenchat  # Naviguez vers le dossier du projet
```

### Erreur CocoaPods (iOS)
```bash
cd ios
pod install
cd ..
```

### Erreur de dépendances
```bash
flutter clean
flutter pub get
```

### Vérifier la configuration
```bash
flutter doctor -v
```

## 🧪 Tests

```bash
# Lancer les tests unitaires
flutter test

# Lancer les tests d'intégration
flutter test integration_test/

# Analyser le code
flutter analyze
```

## 📋 Fonctionnalités à implémenter

- [ ] Connexion Google OAuth
- [ ] Gestion des sessions utilisateur
- [ ] Page d'accueil après connexion
- [ ] Liste des conversations
- [ ] Chat en temps réel
- [ ] Notifications push
- [ ] Gestion du profil utilisateur
- [ ] Recherche de contacts
- [ ] Envoi de fichiers et images

## 📱 Captures d'écran

L'application comprend les écrans suivants :
- Page de démarrage avec logo BeenChat
- Page d'authentification avec onglets
- Formulaire de connexion
- Formulaire d'inscription

## 🤝 Contribution

1. Fork le projet
2. Créer une branche pour votre fonctionnalité (`git checkout -b feature/AmazingFeature`)
3. Commit vos changements (`git commit -m 'Add some AmazingFeature'`)
4. Push vers la branche (`git push origin feature/AmazingFeature`)
5. Ouvrir une Pull Request

## 📄 Licence

Ce projet est sous licence MIT. Voir le fichier `LICENSE` pour plus de détails.

## 📞 Support

Pour toute question ou problème, veuillez ouvrir une issue sur GitHub.

---

Développé avec ❤️ en utilisant Flutter et Clean Architecture.
