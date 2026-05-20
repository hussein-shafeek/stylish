import 'dart:developer' as developer;
import 'package:flutter_bloc/flutter_bloc.dart';

class AppBlocObserver extends BlocObserver {
  @override
  void onCreate(BlocBase bloc) {
    super.onCreate(bloc);
    developer.log(
      '🟢 Created: [${bloc.runtimeType}]',
      name: 'BLOC_CREATE',
    );
  }

  @override
  void onEvent(Bloc bloc, Object? event) {
    super.onEvent(bloc, event);
    developer.log(
      '📥 Event in [${bloc.runtimeType}]: $event',
      name: 'BLOC_EVENT',
    );
  }

  @override
  void onChange(BlocBase bloc, Change change) {
    super.onChange(bloc, change);
    developer.log(
      '🔄 Change in [${bloc.runtimeType}]:\n  Current: ${change.currentState}\n  Next:    ${change.nextState}',
      name: 'BLOC_CHANGE',
    );
  }

  @override
  void onTransition(Bloc bloc, Transition transition) {
    super.onTransition(bloc, transition);
    developer.log(
      '🔀 Transition in [${bloc.runtimeType}]:\n  Event:   ${transition.event}\n  Current: ${transition.currentState}\n  Next:    ${transition.nextState}',
      name: 'BLOC_TRANSITION',
    );
  }

  @override
  void onError(BlocBase bloc, Object error, StackTrace stackTrace) {
    developer.log(
      '🔴 Error in [${bloc.runtimeType}]: $error\n$stackTrace',
      name: 'BLOC_ERROR',
      error: error,
      stackTrace: stackTrace,
    );
    super.onError(bloc, error, stackTrace);
  }

  @override
  void onClose(BlocBase bloc) {
    developer.log(
      '❌ Closed: [${bloc.runtimeType}]',
      name: 'BLOC_CLOSE',
    );
    super.onClose(bloc);
  }
}
