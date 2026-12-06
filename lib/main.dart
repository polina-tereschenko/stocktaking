import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(home: NavigationExample()));
}

class Place {
  final String name;
  final String description;

  Place({required this.name, required this.description});
}

class NavigationExample extends StatefulWidget {
  const NavigationExample({super.key});

  @override
  State<NavigationExample> createState() => _NavigationExampleState();
}

class _NavigationExampleState extends State<NavigationExample> {
  int currentPageIndex = 0;
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final List<Place> _places = [];
  bool _showForm = false;

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _savePlace() {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    final newPlace = Place(
      name: _nameController.text.trim(),
      description: _descriptionController.text.trim(),
    );
    setState(() {
      _places.add(newPlace);
      _showForm = false;
    });
    _nameController.clear();
    _descriptionController.clear();
  }

  // HOME
  Widget _buildHomePage() {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
      children: [
        const Text(
          'My places',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        if (_showForm)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Add new place',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _nameController,
                      decoration: const InputDecoration(
                        labelText: 'Place name',
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Enter place name';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _descriptionController,
                      decoration: const InputDecoration(
                        labelText: 'Description',
                        border: OutlineInputBorder(),
                      ),
                      maxLines: 3,
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _savePlace,
                        child: const Text('Save place'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        if (_places.isEmpty && !_showForm)
          const Center(
            child: Padding(
              padding: EdgeInsets.all(24),
              child: Text('No places yet. Press + to add one!'),
            ),
          ),
        ..._places.map((place) {
          return Card(
            child: ListTile(
              leading: const Icon(Icons.location_on),
              title: Text(place.name),
              subtitle: Text(place.description),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => PlaceDetailsPage(place: place),
                  ),
                );
              },
            ),
          );
        }),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: currentPageIndex == 0
          ? _buildHomePage()
          : currentPageIndex == 1
          ? const Center(child: Text('Profile'))
          : const Center(child: Text('Settings')),
      floatingActionButton: currentPageIndex == 0
          ? FloatingActionButton(
              onPressed: () {
                setState(() {
                  _showForm = !_showForm;
                });
              },
              child: Icon(_showForm ? Icons.close : Icons.add),
            )
          : null,

      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      bottomNavigationBar: NavigationBar(
        selectedIndex: currentPageIndex,
        onDestinationSelected: (int index) {
          setState(() {
            currentPageIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(icon: Icon(Icons.person), label: 'Profile'),
          NavigationDestination(icon: Icon(Icons.settings), label: 'Settings'),
        ],
      ),
    );
  }
}

class PlaceDetailsPage extends StatelessWidget {
  final Place place;
  const PlaceDetailsPage({super.key, required this.place});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(place.name)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              place.name,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Text(place.description),
          ],
        ),
      ),
    );
  }
}
