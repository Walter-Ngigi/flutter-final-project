# Business Management App for Small Entrepreneurs in Kenya

## Project Structure
```
lib/
 ├── main.dart
 ├── core/
 │    ├── theme/
 │    │    └── app_theme.dart
 │    ├── utils/
 │    │    ├── date_utils.dart
 │    │    └── currency_utils.dart
 │    └── widgets/
 │         ├── custom_button.dart
 │         ├── custom_text_field.dart
 │         └── loading_widget.dart
 ├── features/
 │    ├── sales/
 │    │    ├── data/
 │    │    │    ├── models/
 │    │    │    │    └── sale_model.dart
 │    │    │    └── repositories/
 │    │    │         └── sales_repository.dart
 │    │    ├── logic/
 │    │    │    └── sales_provider.dart
 │    │    ├── presentation/
 │    │    │    ├── screens/
 │    │    │    │    ├── sales_screen.dart
 │    │    │    │    └── add_sale_screen.dart
 │    │    │    └── widgets/
 │    │    │         └── sale_item_widget.dart
 │    │    └── sales.dart
 │    ├── customers/
 │    │    ├── data/
 │    │    │    ├── models/
 │    │    │    │    └── customer_model.dart
 │    │    │    └── repositories/
 │    │    │         └── customers_repository.dart
 │    │    ├── logic/
 │    │    │    └── customers_provider.dart
 │    │    ├── presentation/
 │    │    │    └── screens/
 │    │    │         └── customers_screen.dart
 │    │    └── customers.dart
 │    └── expenses/
 │         ├── data/
 │         │    ├── models/
 │         │    │    └── expense_model.dart
 │         │    └── repositories/
 │         │         └── expenses_repository.dart
 │         ├── logic/
 │         │    └── expenses_provider.dart
 │         ├── presentation/
 │         │    └── screens/
 │         │         └── expenses_screen.dart
 │         └── expenses.dart
 ├── services/
 │    └── database_service.dart
 └── config/
      └── app_router.dart
```

## Dependencies (pubspec.yaml)
```yaml
name: business_management_app
description: Business management app for small entrepreneurs in Kenya

dependencies:
  flutter:
    sdk: flutter
  flutter_riverpod: ^2.4.9
  sqflite: ^2.3.0
  path: ^1.8.3
  intl: ^0.18.1
  go_router: ^12.1.3

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.0
```

## main.dart
```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'config/app_router.dart';
import 'core/theme/app_theme.dart';
import 'services/database_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize database
  await DatabaseService.instance.database;
  
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);
    
    return MaterialApp.router(
      title: 'Biashara Manager',
      theme: AppTheme.lightTheme,
      routerConfig: router,
      debugShowCheckedModeBanner: false,
    );
  }
}
```

## Core Theme (core/theme/app_theme.dart)
```dart
import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: Colors.green,
        brightness: Brightness.light,
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        elevation: 0,
      ),
      cardTheme: CardTheme(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        ),
      ),
    );
  }
}
```

## Core Utilities (core/utils/date_utils.dart)
```dart
import 'package:intl/intl.dart';

class AppDateUtils {
  static String formatDate(DateTime date) {
    return DateFormat('dd MMM yyyy').format(date);
  }
  
  static String formatDateTime(DateTime date) {
    return DateFormat('dd MMM yyyy HH:mm').format(date);
  }
  
  static String formatTime(DateTime date) {
    return DateFormat('HH:mm').format(date);
  }
  
  static bool isSameDay(DateTime date1, DateTime date2) {
    return date1.year == date2.year &&
           date1.month == date2.month &&
           date1.day == date2.day;
  }
  
  static DateTime startOfDay(DateTime date) {
    return DateTime(date.year, date.month, date.day);
  }
  
  static DateTime endOfDay(DateTime date) {
    return DateTime(date.year, date.month, date.day, 23, 59, 59);
  }
}
```

## Core Utilities (core/utils/currency_utils.dart)
```dart
import 'package:intl/intl.dart';

class CurrencyUtils {
  static final NumberFormat _formatter = NumberFormat.currency(
    locale: 'en_KE',
    symbol: 'KSh ',
    decimalDigits: 0,
  );
  
  static String format(double amount) {
    return _formatter.format(amount);
  }
  
  static String formatWithDecimals(double amount) {
    return NumberFormat.currency(
      locale: 'en_KE',
      symbol: 'KSh ',
      decimalDigits: 2,
    ).format(amount);
  }
}
```

## Custom Widgets (core/widgets/custom_button.dart)
```dart
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final IconData? icon;
  final Color? color;
  final Color? textColor;
  final double? width;

  const CustomButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.icon,
    this.color,
    this.textColor,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: textColor,
        ),
        child: isLoading
            ? const SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (icon != null) ...[
                    Icon(icon),
                    const SizedBox(width: 8),
                  ],
                  Text(text),
                ],
              ),
      ),
    );
  }
}
```

## Custom Text Field (core/widgets/custom_text_field.dart)
```dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CustomTextField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;
  final bool obscureText;
  final IconData? prefixIcon;
  final String? hintText;
  final List<TextInputFormatter>? inputFormatters;
  final int? maxLines;

  const CustomTextField({
    super.key,
    required this.label,
    required this.controller,
    this.keyboardType,
    this.validator,
    this.obscureText = false,
    this.prefixIcon,
    this.hintText,
    this.inputFormatters,
    this.maxLines = 1,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      validator: validator,
      obscureText: obscureText,
      inputFormatters: inputFormatters,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        hintText: hintText,
        prefixIcon: prefixIcon != null ? Icon(prefixIcon) : null,
        border: const OutlineInputBorder(),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Theme.of(context).primaryColor),
        ),
      ),
    );
  }
}
```

## Database Service (services/database_service.dart)
```dart
import 'dart:async';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseService {
  static final DatabaseService _instance = DatabaseService._internal();
  static DatabaseService get instance => _instance;
  DatabaseService._internal();

  Database? _database;

  Future<Database> get database async {
    _database ??= await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'biashara.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: _createTables,
    );
  }

  Future<void> _createTables(Database db, int version) async {
    // Sales table
    await db.execute('''
      CREATE TABLE sales (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        amount REAL NOT NULL,
        type TEXT NOT NULL,
        customer_id INTEGER,
        description TEXT,
        created_at TEXT NOT NULL
      )
    ''');

    // Customers table
    await db.execute('''
      CREATE TABLE customers (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        phone TEXT,
        balance REAL DEFAULT 0,
        created_at TEXT NOT NULL
      )
    ''');

    // Expenses table
    await db.execute('''
      CREATE TABLE expenses (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        amount REAL NOT NULL,
        category TEXT NOT NULL,
        description TEXT,
        created_at TEXT NOT NULL
      )
    ''');

    // Insert sample data
    await _insertSampleData(db);
  }

  Future<void> _insertSampleData(Database db) async {
    // Sample customers
    await db.insert('customers', {
      'name': 'John Mwangi',
      'phone': '+254700123456',
      'balance': 500.0,
      'created_at': DateTime.now().toIso8601String(),
    });

    await db.insert('customers', {
      'name': 'Mary Wanjiku',
      'phone': '+254711234567',
      'balance': 300.0,
      'created_at': DateTime.now().toIso8601String(),
    });

    // Sample sales
    await db.insert('sales', {
      'amount': 150.0,
      'type': 'cash',
      'description': 'Milk (2 litres)',
      'created_at': DateTime.now().subtract(const Duration(days: 1)).toIso8601String(),
    });

    await db.insert('sales', {
      'amount': 200.0,
      'type': 'credit',
      'customer_id': 1,
      'description': 'Bread and Milk',
      'created_at': DateTime.now().subtract(const Duration(hours: 2)).toIso8601String(),
    });

    // Sample expenses
    await db.insert('expenses', {
      'amount': 50.0,
      'category': 'Transport',
      'description': 'Matatu fare to market',
      'created_at': DateTime.now().subtract(const Duration(hours: 3)).toIso8601String(),
    });
  }

  Future<void> close() async {
    final db = await database;
    await db.close();
  }
}
```

## Sales Model (features/sales/data/models/sale_model.dart)
```dart
class SaleModel {
  final int? id;
  final double amount;
  final String type; // 'cash' or 'credit'
  final int? customerId;
  final String? description;
  final DateTime createdAt;

  SaleModel({
    this.id,
    required this.amount,
    required this.type,
    this.customerId,
    this.description,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'amount': amount,
      'type': type,
      'customer_id': customerId,
      'description': description,
      'created_at': createdAt.toIso8601String(),
    };
  }

  factory SaleModel.fromMap(Map<String, dynamic> map) {
    return SaleModel(
      id: map['id']?.toInt(),
      amount: map['amount']?.toDouble() ?? 0.0,
      type: map['type'] ?? 'cash',
      customerId: map['customer_id']?.toInt(),
      description: map['description'],
      createdAt: DateTime.parse(map['created_at']),
    );
  }

  SaleModel copyWith({
    int? id,
    double? amount,
    String? type,
    int? customerId,
    String? description,
    DateTime? createdAt,
  }) {
    return SaleModel(
      id: id ?? this.id,
      amount: amount ?? this.amount,
      type: type ?? this.type,
      customerId: customerId ?? this.customerId,
      description: description ?? this.description,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  bool get isCash => type == 'cash';
  bool get isCredit => type == 'credit';
}
```

## Sales Repository (features/sales/data/repositories/sales_repository.dart)
```dart
import '../models/sale_model.dart';
import '../../../../services/database_service.dart';

class SalesRepository {
  final DatabaseService _db = DatabaseService.instance;

  /// Add a new sale
  Future<int> addSale(SaleModel sale) async {
    final database = await _db.database;
    return await database.insert('sales', sale.toMap());
  }

  /// Get all sales
  Future<List<SaleModel>> getAllSales() async {
    final database = await _db.database;
    final maps = await database.query(
      'sales',
      orderBy: 'created_at DESC',
    );
    
    return maps.map((map) => SaleModel.fromMap(map)).toList();
  }

  /// Get sales by date range
  Future<List<SaleModel>> getSalesByDateRange(DateTime start, DateTime end) async {
    final database = await _db.database;
    final maps = await database.query(
      'sales',
      where: 'created_at >= ? AND created_at <= ?',
      whereArgs: [start.toIso8601String(), end.toIso8601String()],
      orderBy: 'created_at DESC',
    );
    
    return maps.map((map) => SaleModel.fromMap(map)).toList();
  }

  /// Get sales by type
  Future<List<SaleModel>> getSalesByType(String type) async {
    final database = await _db.database;
    final maps = await database.query(
      'sales',
      where: 'type = ?',
      whereArgs: [type],
      orderBy: 'created_at DESC',
    );
    
    return maps.map((map) => SaleModel.fromMap(map)).toList();
  }

  /// Get today's sales
  Future<List<SaleModel>> getTodaysSales() async {
    final today = DateTime.now();
    final startOfDay = DateTime(today.year, today.month, today.day);
    final endOfDay = DateTime(today.year, today.month, today.day, 23, 59, 59);
    
    return await getSalesByDateRange(startOfDay, endOfDay);
  }

  /// Get total sales amount by date range
  Future<double> getTotalSalesAmount(DateTime start, DateTime end) async {
    final sales = await getSalesByDateRange(start, end);
    return sales.fold(0.0, (total, sale) => total + sale.amount);
  }

  /// Update sale
  Future<int> updateSale(SaleModel sale) async {
    final database = await _db.database;
    return await database.update(
      'sales',
      sale.toMap(),
      where: 'id = ?',
      whereArgs: [sale.id],
    );
  }

  /// Delete sale
  Future<int> deleteSale(int id) async {
    final database = await _db.database;
    return await database.delete(
      'sales',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
```

## Sales Provider (features/sales/logic/sales_provider.dart)
```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/models/sale_model.dart';
import '../data/repositories/sales_repository.dart';

// Sales repository provider
final salesRepositoryProvider = Provider<SalesRepository>((ref) {
  return SalesRepository();
});

// Sales state class
class SalesState {
  final List<SaleModel> sales;
  final bool isLoading;
  final String? error;

  SalesState({
    this.sales = const [],
    this.isLoading = false,
    this.error,
  });

  SalesState copyWith({
    List<SaleModel>? sales,
    bool? isLoading,
    String? error,
  }) {
    return SalesState(
      sales: sales ?? this.sales,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

// Sales provider
class SalesNotifier extends StateNotifier<SalesState> {
  final SalesRepository _repository;

  SalesNotifier(this._repository) : super(SalesState()) {
    loadSales();
  }

  /// Load all sales
  Future<void> loadSales() async {
    state = state.copyWith(isLoading: true, error: null);
    
    try {
      final sales = await _repository.getAllSales();
      state = state.copyWith(
        sales: sales,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  /// Add new sale
  Future<bool> addSale(SaleModel sale) async {
    try {
      await _repository.addSale(sale);
      await loadSales(); // Refresh the list
      return true;
    } catch (e) {
      state = state.copyWith(error: e.toString());
      return false;
    }
  }

  /// Get today's sales total
  double get todaysTotalSales {
    final today = DateTime.now();
    final todaysSales = state.sales.where((sale) {
      return sale.createdAt.year == today.year &&
             sale.createdAt.month == today.month &&
             sale.createdAt.day == today.day;
    });
    
    return todaysSales.fold(0.0, (total, sale) => total + sale.amount);
  }

  /// Get cash sales total
  double get cashSalesTotal {
    final cashSales = state.sales.where((sale) => sale.isCash);
    return cashSales.fold(0.0, (total, sale) => total + sale.amount);
  }

  /// Get credit sales total
  double get creditSalesTotal {
    final creditSales = state.sales.where((sale) => sale.isCredit);
    return creditSales.fold(0.0, (total, sale) => total + sale.amount);
  }
}

// Provider for sales notifier
final salesProvider = StateNotifierProvider<SalesNotifier, SalesState>((ref) {
  final repository = ref.watch(salesRepositoryProvider);
  return SalesNotifier(repository);
});
```

## Sales Screen (features/sales/presentation/screens/sales_screen.dart)
```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../logic/sales_provider.dart';
import '../widgets/sale_item_widget.dart';
import '../../../../core/utils/currency_utils.dart';

class SalesScreen extends ConsumerWidget {
  const SalesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final salesState = ref.watch(salesProvider);
    final salesNotifier = ref.read(salesProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Sales'),
        actions: [
          IconButton(
            onPressed: () => salesNotifier.loadSales(),
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: Column(
        children: [
          // Sales Summary Card
          Container(
            margin: const EdgeInsets.all(16),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Today\'s Sales',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      CurrencyUtils.format(salesNotifier.todaysTotalSales),
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        color: Theme.of(context).primaryColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Cash Sales',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                            Text(
                              CurrencyUtils.format(salesNotifier.cashSalesTotal),
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.green,
                              ),
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              'Credit Sales',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                            Text(
                              CurrencyUtils.format(salesNotifier.creditSalesTotal),
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.orange,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          
          // Sales List
          Expanded(
            child: salesState.isLoading
                ? const Center(child: CircularProgressIndicator())
                : salesState.error != null
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Error: ${salesState.error}',
                              style: const TextStyle(color: Colors.red),
                            ),
                            const SizedBox(height: 16),
                            ElevatedButton(
                              onPressed: () => salesNotifier.loadSales(),
                              child: const Text('Retry'),
                            ),
                          ],
                        ),
                      )
                    : salesState.sales.isEmpty
                        ? const Center(
                            child: Text('No sales recorded yet.'),
                          )
                        : ListView.builder(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            itemCount: salesState.sales.length,
                            itemBuilder: (context, index) {
                              final sale = salesState.sales[index];
                              return SaleItemWidget(sale: sale);
                            },
                          ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.go('/sales/add'),
        child: const Icon(Icons.add),
      ),
    );
  }
}
```

## Add Sale Screen (features/sales/presentation/screens/add_sale_screen.dart)
```dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../data/models/sale_model.dart';
import '../../logic/sales_provider.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_text_field.dart';

class AddSaleScreen extends ConsumerStatefulWidget {
  const AddSaleScreen({super.key});

  @override
  ConsumerState<AddSaleScreen> createState() => _AddSaleScreenState();
}

class _AddSaleScreenState extends ConsumerState<AddSaleScreen> {
  final _formKey = GlobalKey<FormState>();
  final _amountController = TextEditingController();
  final _descriptionController = TextEditingController();
  
  String _selectedType = 'cash';
  bool _isLoading = false;

  @override
  void dispose() {
    _amountController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _saveSale() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    final sale = SaleModel(
      amount: double.parse(_amountController.text),
      type: _selectedType,
      description: _descriptionController.text.isEmpty 
          ? null 
          : _descriptionController.text,
      createdAt: DateTime.now(),
    );

    final success = await ref.read(salesProvider.notifier).addSale(sale);

    setState(() => _isLoading = false);

    if (!mounted) return;

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Sale added successfully!'),
          backgroundColor: Colors.green,
        ),
      );
      context.pop();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Failed to add sale. Please try again.'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Sale'),
      ),
      body: Form(
        key: _formKey,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Amount field
              CustomTextField(
                label: 'Amount',
                controller: _amountController,
                keyboardType: TextInputType.number,
                prefixIcon: Icons.money,
                hintText: 'Enter sale amount',
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}')),
                ],
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter an amount';
                  }
                  final amount = double.tryParse(value);
                  if (amount == null || amount <= 0) {
                    return 'Please enter a valid amount';
                  }
                  return null;
                },
              ),
              
              const SizedBox(height: 16),
              
              // Sale type selection
              Text(
                'Sale Type',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: RadioListTile<String>(
                      title: const Text('Cash'),
                      value: 'cash',
                      groupValue: _selectedType,
                      onChanged: (value) {
                        setState(() => _selectedType = value!);
                      },
                    ),
                  ),
                  Expanded(
                    child: RadioListTile<String>(
                      title: const Text('Credit'),
                      value: 'credit',
                      groupValue: _selectedType,
                      onChanged: (value) {
                        setState(() => _selectedType = value!);
                      },
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 16),
              
              // Description field
              CustomTextField(
                label: 'Description (Optional)',
                controller: _descriptionController,
                prefixIcon: Icons.description,
                hintText: 'What was sold?',
                maxLines: 3,
              ),
              
              const SizedBox(height: 32),
              
              // Save button
              CustomButton(
                text: 'Save Sale',
                onPressed: _saveSale,
                isLoading: _isLoading,
                icon: Icons.save,
                width: double.infinity,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
```

## Sale Item Widget (features/sales/presentation/widgets/sale_item_widget.dart)
```dart
import 'package:flutter/material.dart';
import '../../data/models/sale_model.dart';
import '../../../../core/utils/currency_utils.dart';
import '../../../../core/utils/date_utils.dart';

class SaleItemWidget extends StatelessWidget {
  final SaleModel sale;

  const SaleItemWidget({
    super.key,
    required this.sale,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: sale.isCash ? Colors.green : Colors.orange,
          child: Icon(
            sale.isCash ? Icons.money : Icons.credit_card,
            color: Colors.white,
          ),
        ),
        title: Text(
          CurrencyUtils.format(sale.amount),
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              sale.type.toUpperCase(),
              style: TextStyle(
                color: sale.isCash ? Colors.green : Colors.orange,
                fontWeight: FontWeight.w500,
              ),
            ),
            if (sale.description != null && sale.description!.isNotEmpty)
              Text(sale.description!),
            Text(
              AppDateUtils.formatDateTime(sale.createdAt),
              style: const TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),
          ],
        ),
        trailing: sale.isCredit
            ? const Icon(
                Icons.schedule,
                color: Colors.orange,
              )
            : const Icon(
                Icons.check_circle,
                color: Colors.green,
              ),
      ),
    );
  }
}
```

## Customer Model (features/customers/data/models/customer_model.dart)
```dart
class CustomerModel {
  final int? id;
  final String name;
  final String? phone;
  final double balance;
  final DateTime createdAt;

  CustomerModel({
    this.id,
    required this.name,
    this.phone,
    this.balance = 0.0,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'phone': phone,
      'balance': balance,
      'created_at': createdAt.toIso8601String(),
    };
  }

  factory CustomerModel.fromMap(Map<String, dynamic> map) {
    return CustomerModel(
      id: map['id']?.toInt(),
      name: map['name'] ?? '',
      phone: map['phone'],
      balance: map['balance']?.toDouble() ?? 0.0,
      createdAt: DateTime.parse(map['created_at']),
    );
  }

  CustomerModel copyWith({
    int? id,
    String? name,
    String? phone,
    double? balance,
    DateTime? createdAt,
  }) {
    return CustomerModel(
      id: id ?? this.id,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      balance: balance ?? this.balance,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  bool get hasCredit => balance > 0;
}
```

## Customer Repository (features/customers/data/repositories/customers_repository.dart)
```dart
import '../models/customer_model.dart';
import '../../../../services/database_service.dart';

class CustomersRepository {
  final DatabaseService _db = DatabaseService.instance;

  /// Add a new customer
  Future<int> addCustomer(CustomerModel customer) async {
    final database = await _db.database;
    return await database.insert('customers', customer.toMap());
  }

  /// Get all customers
  Future<List<CustomerModel>> getAllCustomers() async {
    final database = await _db.database;
    final maps = await database.query(
      'customers',
      orderBy: 'name ASC',
    );
    
    return maps.map((map) => CustomerModel.fromMap(map)).toList();
  }

  /// Get customer by ID
  Future<CustomerModel?> getCustomerById(int id) async {
    final database = await _db.database;
    final maps = await database.query(
      'customers',
      where: 'id = ?',
      whereArgs: [id],
    );
    
    if (maps.isNotEmpty) {
      return CustomerModel.fromMap(maps.first);
    }
    return null;
  }

  /// Update customer
  Future<int> updateCustomer(CustomerModel customer) async {
    final database = await _db.database;
    return await database.update(
      'customers',
      customer.toMap(),
      where: 'id = ?',
      whereArgs: [customer.id],
    );
  }

  /// Delete customer
  Future<int> deleteCustomer(int id) async {
    final database = await _db.database;
    return await database.delete(
      'customers',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  /// Get customers with credit
  Future<List<CustomerModel>> getCustomersWithCredit() async {
    final database = await _db.database;
    final maps = await database.query(
      'customers',
      where: 'balance > 0',
      orderBy: 'balance DESC',
    );
    
    return maps.map((map) => CustomerModel.fromMap(map)).toList();
  }
}
```

## Customer Provider (features/customers/logic/customers_provider.dart)
```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/models/customer_model.dart';
import '../data/repositories/customers_repository.dart';

// Customers repository provider
final customersRepositoryProvider = Provider<CustomersRepository>((ref) {
  return CustomersRepository();
});

// Customers state class
class CustomersState {
  final List<CustomerModel> customers;
  final bool isLoading;
  final String? error;

  CustomersState({
    this.customers = const [],
    this.isLoading = false,
    this.error,
  });

  CustomersState copyWith({
    List<CustomerModel>? customers,
    bool? isLoading,
    String? error,
  }) {
    return CustomersState(
      customers: customers ?? this.customers,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

// Customers provider
class CustomersNotifier extends StateNotifier<CustomersState> {
  final CustomersRepository _repository;

  CustomersNotifier(this._repository) : super(CustomersState()) {
    loadCustomers();
  }

  /// Load all customers
  Future<void> loadCustomers() async {
    state = state.copyWith(isLoading: true, error: null);
    
    try {
      final customers = await _repository.getAllCustomers();
      state = state.copyWith(
        customers: customers,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  /// Add new customer
  Future<bool> addCustomer(CustomerModel customer) async {
    try {
      await _repository.addCustomer(customer);
      await loadCustomers(); // Refresh the list
      return true;
    } catch (e) {
      state = state.copyWith(error: e.toString());
      return false;
    }
  }

  /// Get customers with outstanding credit
  List<CustomerModel> get customersWithCredit {
    return state.customers.where((customer) => customer.hasCredit).toList();
  }

  /// Get total outstanding credit
  double get totalOutstandingCredit {
    return customersWithCredit.fold(
      0.0,
      (total, customer) => total + customer.balance,
    );
  }
}

// Provider for customers notifier
final customersProvider = StateNotifierProvider<CustomersNotifier, CustomersState>((ref) {
  final repository = ref.watch(customersRepositoryProvider);
  return CustomersNotifier(repository);
});
```

## Customers Screen (features/customers/presentation/screens/customers_screen.dart)
```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../logic/customers_provider.dart';
import '../../../../core/utils/currency_utils.dart';

class CustomersScreen extends ConsumerWidget {
  const CustomersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final customersState = ref.watch(customersProvider);
    final customersNotifier = ref.read(customersProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Customers'),
        actions: [
          IconButton(
            onPressed: () => customersNotifier.loadCustomers(),
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: Column(
        children: [
          // Credit Summary Card
          if (customersNotifier.totalOutstandingCredit > 0)
            Container(
              margin: const EdgeInsets.all(16),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Outstanding Credits',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        CurrencyUtils.format(customersNotifier.totalOutstandingCredit),
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          color: Colors.orange,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '${customersNotifier.customersWithCredit.length} customers with credit',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          
          // Customers List
          Expanded(
            child: customersState.isLoading
                ? const Center(child: CircularProgressIndicator())
                : customersState.error != null
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Error: ${customersState.error}',
                              style: const TextStyle(color: Colors.red),
                            ),
                            const SizedBox(height: 16),
                            ElevatedButton(
                              onPressed: () => customersNotifier.loadCustomers(),
                              child: const Text('Retry'),
                            ),
                          ],
                        ),
                      )
                    : customersState.customers.isEmpty
                        ? const Center(
                            child: Text('No customers added yet.'),
                          )
                        : ListView.builder(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            itemCount: customersState.customers.length,
                            itemBuilder: (context, index) {
                              final customer = customersState.customers[index];
                              return Card(
                                margin: const EdgeInsets.only(bottom: 8),
                                child: ListTile(
                                  leading: CircleAvatar(
                                    backgroundColor: customer.hasCredit 
                                        ? Colors.orange 
                                        : Colors.green,
                                    child: Text(
                                      customer.name.substring(0, 1).toUpperCase(),
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  title: Text(
                                    customer.name,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  subtitle: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      if (customer.phone != null)
                                        Text(customer.phone!),
                                      if (customer.hasCredit)
                                        Text(
                                          'Credit: ${CurrencyUtils.format(customer.balance)}',
                                          style: const TextStyle(
                                            color: Colors.orange,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                    ],
                                  ),
                                  trailing: customer.hasCredit
                                      ? const Icon(
                                          Icons.schedule,
                                          color: Colors.orange,
                                        )
                                      : const Icon(
                                          Icons.check_circle,
                                          color: Colors.green,
                                        ),
                                ),
                              );
                            },
                          ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // TODO: Navigate to add customer screen
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Add customer feature coming soon!'),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
```

## Expense Model (features/expenses/data/models/expense_model.dart)
```dart
class ExpenseModel {
  final int? id;
  final double amount;
  final String category;
  final String? description;
  final DateTime createdAt;

  ExpenseModel({
    this.id,
    required this.amount,
    required this.category,
    this.description,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'amount': amount,
      'category': category,
      'description': description,
      'created_at': createdAt.toIso8601String(),
    };
  }

  factory ExpenseModel.fromMap(Map<String, dynamic> map) {
    return ExpenseModel(
      id: map['id']?.toInt(),
      amount: map['amount']?.toDouble() ?? 0.0,
      category: map['category'] ?? '',
      description: map['description'],
      createdAt: DateTime.parse(map['created_at']),
    );
  }

  ExpenseModel copyWith({
    int? id,
    double? amount,
    String? category,
    String? description,
    DateTime? createdAt,
  }) {
    return ExpenseModel(
      id: id ?? this.id,
      amount: amount ?? this.amount,
      category: category ?? this.category,
      description: description ?? this.description,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  static List<String> get categories => [
    'Transport',
    'Supplies',
    'Rent',
    'Utilities',
    'Food',
    'Marketing',
    'Equipment',
    'Other',
  ];
}
```

## Expense Repository (features/expenses/data/repositories/expenses_repository.dart)
```dart
import '../models/expense_model.dart';
import '../../../../services/database_service.dart';

class ExpensesRepository {
  final DatabaseService _db = DatabaseService.instance;

  /// Add a new expense
  Future<int> addExpense(ExpenseModel expense) async {
    final database = await _db.database;
    return await database.insert('expenses', expense.toMap());
  }

  /// Get all expenses
  Future<List<ExpenseModel>> getAllExpenses() async {
    final database = await _db.database;
    final maps = await database.query(
      'expenses',
      orderBy: 'created_at DESC',
    );
    
    return maps.map((map) => ExpenseModel.fromMap(map)).toList();
  }

  /// Get expenses by date range
  Future<List<ExpenseModel>> getExpensesByDateRange(DateTime start, DateTime end) async {
    final database = await _db.database;
    final maps = await database.query(
      'expenses',
      where: 'created_at >= ? AND created_at <= ?',
      whereArgs: [start.toIso8601String(), end.toIso8601String()],
      orderBy: 'created_at DESC',
    );
    
    return maps.map((map) => ExpenseModel.fromMap(map)).toList();
  }

  /// Get today's expenses
  Future<List<ExpenseModel>> getTodaysExpenses() async {
    final today = DateTime.now();
    final startOfDay = DateTime(today.year, today.month, today.day);
    final endOfDay = DateTime(today.year, today.month, today.day, 23, 59, 59);
    
    return await getExpensesByDateRange(startOfDay, endOfDay);
  }

  /// Update expense
  Future<int> updateExpense(ExpenseModel expense) async {
    final database = await _db.database;
    return await database.update(
      'expenses',
      expense.toMap(),
      where: 'id = ?',
      whereArgs: [expense.id],
    );
  }

  /// Delete expense
  Future<int> deleteExpense(int id) async {
    final database = await _db.database;
    return await database.delete(
      'expenses',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
```

## Expense Provider (features/expenses/logic/expenses_provider.dart)
```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/models/expense_model.dart';
import '../data/repositories/expenses_repository.dart';

// Expenses repository provider
final expensesRepositoryProvider = Provider<ExpensesRepository>((ref) {
  return ExpensesRepository();
});

// Expenses state class
class ExpensesState {
  final List<ExpenseModel> expenses;
  final bool isLoading;
  final String? error;

  ExpensesState({
    this.expenses = const [],
    this.isLoading = false,
    this.error,
  });

  ExpensesState copyWith({
    List<ExpenseModel>? expenses,
    bool? isLoading,
    String? error,
  }) {
    return ExpensesState(
      expenses: expenses ?? this.expenses,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

// Expenses provider
class ExpensesNotifier extends StateNotifier<ExpensesState> {
  final ExpensesRepository _repository;

  ExpensesNotifier(this._repository) : super(ExpensesState()) {
    loadExpenses();
  }

  /// Load all expenses
  Future<void> loadExpenses() async {
    state = state.copyWith(isLoading: true, error: null);
    
    try {
      final expenses = await _repository.getAllExpenses();
      state = state.copyWith(
        expenses: expenses,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  /// Add new expense
  Future<bool> addExpense(ExpenseModel expense) async {
    try {
      await _repository.addExpense(expense);
      await loadExpenses(); // Refresh the list
      return true;
    } catch (e) {
      state = state.copyWith(error: e.toString());
      return false;
    }
  }

  /// Get today's expenses total
  double get todaysTotalExpenses {
    final today = DateTime.now();
    final todaysExpenses = state.expenses.where((expense) {
      return expense.createdAt.year == today.year &&
             expense.createdAt.month == today.month &&
             expense.createdAt.day == today.day;
    });
    
    return todaysExpenses.fold(0.0, (total, expense) => total + expense.amount);
  }
}

// Provider for expenses notifier
final expensesProvider = StateNotifierProvider<ExpensesNotifier, ExpensesState>((ref) {
  final repository = ref.watch(expensesRepositoryProvider);
  return ExpensesNotifier(repository);
});
```

## Expenses Screen (features/expenses/presentation/screens/expenses_screen.dart)
```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../logic/expenses_provider.dart';
import '../../../../core/utils/currency_utils.dart';
import '../../../../core/utils/date_utils.dart';

class ExpensesScreen extends ConsumerWidget {
  const ExpensesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final expensesState = ref.watch(expensesProvider);
    final expensesNotifier = ref.read(expensesProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Expenses'),
        actions: [
          IconButton(
            onPressed: () => expensesNotifier.loadExpenses(),
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: Column(
        children: [
          // Expenses Summary Card
          Container(
            margin: const EdgeInsets.all(16),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Today\'s Expenses',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      CurrencyUtils.format(expensesNotifier.todaysTotalExpenses),
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        color: Colors.red,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          
          // Expenses List
          Expanded(
            child: expensesState.isLoading
                ? const Center(child: CircularProgressIndicator())
                : expensesState.error != null
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Error: ${expensesState.error}',
                              style: const TextStyle(color: Colors.red),
                            ),
                            const SizedBox(height: 16),
                            ElevatedButton(
                              onPressed: () => expensesNotifier.loadExpenses(),
                              child: const Text('Retry'),
                            ),
                          ],
                        ),
                      )
                    : expensesState.expenses.isEmpty
                        ? const Center(
                            child: Text('No expenses recorded yet.'),
                          )
                        : ListView.builder(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            itemCount: expensesState.expenses.length,
                            itemBuilder: (context, index) {
                              final expense = expensesState.expenses[index];
                              return Card(
                                margin: const EdgeInsets.only(bottom: 8),
                                child: ListTile(
                                  leading: CircleAvatar(
                                    backgroundColor: Colors.red,
                                    child: const Icon(
                                      Icons.money_off,
                                      color: Colors.white,
                                    ),
                                  ),
                                  title: Text(
                                    CurrencyUtils.format(expense.amount),
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                  subtitle: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        expense.category,
                                        style: const TextStyle(
                                          color: Colors.red,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      if (expense.description != null && 
                                          expense.description!.isNotEmpty)
                                        Text(expense.description!),
                                      Text(
                                        AppDateUtils.formatDateTime(expense.createdAt),
                                        style: const TextStyle(
                                          fontSize: 12,
                                          color: Colors.grey,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // TODO: Navigate to add expense screen
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Add expense feature coming soon!'),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
```

## App Router (config/app_router.dart)
```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../features/sales/presentation/screens/sales_screen.dart';
import '../features/sales/presentation/screens/add_sale_screen.dart';
import '../features/customers/presentation/screens/customers_screen.dart';
import '../features/expenses/presentation/screens/expenses_screen.dart';
import 'main_navigation.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/sales',
    routes: [
      ShellRoute(
        builder: (context, state, child) {
          return MainNavigation(child: child);
        },
        routes: [
          GoRoute(
            path: '/sales',
            builder: (context, state) => const SalesScreen(),
          ),
          GoRoute(
            path: '/customers',
            builder: (context, state) => const CustomersScreen(),
          ),
          GoRoute(
            path: '/expenses',
            builder: (context, state) => const ExpensesScreen(),
          ),
        ],
      ),
      GoRoute(
        path: '/sales/add',
        builder: (context, state) => const AddSaleScreen(),
      ),
    ],
  );
});
```

## Main Navigation (config/main_navigation.dart)
```dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MainNavigation extends StatelessWidget {
  final Widget child;

  const MainNavigation({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: child,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _calculateSelectedIndex(context),
        onTap: (index) => _onItemTapped(index, context),
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: 'Sales',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.people),
            label: 'Customers',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.money_off),
            label: 'Expenses',
          ),
        ],
      ),
    );
  }

  static int _calculateSelectedIndex(BuildContext context) {
    final String location = GoRouterState.of(context).uri.path;
    if (location.startsWith('/sales')) {
      return 0;
    }
    if (location.startsWith('/customers')) {
      return 1;
    }
    if (location.startsWith('/expenses')) {
      return 2;
    }
    return 0;
  }

  void _onItemTapped(int index, BuildContext context) {
    switch (index) {
      case 0:
        GoRouter.of(context).go('/sales');
        break;
      case 1:
        GoRouter.of(context).go('/customers');
        break;
      case 2:
        GoRouter.of(context).go('/expenses');
        break;
    }
  }
}
