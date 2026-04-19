import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_app/layout/ShopLayout/Cubit/cubit.dart';
import 'package:test_app/layout/ShopLayout/Cubit/states.dart';

class ProudctScreen extends StatelessWidget {
  const ProudctScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ShopCubit, ShopStates>(
      listener: (context, state) {},
      builder: (context, state) {
        var cubit = ShopCubit.get(context);
        if (cubit.productmodel == null || cubit.productmodel!.data == null) {
          return Center(child: CircularProgressIndicator());
        }
        return GridView.builder(
          itemCount: cubit.productmodel!.data!.products.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            // childAspectRatio: 1 / 1.2,
          ),
          itemBuilder: (context, index) {
            var product = cubit.productmodel!.data!.products[index];

            return Card(
              child: Column(
                children: [
                  Container(
                    height: 120,
                    width: double.infinity,

                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadiusGeometry.vertical(
                        top: Radius.circular(11.0),
                      ),
                    ),
                    child: Image.network(
                      product.thumbnail,

                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return Center(
                          child: CircularProgressIndicator(
                            value: loadingProgress.expectedTotalBytes != null
                                ? loadingProgress.cumulativeBytesLoaded /
                                      loadingProgress.expectedTotalBytes!
                                : null,
                          ),
                        );
                      },
                      errorBuilder: (context, error, stackTrace) => Center(
                        child: Icon(
                          Icons.image_not_supported,
                          size: 50,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          product.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text(
                          '\$${product.price}',
                          style: TextStyle(
                            color: Colors.green,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
