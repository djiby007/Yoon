import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:flutter_client_mobile/src/core/local/local_storage.dart';
import 'package:flutter_client_mobile/src/core/netwok/network_info.dart';
import 'package:flutter_client_mobile/src/data/datasources/auth_datasource.dart';
import 'package:flutter_client_mobile/src/data/datasources/customer_datasource.dart';
import 'package:flutter_client_mobile/src/data/datasources/firebase_datasource.dart';
import 'package:flutter_client_mobile/src/data/datasources/maps_datasource.dart';
import 'package:flutter_client_mobile/src/data/datasources/ride_datasource.dart';
import 'package:flutter_client_mobile/src/data/repositories/auth_repository_impl.dart';
import 'package:flutter_client_mobile/src/data/repositories/maps_repository_impl.dart';
import 'package:flutter_client_mobile/src/data/repositories/custom_repository_impl.dart';
import 'package:flutter_client_mobile/src/domaine/repositories/auth_repository.dart';
import 'package:flutter_client_mobile/src/domaine/repositories/customer_repository.dart';
import 'package:flutter_client_mobile/src/domaine/repositories/maps_repository.dart';
import 'package:flutter_client_mobile/src/domaine/usecases/customer/add_favorite_places_usecase.dart';
import 'package:flutter_client_mobile/src/domaine/usecases/customer/get_driver_ride_usecase.dart';
import 'package:flutter_client_mobile/src/domaine/usecases/customer/get_favorite_places_usecase.dart';
import 'package:flutter_client_mobile/src/domaine/usecases/customer/get_rewards_usecase.dart';
import 'package:flutter_client_mobile/src/domaine/usecases/maps/get_current_location_usecase.dart';
import 'package:flutter_client_mobile/src/domaine/usecases/maps/get_direction_usecase.dart';
import 'package:flutter_client_mobile/src/domaine/usecases/maps/get_my_location_stream_usecase.dart';
import 'package:flutter_client_mobile/src/domaine/usecases/maps/get_place_details_usecase.dart';
import 'package:flutter_client_mobile/src/domaine/usecases/maps/get_suggestions_usecase.dart';
import 'package:flutter_client_mobile/src/domaine/usecases/auth/otp_validation_usecase%20.dart';
import 'package:flutter_client_mobile/src/domaine/usecases/auth/retreive_user_connected_useCase.dart';
import 'package:flutter_client_mobile/src/domaine/usecases/ride/add_trip_request_usecase.dart';
import 'package:flutter_client_mobile/src/domaine/usecases/ride/cancel_trip_usecase.dart';
import 'package:flutter_client_mobile/src/domaine/usecases/ride/get_ride_history_usecase%20copy.dart';
import 'package:flutter_client_mobile/src/domaine/usecases/ride/get_ride_history_usecase.dart';
import 'package:flutter_client_mobile/src/domaine/usecases/auth/signin_usecase.dart';
import 'package:flutter_client_mobile/src/domaine/usecases/auth/user_update_usecase.dart';
import 'package:flutter_client_mobile/src/domaine/usecases/ride/get_ride_price_usecase.dart';
import 'package:flutter_client_mobile/src/domaine/usecases/ride/rate_trip_usecase.dart';
import 'package:flutter_client_mobile/src/presentation/blocs/authenticate_bloc/authenticate_bloc.dart';
import 'package:flutter_client_mobile/src/presentation/blocs/ride_bloc/ride_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get_it/get_it.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:shared_preferences/shared_preferences.dart';

final sl = GetIt.instance;
Future<void> init() async {
//! External
  final sharedPreferences = await SharedPreferences.getInstance();

  sl.registerLazySingleton(() => sharedPreferences);
  sl.registerLazySingleton(() => DeviceInfoPlugin());
  sl.registerLazySingleton<Dio>(() {
    var dio = Dio(BaseOptions(baseUrl: dotenv.get('APIURL')));
    (dio.httpClientAdapter as IOHttpClientAdapter).createHttpClient = () {
      HttpClient client = HttpClient();
      client.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      return client;
    };
    return dio;
  });
  sl.registerLazySingleton(() => Dio(), instanceName: 'Empty_DIO');
  sl.registerLazySingleton(() => FlutterLocalNotificationsPlugin());
  sl.registerLazySingleton(() => Connectivity());
  sl.registerLazySingleton(() => InternetConnectionChecker.createInstance(
        //checkTimeout: const Duration(seconds: 1), // Custom check timeout
        checkInterval: const Duration(seconds: 1), // Custom check interval,
        addresses: [
          AddressCheckOptions(
            address: InternetAddress('8.8.4.4'),
          ),
          AddressCheckOptions(
            address: InternetAddress('2001:4860:4860::8888',
                type: InternetAddressType.IPv6),
          ),
          /* AddressCheckOption(
                address: InternetAddress('2001:4860:4860::8888', // Google
                    type: InternetAddressType.IPv6)), */
        ],
        /*  customCheckOptions: [
            // Custom addresses
            AddressCheckOption(
              uri: Uri(host: '8.8.4.4'),
              /* address: InternetAddress('8.8.4.4', // Google
                    type: InternetAddressType.IPv4) */
            ),
          ] */
      ));

  //! Core
  sl.registerLazySingleton(() => NetworkInfo(sl(), sl()));
  /* sl.registerLazySingleton<PersonnalHttpClient<Dio>>(
      () => DioPersonnalHttpClientImpl(sl())); */
  /* sl.registerLazySingleton<PersonnalHttpClient<FirebaseFirestore>>(
      () => FireStore());
  sl.registerLazySingleton<PersonnalHttpClient<FirebaseStorage>>(
      () => FireStorage());
   */
  final _firestore = FirebaseFirestore.instance;
  sl.registerLazySingleton<LocalStorage>(() => LocalStorage(sl()));
  sl.registerLazySingleton<FirebaseFirestore>(() => _firestore);

  //! DataSource
  //* user
  sl.registerLazySingleton<AuthDatasource>(() => AuthDatasource(sl()));
  sl.registerLazySingleton<MapsDatasource>(
      () => MapsDatasource(sl(instanceName: 'Empty_DIO')));
  //* Ride
  sl.registerLazySingleton<RideDatasource>(() => RideDatasource(sl()));
  //* customer
  sl.registerLazySingleton<CustomerDatasource>(() => CustomerDatasource(sl()));
  sl.registerLazySingleton<FirebaseDatasource>(() => FirebaseDatasource(sl()));
  //* Chat
  /* sl.registerLazySingleton<ChatDataSource>(() =>
      ChatDataSourceImpl(fireStore: sl(), fireStorage: sl(), httpClient: sl()));
 */
  //* Notification
  /* sl.registerLazySingleton<NotificationDataSource>(() =>
      NotificationDataSourceImpl(
          fireStore: sl(), fireStorage: sl(), httpClient: sl())); */

  //* Paiement
  //! Repository
  //* user
  sl.registerLazySingleton<AuthRepository>(
      () => AuthRepositoryImpl(localStorage: sl(), authDatasource: sl()));
  //* maps
  sl.registerLazySingleton<MapsRepository>(() => MapsRepositoryImpl(sl()));
  //* Ride
  sl.registerLazySingleton<CustomerRepository>(() => CustomerRepositoryImpl(
      localStorage: sl(),
      rideDatasource: sl(),
      customerDatasource: sl(),
      firebaseDatasource: sl()));

  //! UseCase
  //* user
  sl.registerLazySingleton(() => RetreiveUserConnectedUseCase(sl()));
  sl.registerLazySingleton(() => SigninUsecase(sl()));
  sl.registerLazySingleton(() => OtpvalidationUsecase(sl()));
  sl.registerLazySingleton(() => UserUpdateUsecase(sl()));

  //* Maps
  sl.registerLazySingleton(() => GetCurrentLocationUsecase());
  sl.registerLazySingleton(() => GetMyLocationStreamUsecase());
  sl.registerLazySingleton(() => GetSuggestionsUsecase(sl()));
  sl.registerLazySingleton(() => GetPlaceDetailsUsecase(sl()));
  sl.registerLazySingleton(() => GetDirectionUsecase(sl()));

  //* Ride
  sl.registerLazySingleton(() => GetRidePriceUsecase(sl()));
  sl.registerLazySingleton(() => GetRideOptionsUsecase(sl()));
  sl.registerLazySingleton(() => GetRideHistoryUsecase(sl()));
  sl.registerLazySingleton(() => AddTripRequestUsecase(sl()));
  sl.registerLazySingleton(() => RateTripUsecase(sl()));
  sl.registerLazySingleton(() => CancelTripUsecase(sl()));
  //* Customer
  sl.registerLazySingleton(() => AddFavoritePlacesUsecase(sl()));
  sl.registerLazySingleton(() => GetFavoritePlacesUsecase(sl()));
  sl.registerLazySingleton(() => GetRewardsUsecase(sl()));
  sl.registerLazySingleton(() => GetDriverRideUsecase(sl()));

  //! Bloc
  sl.registerFactory(() => AuthenticateBloc(
      retreiveUserConnectedUseCase: sl(), userUpdateUsecase: sl()));
  sl.registerFactory(() => RideBloc(
      getCurrentLocationUsecase: sl(),
      getPlaceDetailsUsecase: sl(),
      getDirectionUsecase: sl(),
      addTripRequestUsecase: sl()));
}
