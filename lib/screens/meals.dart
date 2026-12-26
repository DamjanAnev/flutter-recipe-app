import 'dart:async';
import 'package:flutter/material.dart';
import '../models/meal_summary.dart';
import '../services/api_service.dart';
import '../widgets/meal_card.dart';

class MealsPage extends StatefulWidget {
  final String category;

  const MealsPage({super.key, required this.category});

  @override
  State<MealsPage> createState() => _MealsPageState();
}

class _MealsPageState extends State<MealsPage> {
  final ApiService _api = ApiService();

  List<MealSummary> _allMeals = [];
  List<MealSummary> _meals = [];
  String _query = '';
  bool _loading = true;
  bool _ready = false;
  String? _error;
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    _loadCategoryMeals();
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  Future<void> _loadCategoryMeals() async {
    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      final result = await _api.fetchMealsByCategory(widget.category);
      if (!mounted) return;
      setState(() {
        _allMeals = result;
        _meals = result;
        _loading = false;
        _ready = true;
      });
    } catch (e) {
      print('ГРЕШКА: $e');
      if (!mounted) return;
      setState(() {
        _error = 'Не можам да ги вчитам јадењата. Провери ја врската.';
        _loading = false;
      });
    }
  }

  Future<void> _search(String query) async {
    if (query.isEmpty) {
      setState(() {
        _meals = _allMeals;
        _loading = false;
        _error = null;
      });
      return;
    }

    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      final result = await _api.searchMealsInCategory(query, widget.category);
      if (!mounted || query != _query) return;
      setState(() {
        _meals = result;
        _loading = false;
      });
    } catch (e) {
      print('ГРЕШКА: $e');
      if (!mounted || query != _query) return;
      setState(() {
        _error = 'Пребарувањето не успеа. Провери ја врската.';
        _loading = false;
      });
    }
  }

  void _retry() {
    if (_ready) {
      _search(_query);
    } else {
      _loadCategoryMeals();
    }
  }

  Widget _buildBody() {
    if (_loading) {
      return Center(child: CircularProgressIndicator());
    }

    if (_error != null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(_error!),
            SizedBox(height: 12),
            ElevatedButton(
              onPressed: _retry,
              child: Text('Обиди се повторно'),
            ),
          ],
        ),
      );
    }

    if (_meals.isEmpty) {
      return Center(child: Text('Нема јадења што одговараат'));
    }

    return GridView.builder(
      padding: EdgeInsets.all(12),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 8,
        crossAxisSpacing: 8,
        childAspectRatio: 0.85,
      ),
      itemCount: _meals.length,
      itemBuilder: (context, index) {
        return MealCard(meal: _meals[index]);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.category),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(12),
            child: TextField(
              enabled: _ready,
              onChanged: (value) {
                _query = value.trim();
                _debounce?.cancel();
                _debounce = Timer(Duration(milliseconds: 500), () {
                  _search(_query);
                });
              },
              decoration: InputDecoration(
                hintText: 'Пребарај јадења во ${widget.category}...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
          Expanded(child: _buildBody()),
        ],
      ),
    );
  }
}