# Architecture Clean Architecture - BeenChat

Ce projet utilise une architecture propre (Clean Architecture) pour maintenir une séparation claire des responsabilités et faciliter la maintenance du code.

## Structure des dossiers

```
lib/
├── core/                    # Couche centrale partagée
│   ├── constants/          # Constantes de l'application
│   ├── errors/             # Gestion des erreurs
│   ├── network/            # Configuration réseau
│   └── utils/              # Utilitaires
├── data/                   # Couche données
│   ├── datasources/        # Sources de données (API, base locale)
│   ├── models/             # Modèles de données
│   └── repositories/       # Implémentation des repositories
├── domain/                 # Couche métier
│   ├── entities/           # Entités métier
│   ├── repositories/       # Interfaces des repositories
│   └── usecases/           # Cas d'usage
├── features/               # Fonctionnalités de l'application
│   └── auth/               # Fonctionnalité d'authentification
│       ├── data/           # Données spécifiques à l'auth
│       ├── domain/         # Logique métier de l'auth
│       └── presentation/   # Interface utilisateur de l'auth
├── presentation/           # Couche présentation
│   ├── pages/              # Pages de l'application
│   ├── widgets/            # Widgets réutilisables
│   ├── providers/          # Gestionnaires d'état
│   └── blocs/              # Blocs (si utilisé)
└── shared/                 # Éléments partagés
    ├── models/             # Modèles partagés
    ├── widgets/            # Widgets partagés
    └── services/           # Services partagés
```

## Principes de l'architecture

### 1. Séparation des couches
- **Domain** : Contient la logique métier pure, indépendante de toute technologie
- **Data** : Gère l'accès aux données (API, base de données locale)
- **Presentation** : Interface utilisateur et gestion d'état

### 2. Dépendances
- Les dépendances vont toujours de l'extérieur vers l'intérieur
- La couche Domain ne dépend d'aucune autre couche
- La couche Data dépend de Domain
- La couche Presentation dépend de Domain

### 3. Inversion de dépendance
- Les interfaces sont définies dans Domain
- Les implémentations sont dans Data
- Cela permet de changer facilement les sources de données

## Flux de données

1. **Presentation** → **UseCase** → **Repository** → **DataSource**
2. **DataSource** → **Repository** → **UseCase** → **Presentation**

## Bonnes pratiques

### Naming Conventions
- Les entités : `User`, `Message`
- Les modèles : `UserModel`, `MessageModel`
- Les repositories : `UserRepository`, `AuthRepository`
- Les use cases : `LoginUseCase`, `GetUserUseCase`
- Les pages : `HomePage`, `LoginPage`

### Gestion des erreurs
- Utilisation de la classe `Result<T>` pour encapsuler les succès/échecs
- Types d'erreurs spécifiques : `ServerFailure`, `NetworkFailure`, etc.

### Injection de dépendances
- Utilisation de `get_it` pour l'injection de dépendances
- Configuration centralisée des services

## Exemple d'utilisation

```dart
// Dans un UseCase
class LoginUseCase {
  final AuthRepository repository;
  
  LoginUseCase(this.repository);
  
  Future<Result<User>> call(String email, String password) async {
    // Validation et logique métier
    return await repository.login(email, password);
  }
}

// Dans un Widget
class LoginPage extends StatelessWidget {
  final LoginUseCase loginUseCase;
  
  LoginPage(this.loginUseCase);
  
  Future<void> _handleLogin() async {
    final result = await loginUseCase(email, password);
    
    if (result.isSuccess) {
      // Navigation vers la page d'accueil
    } else {
      // Affichage de l'erreur
    }
  }
}
```

## Avantages de cette architecture

1. **Testabilité** : Chaque couche peut être testée indépendamment
2. **Maintenabilité** : Code organisé et facile à comprendre
3. **Évolutivité** : Facile d'ajouter de nouvelles fonctionnalités
4. **Indépendance** : Peut changer de framework UI ou de source de données
5. **Réutilisabilité** : Les use cases peuvent être réutilisés dans différents contextes 