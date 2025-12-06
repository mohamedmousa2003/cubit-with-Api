part of 'products_cubit.dart';

@immutable
sealed class ProductsState {}

final class ProductsInitial extends ProductsState {}

//? ProductsLoading → قبل الاتصال بالـ API
final class ProductsLoading extends ProductsState {}

 //! ProductsLoaded → عند نجاح جلب البيانات
final class ProductsLoaded extends ProductsState {
  final GetProducts products;
  ProductsLoaded(this.products);

}

//? ProductsError → عند حدوث مشكلة
final class ProductsError extends ProductsState {
  final String message;
  ProductsError(this.message);
}
