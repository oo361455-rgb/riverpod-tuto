// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_detail_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ProductDetailViewModel)
final productDetailViewModelProvider = ProductDetailViewModelFamily._();

final class ProductDetailViewModelProvider
    extends $AsyncNotifierProvider<ProductDetailViewModel, ProductElement> {
  ProductDetailViewModelProvider._({
    required ProductDetailViewModelFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'productDetailViewModelProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$productDetailViewModelHash();

  @override
  String toString() {
    return r'productDetailViewModelProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  ProductDetailViewModel create() => ProductDetailViewModel();

  @override
  bool operator ==(Object other) {
    return other is ProductDetailViewModelProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$productDetailViewModelHash() =>
    r'71799fb1a0f3d035b3f762fd73df23170f7ca466';

final class ProductDetailViewModelFamily extends $Family
    with
        $ClassFamilyOverride<
          ProductDetailViewModel,
          AsyncValue<ProductElement>,
          ProductElement,
          FutureOr<ProductElement>,
          int
        > {
  ProductDetailViewModelFamily._()
    : super(
        retry: null,
        name: r'productDetailViewModelProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ProductDetailViewModelProvider call(int id) =>
      ProductDetailViewModelProvider._(argument: id, from: this);

  @override
  String toString() => r'productDetailViewModelProvider';
}

abstract class _$ProductDetailViewModel extends $AsyncNotifier<ProductElement> {
  late final _$args = ref.$arg as int;
  int get id => _$args;

  FutureOr<ProductElement> build(int id);
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<ProductElement>, ProductElement>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<ProductElement>, ProductElement>,
              AsyncValue<ProductElement>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, () => build(_$args));
  }
}
