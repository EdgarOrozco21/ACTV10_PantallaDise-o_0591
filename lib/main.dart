import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// --- MODELO DE DATOS ---
class Expense {
  final String id;
  final String description;
  final double amount;
  final DateTime date;

  Expense({
    required this.id,
    required this.description,
    required this.amount,
    required this.date,
  });
}

// --- PROVIDER (Estado de la App) ---
class ExpenseData extends ChangeNotifier {
  final List<Expense> _expenses;

  ExpenseData()
      : _expenses = [
          // Datos iniciales de prueba (Mock Data)
          Expense(
            id: 'e1',
            description: 'Supermercado',
            amount: 75.50,
            date: DateTime.now().subtract(const Duration(days: 2)),
          ),
          Expense(
            id: 'e2',
            description: 'Restaurante',
            amount: 42.00,
            date: DateTime.now().subtract(const Duration(days: 5)),
          ),
          Expense(
            id: 'e3',
            description: 'Transporte',
            amount: 20.00,
            date: DateTime.now().subtract(const Duration(days: 1)),
          ),
          Expense(
            id: 'e4',
            description: 'Suscripción Online',
            amount: 12.99,
            date: DateTime.now().subtract(const Duration(days: 10)),
          ),
        ];

  // Getter para acceder a la lista (protegida)
  List<Expense> get expenses => List.unmodifiable(_expenses);

  // Getter para calcular el total dinámicamente
  double get totalExpenses {
    double total = 0.0;
    for (var expense in _expenses) {
      total += expense.amount;
    }
    return total;
  }

  void addExpense(Expense expense) {
    _expenses.add(expense);
    notifyListeners(); // Notifica a los widgets que escuchan los cambios
  }

  // Función para agregar un gasto de prueba rápido
  void addNewMockExpense() {
    addExpense(
      Expense(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        description: 'Nuevo Gasto Mock',
        amount: (DateTime.now().millisecond % 100).toDouble() + 5.0,
        date: DateTime.now(),
      ),
    );
  }
}

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => ExpenseData(),
      child: const FinanTrackApp(),
    ),
  );
}

// --- WIDGET PRINCIPAL ---
class FinanTrackApp extends StatelessWidget {
  const FinanTrackApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FinanTrack',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.black,
          brightness: Brightness.light,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.grey[100],
            foregroundColor: Colors.black,
            elevation: 0,
            side: const BorderSide(color: Colors.black, width: 1.5),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
            padding: const EdgeInsets.symmetric(vertical: 16),
          ),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const DashboardScreen(),
        '/agregarGasto': (context) => const PlaceholderScreen(title: "Agregar Gasto"),
        '/listaGastos': (context) => const PlaceholderScreen(title: "Ver Gastos"),
        '/presupuestos': (context) => const PlaceholderScreen(title: "Presupuestos"),
      },
    );
  }
}

// --- PANTALLA DASHBOARD ---
class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _currentIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _currentIndex = index;
    });

    switch (index) {
      case 0:
        // Inicio
        break;
      case 1:
        Navigator.pushNamed(context, '/listaGastos');
        break;
      case 2:
        Navigator.pushNamed(context, '/presupuestos');
        break;
      case 3:
        // Perfil
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              const SizedBox(height: 10),
              const Text(
                "Resumen mensual",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 24),
              
              // Widget refactorizado para el total
              const TotalCardWidget(), 
              
              const SizedBox(height: 32),
              
              // Botones de menú
              MenuButtonWidget(
                label: "Agregar gasto",
                onTap: () => Navigator.pushNamed(context, '/agregarGasto'),
              ),
              const SizedBox(height: 16),
              MenuButtonWidget(
                label: "Ver gastos",
                onTap: () => Navigator.pushNamed(context, '/listaGastos'),
              ),
              const SizedBox(height: 16),
              MenuButtonWidget(
                label: "Presupuestos",
                onTap: () => Navigator.pushNamed(context, '/presupuestos'),
              ),
              const Spacer(),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: Colors.grey, width: 0.5)),
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: _onItemTapped,
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          selectedItemColor: Colors.black,
          unselectedItemColor: Colors.grey,
          showUnselectedLabels: true,
          elevation: 0,
          items: const <BottomNavigationBarItem>[
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home),
              label: "Inicio",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.receipt_long_outlined),
              activeIcon: Icon(Icons.receipt_long),
              label: "Gastos",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.attach_money),
              label: "Ingresos",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              activeIcon: Icon(Icons.person),
              label: "Perfil",
            ),
          ],
        ),
      ),
    );
  }
}

// --- WIDGET PERSONALIZADO: TARJETA DE TOTAL ---
class TotalCardWidget extends StatelessWidget {
  const TotalCardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    // Escuchamos los cambios en ExpenseData
    final expenseData = Provider.of<ExpenseData>(context); 

    return Container(
      width: double.infinity,
      height: 180,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.black87, width: 1.5),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: Colors.black.withAlpha(12),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: <Widget>[
          const Text(
            "Total gastado del mes",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: Colors.black87,
            ),
          ),
          const Spacer(),
          Text(
            "\$${expenseData.totalExpenses.toStringAsFixed(2)}", // Dato dinámico del Provider
            style: const TextStyle(
              fontSize: 40,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          const Spacer(),
        ],
      ),
    );
  }
}

// --- WIDGET PERSONALIZADO: BOTÓN DE MENÚ ---
class MenuButtonWidget extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const MenuButtonWidget({
    super.key,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onTap,
        child: Text(
          label,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
        ),
      ),
    );
  }
}

// --- PANTALLA PLACEHOLDER (Para rutas vacías) ---
class PlaceholderScreen extends StatelessWidget {
  final String title;
  const PlaceholderScreen({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(
              "Pantalla: $title",
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 20),
            // Ejemplo condicional: Si es "Agregar Gasto", mostramos botón para probar el Provider
            if (title == "Agregar Gasto")
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: MenuButtonWidget(
                  label: "Añadir Gasto Mock",
                  onTap: () {
                    // Llamamos a la función del Provider sin escuchar cambios (listen: false)
                    Provider.of<ExpenseData>(context, listen: false).addNewMockExpense();
                    
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('¡Gasto de prueba añadido! Revisa el Dashboard.'),
                        duration: Duration(seconds: 1),
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}