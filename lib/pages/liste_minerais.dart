import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ListeMineraisPage extends StatefulWidget {
  const ListeMineraisPage({super.key});

  @override
  State<ListeMineraisPage> createState() => _ListeMineraisPageState();
}

class _ListeMineraisPageState extends State<ListeMineraisPage> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedFilter = 'Tous';
  String _selectedSort = 'Date';
  bool _isGridView = false;

  // Données exemple
  final List<Map<String, dynamic>> _minerais = [
    {
      'id': '001',
      'nom': 'Or',
      'type': 'Métal précieux',
      'quantite': 125.5,
      'unite': 'kg',
      'prix': 75000,
      'date': '2024-01-15',
      'statut': 'Disponible',
      'origine': 'Mine A',
    },
    {
      'id': '002',
      'nom': 'Cuivre',
      'type': 'Métal industriel',
      'quantite': 850.0,
      'unite': 'kg',
      'prix': 8500,
      'date': '2024-01-14',
      'statut': 'En traitement',
      'origine': 'Mine B',
    },
    {
      'id': '003',
      'nom': 'Diamant',
      'type': 'Pierre précieuse',
      'quantite': 2.8,
      'unite': 'carats',
      'prix': 150000,
      'date': '2024-01-13',
      'statut': 'Disponible',
      'origine': 'Mine C',
    },
    {
      'id': '004',
      'nom': 'Fer',
      'type': 'Métal industriel',
      'quantite': 1200.0,
      'unite': 'kg',
      'prix': 1200,
      'date': '2024-01-12',
      'statut': 'Disponible',
      'origine': 'Mine D',
    },
    {
      'id': '005',
      'nom': 'Argent',
      'type': 'Métal précieux',
      'quantite': 95.0,
      'unite': 'kg',
      'prix': 45000,
      'date': '2024-01-11',
      'statut': 'Réservé',
      'origine': 'Mine A',
    },
  ];

  List<Map<String, dynamic>> get _filteredMinerais {
    var filtered = _minerais.where((minerai) {
      final matchesSearch = minerai['nom'].toString().toLowerCase().contains(
                _searchController.text.toLowerCase(),
              ) ||
          minerai['origine'].toString().toLowerCase().contains(
                _searchController.text.toLowerCase(),
              );

      final matchesFilter = _selectedFilter == 'Tous' ||
          minerai['type'] == _selectedFilter ||
          minerai['statut'] == _selectedFilter;

      return matchesSearch && matchesFilter;
    }).toList();

    // Tri
    switch (_selectedSort) {
      case 'Nom':
        filtered.sort((a, b) => a['nom'].compareTo(b['nom']));
        break;
      case 'Quantité':
        filtered.sort((a, b) => b['quantite'].compareTo(a['quantite']));
        break;
      case 'Prix':
        filtered.sort((a, b) => b['prix'].compareTo(a['prix']));
        break;
      case 'Date':
      default:
        filtered.sort((a, b) => b['date'].compareTo(a['date']));
        break;
    }

    return filtered;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: const Text(
          'Liste des Minerais',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black87),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        systemOverlayStyle: SystemUiOverlayStyle.dark,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: Icon(
              _isGridView ? Icons.view_list : Icons.grid_view,
              color: Colors.black87,
            ),
            onPressed: () {
              setState(() {
                _isGridView = !_isGridView;
              });
            },
          ),
          IconButton(
            icon: const Icon(Icons.add, color: Colors.black87),
            onPressed: () {
              _showAddMineraiDialog();
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Barre de recherche et filtres
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.white,
            child: Column(
              children: [
                // Champ de recherche
                TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: 'Rechercher un minerai...',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: _searchController.text.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              _searchController.clear();
                              setState(() {});
                            },
                          )
                        : null,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Colors.grey.shade300),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Colors.blue.shade600),
                    ),
                    filled: true,
                    fillColor: Colors.grey.shade50,
                  ),
                  onChanged: (value) {
                    setState(() {});
                  },
                ),

                const SizedBox(height: 16),

                // Filtres et tri
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey.shade300),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            value: _selectedFilter,
                            isExpanded: true,
                            items: [
                              'Tous',
                              'Métal précieux',
                              'Métal industriel',
                              'Pierre précieuse',
                              'Disponible',
                              'En traitement',
                              'Réservé',
                            ].map((String value) {
                              return DropdownMenuItem<String>(
                                value: value,
                                child: Text(value),
                              );
                            }).toList(),
                            onChanged: (String? value) {
                              setState(() {
                                _selectedFilter = value!;
                              });
                            },
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey.shade300),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            value: _selectedSort,
                            isExpanded: true,
                            items: ['Date', 'Nom', 'Quantité', 'Prix'].map((
                              String value,
                            ) {
                              return DropdownMenuItem<String>(
                                value: value,
                                child: Text('Trier par $value'),
                              );
                            }).toList(),
                            onChanged: (String? value) {
                              setState(() {
                                _selectedSort = value!;
                              });
                            },
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Liste des minerais
          Expanded(
            child: _filteredMinerais.isEmpty
                ? _buildEmptyState()
                : _isGridView
                    ? _buildGridView()
                    : _buildListView(),
          ),
        ],
      ),
    );
  }

  Widget _buildListView() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _filteredMinerais.length,
      itemBuilder: (context, index) {
        final minerai = _filteredMinerais[index];
        return _buildMineraiCard(minerai);
      },
    );
  }

  Widget _buildGridView() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.8,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
        ),
        itemCount: _filteredMinerais.length,
        itemBuilder: (context, index) {
          final minerai = _filteredMinerais[index];
          return _buildMineraiGridCard(minerai);
        },
      ),
    );
  }

  Widget _buildMineraiCard(Map<String, dynamic> minerai) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: InkWell(
        onTap: () {
          _showMineraiDetails(minerai);
        },
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // En-tête
              Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: _getStatusColor(
                        minerai['statut'],
                      ).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Icon(
                      _getMineraiIcon(minerai['type']),
                      color: _getStatusColor(minerai['statut']),
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          minerai['nom'],
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        Text(
                          minerai['type'],
                          style: TextStyle(
                            color: Colors.grey.shade600,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: _getStatusColor(
                        minerai['statut'],
                      ).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      minerai['statut'],
                      style: TextStyle(
                        color: _getStatusColor(minerai['statut']),
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 8),

              // Informations principales
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Quantité',
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 12,
                        ),
                      ),
                      Text(
                        '${minerai['quantite']} ${minerai['unite']}',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'Prix',
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 12,
                        ),
                      ),
                      Text(
                        '${minerai['prix'].toString()} XAF',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                          color: Colors.green,
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 6),

              // Informations secondaires
              Row(
                children: [
                  Icon(
                    Icons.location_on_outlined,
                    size: 14,
                    color: Colors.grey.shade600,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    minerai['origine'],
                    style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                  ),
                  const Spacer(),
                  Icon(
                    Icons.calendar_today_outlined,
                    size: 14,
                    color: Colors.grey.shade600,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    minerai['date'],
                    style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMineraiGridCard(Map<String, dynamic> minerai) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: InkWell(
        onTap: () {
          _showMineraiDetails(minerai);
        },
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Icône et statut
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: 35,
                    height: 35,
                    decoration: BoxDecoration(
                      color: _getStatusColor(
                        minerai['statut'],
                      ).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(17.5),
                    ),
                    child: Icon(
                      _getMineraiIcon(minerai['type']),
                      color: _getStatusColor(minerai['statut']),
                      size: 18,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: _getStatusColor(
                        minerai['statut'],
                      ).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      minerai['statut'],
                      style: TextStyle(
                        color: _getStatusColor(minerai['statut']),
                        fontSize: 8,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 8),

              // Nom et type
              Text(
                minerai['nom'],
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              Text(
                minerai['type'],
                style: TextStyle(color: Colors.grey.shade600, fontSize: 10),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),

              const Spacer(),

              // Quantité et prix
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${minerai['quantite']} ${minerai['unite']}',
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                  ),
                  Text(
                    '${minerai['prix']} XAF',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                      color: Colors.green,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.search_off, size: 80, color: Colors.grey.shade400),
          const SizedBox(height: 16),
          Text(
            'Aucun minerai trouvé',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.grey.shade600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Essayez de modifier vos filtres de recherche',
            style: TextStyle(fontSize: 14, color: Colors.grey.shade500),
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(String statut) {
    switch (statut) {
      case 'Disponible':
        return Colors.green;
      case 'En traitement':
        return Colors.orange;
      case 'Réservé':
        return Colors.blue;
      default:
        return Colors.grey;
    }
  }

  IconData _getMineraiIcon(String type) {
    switch (type) {
      case 'Métal précieux':
        return Icons.diamond;
      case 'Métal industriel':
        return Icons.hardware;
      case 'Pierre précieuse':
        return Icons.star;
      default:
        return Icons.category;
    }
  }

  void _showMineraiDetails(Map<String, dynamic> minerai) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(minerai['nom']),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildDetailRow('ID', minerai['id']),
                _buildDetailRow('Type', minerai['type']),
                _buildDetailRow(
                  'Quantité',
                  '${minerai['quantite']} ${minerai['unite']}',
                ),
                _buildDetailRow('Prix', '${minerai['prix']} XAF'),
                _buildDetailRow('Statut', minerai['statut']),
                _buildDetailRow('Origine', minerai['origine']),
                _buildDetailRow('Date', minerai['date']),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Fermer'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                _editMinerai(minerai);
              },
              child: const Text('Modifier'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                _deleteMinerai(minerai);
              },
              child: const Text(
                'Supprimer',
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 80,
            child: Text(
              '$label:',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }

  void _showAddMineraiDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Ajouter un minerai'),
          content: const Text('Formulaire d\'ajout de minerai à implémenter'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Annuler'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Minerai ajouté avec succès')),
                );
              },
              child: const Text('Ajouter'),
            ),
          ],
        );
      },
    );
  }

  void _editMinerai(Map<String, dynamic> minerai) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Modification de ${minerai['nom']} à implémenter'),
      ),
    );
  }

  void _deleteMinerai(Map<String, dynamic> minerai) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Supprimer le minerai'),
          content: Text(
            'Êtes-vous sûr de vouloir supprimer ${minerai['nom']}?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Annuler'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('${minerai['nom']} supprimé avec succès'),
                  ),
                );
              },
              child: const Text(
                'Supprimer',
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );
  }
}
