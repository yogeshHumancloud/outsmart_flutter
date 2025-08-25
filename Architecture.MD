# Flutter Security App - Industry Standard Folder Structure

```
lib/
├── main_common.dart                 # Shared main configuration
├── main_dev.dart                    # Dev environment entry point
├── main_staging.dart                # Staging environment entry point
├── main_prod.dart                   # Production environment entry point
│
├── core/
│   ├── constants/
│   │   ├── app_colors.dart
│   │   ├── app_dimensions.dart
│   │   ├── app_strings.dart
│   │   ├── app_assets.dart
│   │   └── firebase_constants.dart
│   │
│   ├── config/
│   │   ├── app_config.dart         # Environment configuration
│   │   ├── firebase_config.dart
│   │   └── flavor_config.dart
│   │
│   ├── errors/
│   │   ├── exceptions.dart
│   │   ├── failures.dart
│   │   └── error_handler.dart
│   │
│   ├── network/
│   │   ├── network_info.dart
│   │   ├── api_client.dart
│   │   └── interceptors/
│   │       ├── auth_interceptor.dart
│   │       └── logging_interceptor.dart
│   │
│   ├── router/
│   │   ├── app_router.dart         # GoRouter configuration
│   │   ├── app_router.gr.dart      # Generated routes
│   │   └── route_guards.dart
│   │
│   ├── theme/
│   │   ├── app_theme.dart
│   │   ├── text_styles.dart
│   │   └── theme_provider.dart     # Riverpod theme provider
│   │
│   └── utils/
│       ├── validators.dart
│       ├── formatters.dart
│       ├── extensions/
│       │   ├── context_extensions.dart
│       │   ├── datetime_extensions.dart
│       │   └── string_extensions.dart
│       ├── helpers/
│       │   ├── date_helper.dart
│       │   ├── location_helper.dart
│       │   └── permission_helper.dart
│       └── logger.dart
│
├── data/
│   ├── datasources/
│   │   ├── local/
│   │   │   ├── secure_storage.dart
│   │   │   ├── shared_preferences_service.dart
│   │   │   └── database/
│   │   │       ├── app_database.dart
│   │   │       └── dao/
│   │   │           ├── chat_dao.dart
│   │   │           └── user_dao.dart
│   │
│   │   └── remote/
│   │       ├── firebase/
│   │       │   ├── auth_datasource.dart
│   │       │   ├── firestore_datasource.dart
│   │       │   ├── realtime_datasource.dart
│   │       │   └── fcm_datasource.dart
│   │       ├── generated/          # Generated API clients
│   │       │   ├── api/
│   │       │   │   ├── auth_api.dart
│   │       │   │   ├── user_api.dart
│   │       │   │   ├── security_api.dart
│   │       │   │   └── chat_api.dart
│   │       │   ├── models/
│   │       │   │   ├── api_user_model.dart
│   │       │   │   ├── api_security_alert_model.dart
│   │       │   │   └── api_chat_message_model.dart
│   │       │   └── client/
│   │       │       ├── api_client.dart
│   │       │       └── api_interceptors.dart
│   │       └── api/
│   │           ├── api_client_wrapper.dart
│   │           ├── security_api_service.dart
│   │           └── endpoints.dart
│   │
│   ├── models/
│   │   ├── user_model.dart
│   │   ├── user_model.g.dart       # Generated
│   │   ├── chat_message_model.dart
│   │   ├── chat_message_model.g.dart
│   │   ├── location_model.dart
│   │   ├── location_model.g.dart
│   │   ├── security_alert_model.dart
│   │   └── security_alert_model.g.dart
│   │
│   └── repositories/
│       ├── auth_repository_impl.dart
│       ├── chat_repository_impl.dart
│       ├── location_repository_impl.dart
│       └── security_repository_impl.dart
│
├── domain/
│   ├── entities/
│   │   ├── user.dart
│   │   ├── chat_message.dart
│   │   ├── location.dart
│   │   └── security_alert.dart
│   │
│   ├── repositories/
│   │   ├── auth_repository.dart
│   │   ├── chat_repository.dart
│   │   ├── location_repository.dart
│   │   └── security_repository.dart
│   │
│   └── usecases/
│       ├── auth/
│       │   ├── sign_in_usecase.dart
│       │   ├── sign_up_usecase.dart
│       │   ├── sign_out_usecase.dart
│       │   └── verify_otp_usecase.dart
│       ├── chat/
│       │   ├── send_message_usecase.dart
│       │   ├── get_messages_usecase.dart
│       │   └── delete_message_usecase.dart
│       ├── location/
│       │   ├── get_current_location_usecase.dart
│       │   ├── track_location_usecase.dart
│       │   └── share_location_usecase.dart
│       └── security/
│           ├── trigger_panic_usecase.dart
│           ├── send_alert_usecase.dart
│           └── get_nearby_help_usecase.dart
│
├── presentation/
│   ├── providers/
│   │   ├── auth/
│   │   │   ├── auth_state_provider.dart
│   │   │   ├── auth_controller_provider.dart
│   │   │   └── user_provider.dart
│   │   ├── chat/
│   │   │   ├── chat_state_provider.dart
│   │   │   ├── chat_controller_provider.dart
│   │   │   └── messages_provider.dart
│   │   ├── location/
│   │   │   ├── location_state_provider.dart
│   │   │   ├── location_controller_provider.dart
│   │   │   └── location_stream_provider.dart
│   │   └── security/
│   │       ├── security_state_provider.dart
│   │       └── alert_controller_provider.dart
│   │
│   ├── screens/
│   │   ├── splash/
│   │   │   ├── splash_screen.dart
│   │   │   └── widgets/
│   │   │       └── splash_logo.dart
│   │   │
│   │   ├── auth/
│   │   │   ├── login_screen.dart
│   │   │   ├── register_screen.dart
│   │   │   ├── otp_verification_screen.dart
│   │   │   └── widgets/
│   │   │       ├── auth_form.dart
│   │   │       ├── otp_input.dart
│   │   │       └── social_login_buttons.dart
│   │   │
│   │   ├── home/
│   │   │   ├── home_screen.dart
│   │   │   ├── home_controller.dart
│   │   │   └── widgets/
│   │   │       ├── panic_button.dart
│   │   │       ├── quick_actions.dart
│   │   │       └── location_card.dart
│   │   │
│   │   ├── chat/
│   │   │   ├── chat_list_screen.dart
│   │   │   ├── chat_detail_screen.dart
│   │   │   └── widgets/
│   │   │       ├── chat_bubble.dart
│   │   │       ├── chat_input.dart
│   │   │       ├── typing_indicator.dart
│   │   │       └── message_status.dart
│   │   │
│   │   ├── location/
│   │   │   ├── location_tracking_screen.dart
│   │   │   ├── location_sharing_screen.dart
│   │   │   └── widgets/
│   │   │       ├── map_view.dart
│   │   │       ├── location_marker.dart
│   │   │       └── tracking_controls.dart
│   │   │
│   │   ├── security/
│   │   │   ├── emergency_screen.dart
│   │   │   ├── alert_history_screen.dart
│   │   │   └── widgets/
│   │   │       ├── emergency_contacts.dart
│   │   │       ├── alert_card.dart
│   │   │       └── sos_button.dart
│   │   │
│   │   └── settings/
│   │       ├── settings_screen.dart
│   │       ├── profile_screen.dart
│   │       └── widgets/
│   │           ├── settings_tile.dart
│   │           └── profile_header.dart
│   │
│   └── widgets/
│       ├── common/
│       │   ├── app_button.dart
│       │   ├── app_text_field.dart
│       │   ├── loading_indicator.dart
│       │   ├── error_widget.dart
│       │   └── empty_state.dart
│       ├── overlays/
│       │   ├── loading_overlay.dart
│       │   └── toast_overlay.dart
│       └── animations/
│           ├── fade_animation.dart
│           └── slide_animation.dart
│
└── services/
    ├── firebase/
    │   ├── firebase_service.dart
    │   ├── auth_service.dart
    │   ├── firestore_service.dart
    │   ├── realtime_service.dart
    │   └── fcm_service.dart
    ├── location/
    │   ├── location_service.dart
    │   └── geofencing_service.dart
    ├── notification/
    │   ├── local_notification_service.dart
    │   └── push_notification_service.dart
    └── background/
        ├── background_service.dart
        └── background_location_service.dart

test/
├── unit/
│   ├── data/
│   ├── domain/
│   └── presentation/
├── widget/
│   └── screens/
└── integration/
    └── features/

assets/
├── images/
│   ├── logo/
│   ├── icons/
│   └── illustrations/
├── animations/
│   └── lottie/
├── fonts/
└── certificates/     # SSL certificates if needed

android/
├── app/
│   └── src/
│       ├── dev/
│       │   └── google-services.json
│       ├── staging/
│       │   └── google-services.json
│       └── main/
│           └── google-services.json

ios/
├── Runner/
│   ├── GoogleService-Info-dev.plist
│   ├── GoogleService-Info-staging.plist
│   └── GoogleService-Info.plist

.github/
├── workflows/
│   ├── ci.yml
│   ├── cd_dev.yml
│   ├── cd_staging.yml
│   └── cd_production.yml
```

## Key Features of This Structure

### 1. **Clean Architecture Layers**
- **Domain**: Business logic, entities, and use cases (platform-independent)
- **Data**: Implementation of repositories, data sources, and models
- **Presentation**: UI components, screens, and state management

### 2. **Riverpod State Management**
- Organized providers by feature
- Separate state, controller, and data providers
- Stream providers for real-time data

### 3. **Environment Configuration**
- Separate entry points for each flavor
- Environment-specific Firebase configurations
- Centralized app configuration

### 4. **Firebase Integration**
- Dedicated Firebase services layer
- Separate datasources for each Firebase service
- Real-time data handling structure

### 5. **Security & Location Features**
- Dedicated security and location modules
- Background services for continuous tracking
- Geofencing support structure

### 6. **Generated API Integration**
- OpenAPI client generation from Swagger specs
- Separation between generated and custom API code
- Wrapper services for business logic abstraction
- Type-safe API models with JSON serialization

### 7. **Best Practices**
- Feature-first organization within layers
- Separation of concerns
- Reusable widgets and components
- Comprehensive error handling
- Proper routing setup with guards
- Test structure mirroring source code

## Implementation Notes

### 1. **Code Generation**: Use `build_runner` for:
- Freezed models
- JSON serialization
- Riverpod generators
- Auto-route generation
- OpenAPI client generation from Swagger specs

### 2. **API Code Generation Setup**:
```yaml
# In pubspec.yaml
dependencies:
  openapi_generator_annotations: ^4.0.0

dev_dependencies:
  openapi_generator: ^4.0.0
```

Create `openapi-generator-config.yaml`:
```yaml
generators:
  - name: dart-dio
    output-dir: lib/data/datasources/remote/generated
    input-spec: https://your-api.com/swagger.json
    config:
      serialization-library: json_annotation
      wrapper: none
      nullable-fields: true
```

### 3. **Dependencies to Consider**:
```yaml
# Core
flutter_riverpod: ^2.5.0
riverpod_annotation: ^2.3.0
go_router: ^14.0.0

# Firebase
firebase_core: ^3.0.0
firebase_auth: ^5.0.0
cloud_firestore: ^5.0.0
firebase_database: ^11.0.0
firebase_messaging: ^15.0.0

# Location
geolocator: ^13.0.0
google_maps_flutter: ^2.9.0

# Storage
flutter_secure_storage: ^9.2.0
shared_preferences: ^2.3.0

# API Generation & HTTP
dio: ^5.4.0
retrofit: ^4.0.0
openapi_generator_annotations: ^4.0.0

# Code Generation
freezed: ^2.5.0
json_serializable: ^6.8.0
build_runner: ^2.4.0
retrofit_generator: ^8.0.0
openapi_generator: ^4.0.0
```

### 4. **Security Considerations**:
- Store sensitive data in secure storage
- Implement certificate pinning
- Use Firebase Security Rules
- Implement proper authentication flows
- Handle permissions properly

### 5. **Build Commands**:
```bash
# Generate all code
flutter packages pub run build_runner build --delete-conflicting-outputs

# Generate OpenAPI clients
flutter packages pub run openapi_generator generate

# Watch for changes during development
flutter packages pub run build_runner watch
```

### 6. **Generated API Usage Pattern**:
```dart
// In your repository implementation
class AuthRepositoryImpl implements AuthRepository {
  final AuthApi _authApi; // Generated API client
  final ApiClientWrapper _apiWrapper; // Custom wrapper
  
  AuthRepositoryImpl(this._authApi, this._apiWrapper);
  
  @override
  Future<Either<Failure, User>> signIn(String email, String password) async {
    try {
      final response = await _authApi.login(LoginRequest(
        email: email,
        password: password,
      ));
      
      return Right(_apiWrapper.mapToEntity(response.data));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
```

### 7. **Folder Structure Benefits**:
- **Scalability**: Easy to add new features without restructuring
- **Maintainability**: Clear separation makes code easier to maintain
- **Testability**: Structure supports comprehensive testing
- **Team Collaboration**: Clear conventions for team development
- **Code Generation**: Seamless integration of generated code
- **Multi-Environment**: Built-in support for different deployment environments

This structure is scalable, maintainable, and follows Flutter and industry best practices for enterprise-level applications with comprehensive API integration capabilities.
