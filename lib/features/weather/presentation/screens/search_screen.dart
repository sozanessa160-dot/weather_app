import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:weather_app/features/weather/presentation/cubits/weather_cubit.dart';
import 'package:weather_app/features/weather/presentation/cubits/weather_state.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({Key? key}) : super(key: key);

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _controller = TextEditingController();
  bool _isLoading = false;
  String? _errorKey;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _submit(String value) async {
    if (value.trim().isEmpty) return;
    setState(() {
      _isLoading = true;
      _errorKey = null;
    });
    final cubit = context.read<WeatherCubit>();
    await cubit.getWeather(address: value.trim());
    if (!mounted) return;
    final state = cubit.state;
    setState(() {
      _isLoading = false;
      _errorKey = state.status == WeatherStatus.failure ? state.errorKey : null;
    });
    if (_errorKey == null && mounted) {
      _safePop();
    }
  }

  void _safePop() {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go('/home');
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<WeatherCubit>().state;

    return Scaffold(
      extendBodyBehindAppBar: true,
      body: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF536976), Color(0xFF292E49)],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    IconButton(
                      onPressed: _safePop,
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                    ),
                    Text(
                      'search.title'.tr(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _controller,
                  autofocus: true,
                  textInputAction: TextInputAction.search,
                  onSubmitted: _submit,
                  style: const TextStyle(color: Colors.white, fontSize: 18),
                  decoration: InputDecoration(
                    hintText: 'search.hint'.tr(),
                    hintStyle: const TextStyle(color: Colors.white54),
                    prefixIcon: const Icon(Icons.search, color: Colors.white),
                    suffixIcon: _isLoading
                        ? const Padding(
                            padding: EdgeInsets.all(14),
                            child: SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            ),
                          )
                        : null,
                    filled: true,
                    fillColor: Colors.white.withValues(alpha: 0.12),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(24),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                if (_errorKey != null) ...[
                  const SizedBox(height: 12),
                  Text(
                    _errorKey!.tr(),
                    style: const TextStyle(color: Colors.redAccent),
                  ),
                ],
                const SizedBox(height: 24),
                if (state.favoriteCities.isNotEmpty) ...[
                  Text(
                    'search.favorites'.tr(),
                    style: const TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: state.favoriteCities
                        .map(
                          (city) => ActionChip(
                            avatar: const Icon(Icons.star,
                                color: Colors.amber, size: 18),
                            label: Text(city,
                                style: const TextStyle(color: Colors.white)),
                            backgroundColor:
                                Colors.white.withValues(alpha: 0.10),
                            side: BorderSide(
                              color: Colors.white.withValues(alpha: 0.20),
                            ),
                            onPressed: () => _submit(city),
                          ),
                        )
                        .toList(),
                  ),
                  const SizedBox(height: 24),
                ],
                if (state.recentSearches.isNotEmpty) ...[
                  Text(
                    'search.recent'.tr(),
                    style: const TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: state.recentSearches
                        .map(
                          (city) => ActionChip(
                            avatar: const Icon(Icons.history,
                                color: Colors.white, size: 18),
                            label: Text(city,
                                style: const TextStyle(color: Colors.white)),
                            backgroundColor:
                                Colors.white.withValues(alpha: 0.10),
                            side: BorderSide(
                              color: Colors.white.withValues(alpha: 0.20),
                            ),
                            onPressed: () => _submit(city),
                          ),
                        )
                        .toList(),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
