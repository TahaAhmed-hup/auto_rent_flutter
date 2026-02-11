

import 'package:auto_rent/data/datasources/firebase_car_data_source.dart';
import 'package:auto_rent/domain/repositories/car_repository.dart';
import 'package:auto_rent/domain/usescases/get_cars.dart';
import 'package:auto_rent/presentation/bloc/car_bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get_it/get_it.dart';

import 'data/repositories/car_repository_impl.dart';

GetIt getIt = GetIt.instance;

void initInjection() {

  try {
    getIt.registerLazySingleton<FirebaseFirestore>(() => FirebaseFirestore.instance);
    getIt.registerLazySingleton<FirebaseCarDataSource>(() => FirebaseCarDataSource(firestore: getIt<FirebaseFirestore>()));
    getIt.registerLazySingleton<CarRepository>(() => CarRepositoryImpl(getIt<FirebaseCarDataSource>()));
    getIt.registerLazySingleton<GetCars>(() => GetCars(getIt<CarRepository>()));
    getIt.registerFactory(() => CarBloc(getCars: getIt<GetCars>()));


  } catch (e) {
   throw e;
  }
  // Register your dependencies here
  // For example:
  // getit.registerSingleton<CarRepository>(CarRepositoryImpl());
  // getit.registerFactory<GetCars>(() => GetCars(getit<CarRepository>()));
}

