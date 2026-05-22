import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sanly_sahypa/app/product/init/packages.dart';
import 'package:hugeicons/hugeicons.dart';

class DriverManagementDialog extends StatefulWidget {
  final RxList<Map<String, dynamic>> drivers;
  final Function(String name, String? phone, String? vehicleNumber) onAdd;
  final Function(String)? onDelete;
  final bool canDelete;

  const DriverManagementDialog({
    super.key,
    required this.drivers,
    required this.onAdd,
    this.onDelete,
    this.canDelete = false,
  });

  @override
  State<DriverManagementDialog> createState() => _DriverManagementDialogState();
}

class _DriverManagementDialogState extends State<DriverManagementDialog> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _vehicleController = TextEditingController();
  final FocusNode _phoneFocusNode = FocusNode();
  final FocusNode _vehicleFocusNode = FocusNode();
  bool _isAdding = false;

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _vehicleController.dispose();
    _phoneFocusNode.dispose();
    _vehicleFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Container(
        width: 600,
        constraints: const BoxConstraints(maxHeight: 650),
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
                    HugeIcons.strokeRoundedUserCircle,
                    color: ColorConstants.kPrimaryColor,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Obx(() => Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Şoför ve Araç Yönetimi',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.grey.shade800,
                            ),
                          ),
                          Text(
                            '${widget.drivers.length} şoför mevcut',
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ],
                      )),
                ),
                IconButton(
                  onPressed: () => Get.back(),
                  icon: Icon(HugeIcons.strokeRoundedCancel01, color: Colors.grey.shade600),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Add Driver Section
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
                    'Yeni Şoför Ekle',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey.shade700,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      TextField(
                        controller: _nameController,
                        decoration: InputDecoration(
                          hintText: 'Şoför Adı',
                          prefixIcon: Icon(HugeIcons.strokeRoundedUserCircle, size: 20, color: Colors.grey.shade600),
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
                        onSubmitted: (_) => _phoneFocusNode.requestFocus(),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                            decoration: BoxDecoration(
                              color: ColorConstants.kPrimaryColor.withOpacity(0.1),
                              border: Border.all(color: Colors.grey.shade300),
                              borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(10),
                                bottomLeft: Radius.circular(10),
                              ),
                            ),
                            child: Row(
                              children: [
                                Icon(HugeIcons.strokeRoundedCall, size: 20, color: ColorConstants.kPrimaryColor),
                                const SizedBox(width: 4),
                                Text(
                                  '+993',
                                  style: TextStyle(
                                    color: ColorConstants.kPrimaryColor,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            child: TextField(
                              controller: _phoneController,
                              focusNode: _phoneFocusNode,
                              keyboardType: TextInputType.phone,
                              decoration: InputDecoration(
                                hintText: '62990344',
                                filled: true,
                                fillColor: Colors.white,
                                border: OutlineInputBorder(
                                  borderRadius: const BorderRadius.only(
                                    topRight: Radius.circular(10),
                                    bottomRight: Radius.circular(10),
                                  ),
                                  borderSide: BorderSide(color: Colors.grey.shade300),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: const BorderRadius.only(
                                    topRight: Radius.circular(10),
                                    bottomRight: Radius.circular(10),
                                  ),
                                  borderSide: BorderSide(color: Colors.grey.shade300),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: const BorderRadius.only(
                                    topRight: Radius.circular(10),
                                    bottomRight: Radius.circular(10),
                                  ),
                                  borderSide: BorderSide(color: ColorConstants.kPrimaryColor2, width: 2),
                                ),
                                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                              ),
                              onSubmitted: (_) => _vehicleFocusNode.requestFocus(),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: _vehicleController,
                              focusNode: _vehicleFocusNode,
                              textCapitalization: TextCapitalization.characters,
                              decoration: InputDecoration(
                                hintText: 'AH 1056BN',
                                prefixIcon: Icon(HugeIcons.strokeRoundedTruck, size: 20, color: Colors.grey.shade600),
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
                              onSubmitted: (_) => _addDriver(),
                            ),
                          ),
                          const SizedBox(width: 12),
                          ElevatedButton.icon(
                            onPressed: _isAdding ? null : _addDriver,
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
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Drivers List
            Text(
              'Mevcut Şoförler',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.grey.shade700,
              ),
            ),
            const SizedBox(height: 12),

            Flexible(
              child: Obx(() => Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade200),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: widget.drivers.isEmpty
                        ? Center(
                            child: Padding(
                              padding: const EdgeInsets.all(32),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(HugeIcons.strokeRoundedUserRemove02, size: 48, color: Colors.grey.shade400),
                                  const SizedBox(height: 12),
                                  Text(
                                    'Henüz şoför eklenmemiş',
                                    style: TextStyle(color: Colors.grey.shade600),
                                  ),
                                ],
                              ),
                            ),
                          )
                        : ListView.separated(
                            shrinkWrap: true,
                            itemCount: widget.drivers.length,
                            separatorBuilder: (_, __) => Divider(height: 1, color: Colors.grey.shade200),
                            itemBuilder: (context, index) {
                              final driver = widget.drivers[index];
                              final name = driver['name']?.toString() ?? '';
                              final phone = driver['phone']?.toString();
                              final vehicle = driver['vehicle_number']?.toString();

                              return ListTile(
                                leading: Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: ColorConstants.kPrimaryColor.withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Icon(
                                    HugeIcons.strokeRoundedUserCircle,
                                    color: ColorConstants.kPrimaryColor,
                                    size: 20,
                                  ),
                                ),
                                title: Text(
                                  name,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 14,
                                  ),
                                ),
                                subtitle: (phone != null && phone.isNotEmpty) || (vehicle != null && vehicle.isNotEmpty)
                                    ? Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          if (phone != null && phone.isNotEmpty)
                                            Row(
                                              children: [
                                                Icon(HugeIcons.strokeRoundedCall, size: 12, color: Colors.grey.shade600),
                                                const SizedBox(width: 4),
                                                Text(
                                                  phone,
                                                  style: TextStyle(
                                                    fontSize: 12,
                                                    color: Colors.grey.shade600,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          if (vehicle != null && vehicle.isNotEmpty)
                                            Row(
                                              children: [
                                                Icon(HugeIcons.strokeRoundedTruck, size: 12, color: Colors.grey.shade600),
                                                const SizedBox(width: 4),
                                                Text(
                                                  vehicle,
                                                  style: TextStyle(
                                                    fontSize: 12,
                                                    color: Colors.grey.shade600,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                              ],
                                            ),
                                        ],
                                      )
                                    : null,
                                trailing: widget.canDelete && widget.onDelete != null
                                    ? IconButton(
                                        icon: Icon(HugeIcons.strokeRoundedDelete02, color: Colors.red.shade400, size: 20),
                                        onPressed: () => _confirmDelete(name),
                                        tooltip: 'Şoförü Sil',
                                      )
                                    : null,
                              );
                            },
                          ),
                  )),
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

  Future<void> _addDriver() async {
    final name = _nameController.text.trim();
    final phone = _phoneController.text.trim();
    final vehicle = _vehicleController.text.trim();

    if (name.isEmpty) {
      Get.snackbar(
        'Uyarı',
        'Lütfen şoför adı girin',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.orange.shade100,
      );
      return;
    }

    if (widget.drivers.any((d) => d['name'] == name)) {
      Get.snackbar(
        'Uyarı',
        'Bu şoför zaten mevcut',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.orange.shade100,
      );
      return;
    }

    setState(() => _isAdding = true);
    try {
      // Add +993 prefix if phone is provided
      final fullPhone = phone.isNotEmpty ? '+993$phone' : null;
      final vehicleNumber = vehicle.isNotEmpty ? vehicle.toUpperCase() : null;
      await widget.onAdd(name, fullPhone, vehicleNumber);
      _nameController.clear();
      _phoneController.clear();
      _vehicleController.clear();
      Get.snackbar(
        'Başarılı',
        'Şoför eklendi',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green.shade100,
      );
    } catch (e) {
      Get.snackbar(
        'Hata',
        'Şoför eklenemedi: $e',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade100,
      );
    } finally {
      setState(() => _isAdding = false);
    }
  }

  Future<void> _confirmDelete(String name) async {
    final confirmed = await Get.dialog<bool>(
      AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            Icon(HugeIcons.strokeRoundedAlert02, color: Colors.orange.shade700),
            const SizedBox(width: 12),
            const Text('Şoförü Sil'),
          ],
        ),
        content: Text(
          'Bu şoförü silmek istediğinizden emin misiniz?\n\n"$name"\n\nAktif kayıtlar varsa silinemez.',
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
        await widget.onDelete!(name);
        Get.snackbar(
          'Başarılı',
          'Şoför silindi',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green.shade100,
        );
      } catch (e) {
        Get.snackbar(
          'Hata',
          'Şoför silinemedi: $e',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red.shade100,
        );
      }
    }
  }
}

// Helper function to show the dialog
Future<void> showDriverManagementDialog({
  required RxList<Map<String, dynamic>> drivers,
  required Function(String name, String? phone, String? vehicleNumber) onAdd,
  Function(String)? onDelete,
  bool canDelete = false,
}) async {
  await Get.dialog(
    DriverManagementDialog(
      drivers: drivers,
      onAdd: onAdd,
      onDelete: onDelete,
      canDelete: canDelete,
    ),
    barrierDismissible: true,
  );
}
