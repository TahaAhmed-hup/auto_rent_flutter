import 'package:auto_rent/data/datasources/firebase_car_data_source.dart';
import 'package:auto_rent/data/models/car.dart';
import 'package:auto_rent/domain/repositories/car_repository.dart';

class CarRepositoryImpl implements CarRepository {
  final FirebaseCarDataSource dataSource;


  CarRepositoryImpl( this.dataSource);
  @override
  Future<List<Car>> fetchCars() {
    return dataSource.getCars();
  }
  

}