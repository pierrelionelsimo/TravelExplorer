import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../data/destinations_repository.dart';
import '../models/destination.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/empty_state.dart';

/// Formulaire de réservation pour la destination [destinationId].
///
/// Comporte 5 champs validés (le cahier des charges en demande au moins 3) :
/// nom complet, email, téléphone, nombre de voyageurs, date de départ.
class BookingFormScreen extends StatefulWidget {
  final String destinationId;

  const BookingFormScreen({super.key, required this.destinationId});

  @override
  State<BookingFormScreen> createState() => _BookingFormScreenState();
}

class _BookingFormScreenState extends State<BookingFormScreen> {
  final _repository = DestinationsRepository();
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _dateController = TextEditingController();

  int _travelers = 2;
  DateTime? _selectedDate;

  late Future<Destination?> _destinationFuture;

  static final _emailRegex =
      RegExp(r'^[\w\.\-]+@[\w\-]+\.[a-zA-Z]{2,}$');

  @override
  void initState() {
    super.initState();
    _destinationFuture = _repository.fetchById(widget.destinationId);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _dateController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: now.add(const Duration(days: 30)),
      firstDate: now,
      lastDate: now.add(const Duration(days: 730)),
    );
    if (picked != null) {
      setState(() {
        _selectedDate = picked;
        _dateController.text = DateFormat('dd/MM/yyyy').format(picked);
      });
    }
  }

  void _submit(Destination destination) {
    final isValid = _formKey.currentState!.validate();
    if (!isValid || _selectedDate == null) {
      if (_selectedDate == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Merci de choisir une date de départ.')),
        );
      }
      return;
    }

    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        icon: const Icon(Icons.check_circle, color: Colors.green, size: 40),
        title: const Text('Réservation confirmée'),
        content: Text(
          'Merci ${_nameController.text} ! Votre voyage à '
          '${destination.name} pour $_travelers voyageur(s) le '
          '${_dateController.text} est enregistré. Une confirmation sera '
          'envoyée à ${_emailController.text}.',
        ),
        actions: [
          FilledButton(
            onPressed: () {
              Navigator.of(dialogContext).pop(); // ferme le dialogue
              context.pop(); // retourne à l'écran de détail (contexte de l'écran, toujours monté)
            },
            child: const Text('Parfait'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Réserver')),
      body: FutureBuilder<Destination?>(
        future: _destinationFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final destination = snapshot.data;
          if (destination == null) {
            return const EmptyState(
              icon: Icons.error_outline,
              title: 'Destination introuvable',
              message: 'Impossible de charger cette réservation.',
            );
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Card(
                    child: ListTile(
                      leading: const Icon(Icons.flight_takeoff_rounded),
                      title: Text(destination.name),
                      subtitle: Text(
                          '${destination.country} · ${destination.durationDays} jours'),
                      trailing: Text(
                        '${destination.pricePerPerson.toStringAsFixed(0)} €/pers.',
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text('Vos informations',
                      style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 12),

                  // Champ 1 — nom complet
                  CustomTextField(
                    controller: _nameController,
                    label: 'Nom complet',
                    icon: Icons.person_outline,
                    validator: (value) {
                      if (value == null || value.trim().length < 3) {
                        return 'Entrez un nom valide (3 caractères min.)';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  // Champ 2 — email
                  CustomTextField(
                    controller: _emailController,
                    label: 'Adresse email',
                    icon: Icons.email_outlined,
                    keyboardType: TextInputType.emailAddress,
                    validator: (value) {
                      if (value == null || !_emailRegex.hasMatch(value.trim())) {
                        return 'Entrez une adresse email valide';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  // Champ 3 — téléphone
                  CustomTextField(
                    controller: _phoneController,
                    label: 'Téléphone',
                    icon: Icons.phone_outlined,
                    keyboardType: TextInputType.phone,
                    validator: (value) {
                      final digits =
                          (value ?? '').replaceAll(RegExp(r'\D'), '');
                      if (digits.length < 8) {
                        return 'Entrez un numéro de téléphone valide';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  // Champ 4 — nombre de voyageurs (DropdownButtonFormField)
                  DropdownButtonFormField<int>(
                    value: _travelers,
                    decoration: const InputDecoration(
                      labelText: 'Nombre de voyageurs',
                      prefixIcon: Icon(Icons.people_outline),
                    ),
                    items: [
                      for (var i = 1; i <= 10; i++)
                        DropdownMenuItem(value: i, child: Text('$i'))
                    ],
                    onChanged: (value) =>
                        setState(() => _travelers = value ?? 1),
                  ),
                  const SizedBox(height: 16),

                  // Champ 5 — date de départ (date picker)
                  CustomTextField(
                    controller: _dateController,
                    label: 'Date de départ souhaitée',
                    icon: Icons.calendar_today_outlined,
                    readOnly: true,
                    onTap: _pickDate,
                    validator: (value) {
                      if (_selectedDate == null) {
                        return 'Choisissez une date de départ';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 28),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => _submit(destination),
                      child: const Text('Confirmer la réservation'),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
