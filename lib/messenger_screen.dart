import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'build_story_widget.dart'; // عدّل المسار لو في فولدر widgets
import 'build_chat_widget.dart'; // عدّل المسار لو في فولدر widgets
import 'dual_counter_screen.dart'; // عدّل المسار لو في فولدر screens
import 'services/camera_picker_screen.dart';
import 'services/video_picker_screen.dart';

import 'cubit/products_cubit.dart';

class MessengerScreen extends StatelessWidget {
  const MessengerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: BlocConsumer<ProductsCubit, ProductsState>(
          listenWhen: (prev, curr) => curr is ProductsError,
          listener: (context, state) {
            if (state is ProductsError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.message)),
              );
            }
          },
          builder: (context, state) {
            // Loading state
            final isLoading = state is ProductsLoading || state is ProductsInitial;
            if (isLoading) return const Center(child: CircularProgressIndicator());

            // Error state
            if (state is ProductsError) {
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('Error: ${state.message}'),
                    const SizedBox(height: 8),
                    ElevatedButton(
                      onPressed: () => context.read<ProductsCubit>().fetchProducts(),
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              );
            }

            // Success state
            if (state is ProductsSuccess) {
              final products = state.products;
              if (products.isEmpty) return const Center(child: Text('No Data Found'));
              final firstProduct = products.first;

              return Column(
                children: [
                  // Header
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                    child: Row(
                      children: [
                        const Text(
                          'Chats',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(width: 10),
                        CircleAvatar(
                          radius: 20,
                          backgroundImage: NetworkImage(firstProduct.thumbnail),
                        ),
                        const Spacer(),

                        // زر يفتح شاشة العداد
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const DualCounterScreen(),
                              ),
                            );
                          },
                          child: _circleIcon(Icons.calculate),
                        ),
                        const SizedBox(width: 8),

                        // كاميرا
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const CameraPickerScreen(),
                              ),
                            );
                          },
                          child: _circleIcon(Icons.camera_alt),
                        ),
                        const SizedBox(width: 8),

                        // فيديو
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const VideoPickerScreen(),
                              ),
                            );
                          },
                          child: _circleIcon(Icons.videocam),
                        ),
                      ],
                    ),
                  ),

                  // Search bar
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                    child: SizedBox(
                      height: 45,
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: 'Search',
                          prefixIcon: const Icon(Icons.search),
                          filled: true,
                          fillColor: Colors.grey[200],
                          contentPadding: const EdgeInsets.symmetric(vertical: 0),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(25),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    ),
                  ),

                  // Stories horizontal
                  SizedBox(
                    height: 120,
                    child: MasonryGridView.count(
                      scrollDirection: Axis.horizontal,
                      crossAxisCount: 1,
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 12,
                      shrinkWrap: true,
                      physics: const BouncingScrollPhysics(),
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      itemCount: products.length,
                      itemBuilder: (context, index) {
                        final p = products[index];
                        return BuildStoryWidget(
                          name: p.title,
                          imageUrl: p.thumbnail,
                          isOnline: index.isEven,
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 8),

                  // Chats vertical
                  Expanded(
                    child: MasonryGridView.count(
                      crossAxisCount: 1,
                      mainAxisSpacing: 8,
                      shrinkWrap: true,
                      physics: const BouncingScrollPhysics(),
                      padding: const EdgeInsets.only(bottom: 12),
                      itemCount: products.length,
                      itemBuilder: (context, index) {
                        final p = products[index];
                        return BuildChatWidget(
                          name: p.title,
                          message: p.description,
                          imageUrl: p.thumbnail,
                          time: '\$${p.price}',
                          isOnline: index % 3 == 0,
                        );
                      },
                    ),
                  ),
                ],
              );
            }

            return const SizedBox();
          },
        ),
      ),
    );
  }

  static Widget _circleIcon(IconData icon) {
    return CircleAvatar(
      radius: 20,
      backgroundColor: Colors.blue,
      child: Icon(icon, color: Colors.white, size: 20),
    );
  }
}
