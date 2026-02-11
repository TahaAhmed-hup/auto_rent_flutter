import 'package:auto_rent/presentation/bloc/car_bloc.dart';
import 'package:auto_rent/presentation/bloc/car_state.dart';
import 'package:auto_rent/presentation/widgets/car_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
  
class CarListScreen extends StatelessWidget {

  CarListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text('Choose Your Car')),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: BlocBuilder<CarBloc, CarState>(
        builder: (context, state){
          if (state is CarsLoading){
            return Center(child: CircularProgressIndicator(),);
          }
          else if(state is CarsLoaded){
            return ListView.builder(
              itemCount: state.cars.length,
              itemBuilder: (context, index){
                return CarCard(car: state.cars[index]);
              }
            );
          }
          else if(state is CarError){
            return Center(child: Text(state.message),);
          }
          return Container();
        }
      ),
      
    );
  }
}
