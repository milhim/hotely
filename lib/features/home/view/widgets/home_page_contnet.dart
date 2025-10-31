import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hotely/core/widgets/error_widget.dart';
import 'package:hotely/core/widgets/loading_widget.dart';
import 'package:hotely/features/home/view/widgets/hotel_card.dart';
import 'package:hotely/features/home/view_model/home_cubit.dart';

class HomeContent extends StatefulWidget {
  const HomeContent();

  @override
  State<HomeContent> createState() => HomeContentState();
}

class HomeContentState extends State<HomeContent> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    _controller.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent * 0.8) {
      final state = context.read<HomeCubit>().state;
      if (state is HomeLoaded && state.hasMore && !state.isLoadingMore) {
        context.read<HomeCubit>().loadMore();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _controller,
                  decoration: const InputDecoration(
                    hintText: 'Search by hotel, city, state, or country',
                    prefixIcon: Icon(Icons.search),
                  ),
                  textInputAction: TextInputAction.search,
                  onSubmitted: (v) => context.read<HomeCubit>().searchHotels(v),
                ),
              ),
              const SizedBox(width: 8),
              FilledButton(
                onPressed: () => context.read<HomeCubit>().searchHotels(_controller.text),
                child: const Text('Search'),
              )
            ],
          ),
        ),
        Expanded(
          child: BlocBuilder<HomeCubit, HomeState>(
            builder: (context, state) {
              if (state is HomeLoading) {
                return const LoadingWidget();
              }
              if (state is HomeError) {
                return AppErrorWidget(
                  message: state.message,
                  title: "Error!",
                  onRetry: () {
                    BlocProvider.of<HomeCubit>(context).searchHotels("");
                  },
                );
              }
              if (state is HomeLoaded) {
                if (state.hotels.isEmpty) {
                  return const Center(child: Text('No hotels found'));
                }
                return ListView.builder(
                  controller: _scrollController,
                  itemCount: state.hotels.length + (state.hasMore ? 1 : 0),
                  itemBuilder: (context, index) {
                    if (index >= state.hotels.length) {
                      return Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Center(
                          child: state.isLoadingMore
                              ? const CircularProgressIndicator()
                              : ElevatedButton(
                                  onPressed:
                                      state.hasMore && !state.isLoadingMore ? () => context.read<HomeCubit>().loadMore() : null,
                                  child: const Text('Load More'),
                                ),
                        ),
                      );
                    }
                    return HotelCard(hotel: state.hotels[index]);
                  },
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ),
      ],
    );
  }
}
