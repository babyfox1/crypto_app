import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/crypto_bloc.dart';
import '../widgets/crypto_list_item.dart';
import '../widgets/loading_widget.dart';

class CryptoListPage extends StatefulWidget {
  const CryptoListPage({super.key});

  @override
  State<CryptoListPage> createState() => CryptoListPageState();
}

class CryptoListPageState extends State<CryptoListPage> {
  final scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    scrollController.addListener(onScroll);
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  void onScroll() {
    if (scrollController.position.pixels ==
        scrollController.position.maxScrollExtent) {
      context.read<CryptoBloc>().add(LoadMoreCryptoEvent());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: BlocBuilder<CryptoBloc, CryptoState>(
          builder: (context, state) {
            if (state is CryptoLoading) {
              return const Center(child: LoadingWidget());
            } else if (state is CryptoError) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text(
                    'Error: ${state.message}',
                    textAlign: TextAlign.center,
                  ),
                ),
              );
            } else if (state is CryptoLoaded) {
              return ListView.builder(
                controller: scrollController,
                itemCount: state.hasReachedMax
                    ? state.cryptos.length
                    : state.cryptos.length + 1,
                itemBuilder: (context, index) {
                  if (index >= state.cryptos.length) {
                    return const LoadingWidget();
                  }
                  return CryptoListItem(
                    crypto: state.cryptos[index],
                    index: index,
                  );
                },
              );
            } else {
              return const Center(child: Text('Unknown state'));
            }
          },
        ),
      ),
    );
  }
}