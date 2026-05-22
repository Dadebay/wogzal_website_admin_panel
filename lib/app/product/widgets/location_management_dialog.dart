import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sanly_sahypa/app/product/init/packages.dart';
import 'package:hugeicons/hugeicons.dart';

class LocationManagementDialog extends StatefulWidget {
  final List<String> locations;
  final Function(String) onAdd;
  final Function(String)? onDelete;
  final bool canDelete;

  const LocationManagementDialog({
    super.key,
    required this.locations,
    required this.onAdd,
    this.onDelete,
    this.canDelete = false,
  });

  @override
  State<LocationManagementDialog> createState() => _LocationManagementDialogState();
}

class _LocationManagementDialogState extends State<LocationManagementDialog> {
  final TextEditingController _controller = TextEditingController();
  bool _isAdding = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Container(
        width: 500,
        constraints: const BoxConstraints(maxHeight: 600),
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: ColorConstants.kPrimaryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    HugeIcons.strokeRoundedLocation01,
                    color: ColorConstants.kPrimaryColor,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Lokasyon Yönetimi',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.grey.shade800,
                        ),
                      ),
                      Text(
                        '${widget.locations.length} lokasyon mevcut',
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () => Get.back(),
                  icon: Icon(HugeIcons.strokeRoundedCancel01, color: Colors.grey.shade600),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Add Location Section
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Yeni Lokasyon Ekle',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey.shade700,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _controller,
                          decoration: InputDecoration(
                            hintText: 'Örn: Asgabat ahal 3',
                            prefixIcon: Icon(HugeIcons.strokeRoundedLocation01, size: 20, color: Colors.grey.shade600),
                            filled: true,
                            fillColor: Colors.white,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(color: Colors.grey.shade300),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(color: Colors.grey.shade300),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(color: ColorConstants.kPrimaryColor2, width: 2),
                            ),
                            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                          ),
                          onSubmitted: (_) => _addLocation(),
                        ),
                      ),
                      const SizedBox(width: 12),
                      ElevatedButton.icon(
                        onPressed: _isAdding ? null : _addLocation,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: ColorConstants.kPrimaryColor2,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        icon: _isAdding
                            ? const SizedBox(
                                width: 16,
                                height: 16,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : const Icon(HugeIcons.strokeRoundedAddCircle, color: Colors.white, size: 20),
                        label: Text(_isAdding ? 'Ekleniyor...' : 'Ekle'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Locations List
            Text(
              'Mevcut Lokasyonlar',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.grey.shade700,
              ),
            ),
            const SizedBox(height: 12),

            Flexible(
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade200),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: widget.locations.isEmpty
                    ? Center(
                        child: Padding(
                          padding: const EdgeInsets.all(32),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(HugeIcons.strokeRoundedLocationOffline01, size: 48, color: Colors.grey.shade400),
                              const SizedBox(height: 12),
                              Text(
                                'Henüz lokasyon eklenmemiş',
                                style: TextStyle(color: Colors.grey.shade600),
                              ),
                            ],
                          ),
                        ),
                      )
                    : ListView.separated(
                        shrinkWrap: true,
                        itemCount: widget.locations.length,
                        separatorBuilder: (_, __) => Divider(height: 1, color: Colors.grey.shade200),
                        itemBuilder: (context, index) {
                          final location = widget.locations[index];
                          return ListTile(
                            leading: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: ColorConstants.kPrimaryColor.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Icon(
                                HugeIcons.strokeRoundedLocation03,
                                color: ColorConstants.kPrimaryColor,
                                size: 20,
                              ),
                            ),
                            title: Text(
                              location,
                              style: const TextStyle(
                                fontWeight: FontWeight.w500,
                                fontSize: 14,
                              ),
                            ),
                            trailing: widget.canDelete && widget.onDelete != null
                                ? IconButton(
                                    icon: Icon(HugeIcons.strokeRoundedDelete02, color: Colors.red.shade400, size: 20),
                                    onPressed: () => _confirmDelete(location),
                                    tooltip: 'Lokasyonu Sil',
                                  )
                                : null,
                          );
                        },
                      ),
              ),
            ),
            const SizedBox(height: 20),

            // Close Button
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () => Get.back(),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  side: BorderSide(color: Colors.grey.shade300),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Text(
                  'Kapat',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey.shade700,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _addLocation() async {
    final name = _controller.text.trim();
    if (name.isEmpty) {
      Get.snackbar(
        'Uyarı',
        'Lütfen lokasyon adı girin',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.orange.shade100,
      );
      return;
    }

    if (widget.locations.contains(name)) {
      Get.snackbar(
        'Uyarı',
        'Bu lokasyon zaten mevcut',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.orange.shade100,
      );
      return;
    }

    setState(() => _isAdding = true);
    try {
      await widget.onAdd(name);
      _controller.clear();
      Get.snackbar(
        'Başarılı',
        'Lokasyon eklendi',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green.shade100,
      );
    } catch (e) {
      Get.snackbar(
        'Hata',
        'Lokasyon eklenemedi: $e',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade100,
      );
    } finally {
      setState(() => _isAdding = false);
    }
  }

  Future<void> _confirmDelete(String location) async {
    final confirmed = await Get.dialog<bool>(
      AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            Icon(HugeIcons.strokeRoundedAlert02, color: Colors.orange.shade700),
            const SizedBox(width: 12),
            const Text('Lokasyonu Sil'),
          ],
        ),
        content: Text(
          'Bu lokasyonu silmek istediğinizden emin misiniz?\n\n"$location"\n\nBu işlem geri alınamaz.',
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(result: false),
            child: const Text('İptal'),
          ),
          ElevatedButton(
            onPressed: () => Get.back(result: true),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red.shade600,
              foregroundColor: Colors.white,
            ),
            child: const Text('Sil'),
          ),
        ],
      ),
    );

    if (confirmed == true && widget.onDelete != null) {
      try {
        await widget.onDelete!(location);
        Get.snackbar(
          'Başarılı',
          'Lokasyon silindi',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green.shade100,
        );
      } catch (e) {
        Get.snackbar(
          'Hata',
          'Lokasyon silinemedi: $e',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red.shade100,
        );
      }
    }
  }
}

// Helper function to show the dialog
Future<void> showLocationManagementDialog({
  required List<String> locations,
  required Function(String) onAdd,
  Function(String)? onDelete,
  bool canDelete = false,
}) async {
  await Get.dialog(
    LocationManagementDialog(
      locations: locations,
      onAdd: onAdd,
      onDelete: onDelete,
      canDelete: canDelete,
    ),
    barrierDismissible: true,
  );
}
