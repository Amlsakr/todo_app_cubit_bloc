import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';
import 'package:todo_app_cubit/model/product_model.dart';
import 'package:todo_app_cubit/repos/ProductRepo.dart';

part 'product_state.dart';

class ProductCubit extends Cubit<ProductState> {
  ProductCubit() : super(ProductLoading());
  // getProductData();
  //};
  ProductRepo productRepo = ProductRepo();

  Future<void> getProductData() async {
    try {
      final List<ProductModel> products = await productRepo.getData();
      emit(ProductsLoaded(products));
    } catch (e) {
      print("expection ${e.toString()}");
      emit(ProductsError(e.toString()));
    }
  }
}
