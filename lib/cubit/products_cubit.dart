// cubit/products_cubit.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/products_model.dart';
import '../services/products_service.dart';

part 'products_state.dart';

class ProductsCubit extends Cubit<ProductsState> {
  final ApiService api;
  ProductsCubit(this.api) : super(const ProductsInitial());

  Future<void> fetchProducts() async {
    try {
      emit(const ProductsLoading());
      final Products res = await api.fetchProducts();
      emit(ProductsSuccess(res.products)); // هنا بنرسل مباشرة List<Product>
    } catch (e) {
      emit(ProductsError(e.toString()));
    }
  }
}
