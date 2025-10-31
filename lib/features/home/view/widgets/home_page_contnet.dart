import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hotely/core/widgets/error_widget.dart';
import 'package:hotely/core/widgets/loading_widget.dart';
import 'package:hotely/features/home/view/widgets/hotel_card.dart';
import 'package:hotely/features/home/view_model/home_cubit.dart';
import 'package:hotely/features/home/models/auto_complete_models.dart';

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
                  onChanged: (v) => context.read<HomeCubit>().onSearchTextChanged(v),
                  onSubmitted: (v) => context.read<HomeCubit>().searchHotels(v),
                ),
              ),
              const SizedBox(width: 8),
              IconButton(
                tooltip: 'Filters',
                onPressed: () => _openFilters(context),
                icon: const Icon(Icons.tune),
              ),
              FilledButton(
                onPressed: () => context.read<HomeCubit>().searchHotels(_controller.text),
                child: const Text('Search'),
              )
            ],
          ),
        ),
        BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            if (state is HomeLoaded && state.suggestions.isNotEmpty) {
              final isLoadingAutoComplete = state.isLoadingAutoComplete ?? false;
              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                constraints: const BoxConstraints(maxHeight: 240),
                decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 6, offset: const Offset(0, 2)),
                  ],
                ),
                child: isLoadingAutoComplete
                    ? const LoadingWidget()
                    : ListView.builder(
                        shrinkWrap: true,
                        itemCount: state.suggestions.length,
                        itemBuilder: (context, index) {
                          final AutoCompleteItem item = state.suggestions[index];
                          return ListTile(
                            title: Text(item.valueToDisplay),
                            subtitle: Text(item.searchType),
                            onTap: () => context.read<HomeCubit>().selectSuggestion(item),
                          );
                        },
                      ),
              );
            }
            return const SizedBox.shrink();
          },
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
                                  onPressed: state.hasMore && !state.isLoadingMore
                                      ? () => context.read<HomeCubit>().loadMore()
                                      : null,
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

void _openFilters(BuildContext context) {
  showModalBottomSheet(
    context: context,
    showDragHandle: true,
    builder: (ctx) {
      return BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          final loaded = state is HomeLoaded ? state : null;
          final selected = loaded?.autoCompleteTypes ?? {"byCity", "byState", "byCountry"};
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CheckboxListTile(
                  value: selected.contains('byCity'),
                  onChanged: (v) => context.read<HomeCubit>().setAutoCompleteTypes(type: 'byCity', enabled: v ?? false),
                  title: const Text('Cities'),
                ),
                CheckboxListTile(
                  value: selected.contains('byState'),
                  onChanged: (v) =>
                      context.read<HomeCubit>().setAutoCompleteTypes(type: 'byState', enabled: v ?? false),
                  title: const Text('States'),
                ),
                CheckboxListTile(
                  value: selected.contains('byCountry'),
                  onChanged: (v) =>
                      context.read<HomeCubit>().setAutoCompleteTypes(type: 'byCountry', enabled: v ?? false),
                  title: const Text('Countries'),
                ),
                const SizedBox(height: 8),
              ],
            ),
          );
        },
      );
    },
  );
}
