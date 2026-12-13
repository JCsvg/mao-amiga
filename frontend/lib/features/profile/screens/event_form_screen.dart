import 'package:flutter/material.dart';
import 'package:signals/signals_flutter.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/models/ong_profile.dart';
import '../profile_controller.dart';

/// Galeria fixa de imagens mock disponíveis para ilustrar um evento — não há
/// upload real de imagem neste protótipo, só seleção entre assets existentes.
const _availableEventImages = [
  'assets/images/posts/canil_post.png',
  'assets/images/posts/natal_campanha_post.png',
  'assets/images/posts/maos_plantam_post.jpg',
  'assets/images/posts/esporte_todos_post.jpg',
  'assets/images/posts/biblioteca_viva_post.jpg',
  'assets/images/posts/mar_limpo_post.jpg',
];

class EventFormScreen extends StatefulWidget {
  /// Se [existingEvent] for `null`, cria um evento novo. Caso contrário,
  /// edita o evento informado.
  const EventFormScreen({super.key, this.existingEvent});

  final OngEvent? existingEvent;

  @override
  State<EventFormScreen> createState() => _EventFormScreenState();
}

class _EventFormScreenState extends State<EventFormScreen> {
  late final _titleController = TextEditingController(
    text: widget.existingEvent?.title ?? '',
  );
  late final _timeController = TextEditingController(
    text: widget.existingEvent?.time ?? '',
  );
  late final _locationController = TextEditingController(
    text: widget.existingEvent?.location ?? '',
  );
  late final _descriptionController = TextEditingController(
    text: widget.existingEvent?.description ?? '',
  );
  late DateTime? _date = widget.existingEvent?.date;
  late final Set<String> _selectedImages = {
    ...(widget.existingEvent?.imageAssets ?? const []),
  };

  bool get _isEditing => widget.existingEvent != null;

  @override
  void dispose() {
    _titleController.dispose();
    _timeController.dispose();
    _locationController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _date ?? now,
      firstDate: DateTime(now.year - 1),
      lastDate: DateTime(now.year + 2),
    );
    if (picked != null) {
      setState(() => _date = picked);
    }
  }

  void _save() {
    final title = _titleController.text.trim();
    final time = _timeController.text.trim();

    if (title.isEmpty || time.isEmpty || _date == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Preencha pelo menos título, data e horário.'),
        ),
      );
      return;
    }

    if (_isEditing) {
      updateOwnEvent(
        widget.existingEvent!.id,
        widget.existingEvent!.copyWith(
          date: _date,
          title: title,
          time: time,
          location: _locationController.text.trim(),
          description: _descriptionController.text.trim(),
          imageAssets: _selectedImages.toList(),
        ),
      );
    } else {
      addOwnEvent(
        OngEvent(
          id: 'e${DateTime.now().microsecondsSinceEpoch}',
          date: _date!,
          title: title,
          time: time,
          location: _locationController.text.trim(),
          description: _descriptionController.text.trim(),
          imageAssets: _selectedImages.toList(),
        ),
      );
    }

    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(builder: (context) => _buildScreen(context));
  }

  Widget _buildScreen(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        iconTheme: IconThemeData(color: AppColors.textPrimary),
        title: Text(
          _isEditing ? 'Editar evento' : 'Criar evento',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _FormField(label: 'Título', controller: _titleController),
          const SizedBox(height: 16),
          Text(
            'Data',
            style: TextStyle(color: AppColors.textSecondary, fontSize: 14),
          ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: _pickDate,
            icon: const Icon(Icons.calendar_today_outlined, size: 18),
            label: Text(
              _date == null
                  ? 'Selecionar data'
                  : '${_date!.day.toString().padLeft(2, '0')}/'
                        '${_date!.month.toString().padLeft(2, '0')}/'
                        '${_date!.year}',
            ),
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.textPrimary,
              side: BorderSide(color: AppColors.border),
            ),
          ),
          const SizedBox(height: 16),
          _FormField(
            label: 'Horário (ex.: 14h - 18h)',
            controller: _timeController,
          ),
          const SizedBox(height: 16),
          _FormField(label: 'Local', controller: _locationController),
          const SizedBox(height: 16),
          _FormField(
            label: 'Descrição',
            controller: _descriptionController,
            maxLines: 4,
          ),
          const SizedBox(height: 20),
          Text(
            'Imagens',
            style: TextStyle(color: AppColors.textSecondary, fontSize: 14),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: _availableEventImages.map((asset) {
              final isSelected = _selectedImages.contains(asset);
              return GestureDetector(
                onTap: () => setState(() {
                  isSelected
                      ? _selectedImages.remove(asset)
                      : _selectedImages.add(asset);
                }),
                child: Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.asset(
                        asset,
                        width: 72,
                        height: 72,
                        fit: BoxFit.cover,
                      ),
                    ),
                    if (isSelected)
                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            color: AppColors.accentOrangeDark.withValues(
                              alpha: 0.5,
                            ),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(
                            Icons.check_circle,
                            color: AppColors.textWhite,
                          ),
                        ),
                      ),
                  ],
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 28),
          ElevatedButton(
            onPressed: _save,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.background,
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            child: Text(
              _isEditing ? 'Salvar alterações' : 'Criar evento',
              style: const TextStyle(color: AppColors.textWhite),
            ),
          ),
        ],
      ),
    );
  }
}

class _FormField extends StatelessWidget {
  const _FormField({
    required this.label,
    required this.controller,
    this.maxLines = 1,
  });

  final String label;
  final TextEditingController controller;
  final int maxLines;

  @override
  Widget build(BuildContext context) {
    return SignalBuilder(
      builder: (context) => TextField(
        controller: controller,
        maxLines: maxLines,
        style: TextStyle(color: AppColors.textPrimary),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(color: AppColors.textSecondary),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: AppColors.border),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: AppColors.border),
          ),
        ),
      ),
    );
  }
}
