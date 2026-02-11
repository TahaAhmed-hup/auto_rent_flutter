import 'package:auto_rent/domain/usescases/get_cars.dart';
import 'package:auto_rent/presentation/bloc/car_cubit.dart';
import 'package:auto_rent/presentation/bloc/car_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CarBloc extends Bloc<CarCubit, CarState> {
  final GetCars getCars;
  CarBloc({required this.getCars}) : super(CarsLoading()) {
    on<LoadCars>((event, emit) async{
      emit(CarsLoading());
      try{
        final cars = await getCars.call();
        emit(CarsLoaded(cars));
      } catch(e){
        emit(CarError(e.toString()));
      }
    });
  }
}