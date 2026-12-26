
import 'package:flutter/material.dart';

import '../models/categories.dart';
import '../models/meal_details.dart';
import '../services/api_service.dart';
import '../widgets/category_card.dart';
import 'meal_details.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ApiService _api = ApiService();

  List<Categories> _categories = [];
  String _query = '';

  bool _loading = true;
  bool _loadingRandomMeal = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadCategories();
  }

  Future<void> _loadCategories() async {
    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      final categories = await _api.fetchCategories();

      if (!mounted) return;

      setState(() {
        _categories = categories;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _error = e.toString();
        _loading = false;
      });
    }
  }

  List<Categories> get _filtered {
    if (_query.isEmpty) {
      return _categories;
    }

    return _categories.where((category) {
      return category.category
          .toLowerCase()
          .contains(_query.toLowerCase());
    }).toList();
  }

  Future<void> _openRandomMeal() async {
    if (_loadingRandomMeal) return;

    setState(() {
      _loadingRandomMeal = true;
    });

    try {
      final MealDetails meal = await _api.fetchRandomMeal();

      if (!mounted) return;

      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => MealDetailsPage(
            mealId: meal.id,
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Не може да се вчита случаен рецепт.'),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _loadingRandomMeal = false;
        });
      }
    }
  }

  Widget _buildBody() {
    if (_loading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (_error != null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Не можам да ги вчитам категориите.'),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: _loadCategories,
              child: const Text('Обиди се повторно'),
            ),
          ],
        ),
      );
    }

    final categories = _filtered;

    if (categories.isEmpty) {
      return const Center(
        child: Text('Нема пронајдени категории.'),
      );
    }

    return ListView.builder(
      itemCount: categories.length,
      itemBuilder: (context, index) {
        return CategoryCard(
          category: categories[index],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Рецепти'),
        backgroundColor:
            Theme.of(context).colorScheme.inversePrimary,
        actions: [
                  IconButton(
          icon: _loadingRandomMeal
              ? const SizedBox(
                  width: 26,
                  height: 26,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.5,
                  ),
                )
              : const Icon(
                  Icons.casino,
                  size: 32,
                  color: Colors.deepOrange,
                ),
          tooltip: 'Случаен рецепт',
          onPressed: _loadingRandomMeal ? null : _openRandomMeal,
        ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Пребарај категорија...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                setState(() {
                  _query = value;
                });
              },
            ),
          ),
          Expanded(
            child: _buildBody(),
          ),
        ],
      ),
    );
  }
}
