import 'package:flutter/material.dart';
import 'package:line_icons/line_icons.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';
import 'package:get/get.dart';
import '../../services/booking_service.dart';
import '../../services/location_service.dart';

class SchedulePickupScreen extends StatefulWidget {
  const SchedulePickupScreen({super.key});

  @override
  State<SchedulePickupScreen> createState() => _SchedulePickupScreenState();
}

class _SchedulePickupScreenState extends State<SchedulePickupScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _addressController = TextEditingController();
  final List<String> _wasteTypes = ['Plastic', 'Paper', 'Glass', 'Metal', 'Mixed Electronic'];

  String? _selectedWasteType;
  DateTime? _selectedDate;
  bool _isLoading = false;
  bool _isBooked = false;
  bool _isLocating = true;

  @override
  void initState() {
    super.initState();
    _initLocation();
  }

  Future<void> _initLocation() async {
    var data = await LocationService().getCurrentLocation();
    if (mounted) {
      setState(() {
        if (data.isNotEmpty) {
          _addressController.text = "${data['city'] ?? ''}, ${data['country'] ?? ''}";
        }
        _isLocating = false;
      });
    }
  }

  Future<void> _pickDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().add(const Duration(days: 1)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 30)),
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(primary: Color(0xFF1B5E20))),
        child: child!,
      ),
    );
    if (picked != null) setState(() => _selectedDate = picked);
  }

  Future<void> _submitBooking() async {
    if (_formKey.currentState!.validate() && _selectedDate != null && _selectedWasteType != null) {
      setState(() => _isLoading = true);

      bool success = await BookingService().schedulePickup(
          _addressController.text, _selectedWasteType!, _selectedDate!);

      if (mounted) {
        setState(() => _isLoading = false);
        if (success) {
          setState(() => _isBooked = true);
        } else {
          Get.snackbar('Error', 'Booking failed, please try again.',
              backgroundColor: Colors.red, colorText: Colors.white);
        }
      }
    } else if (_selectedWasteType == null) {
      Get.snackbar('Alert', 'Please select waste type');
    } else if (_selectedDate == null) {
      Get.snackbar('Alert', 'Please select a pickup date');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Schedule Pickup'),
        backgroundColor: const Color(0xFF1B5E20),
        foregroundColor: Colors.white,
      ),
      body: _isLocating
          ? const Center(child: CircularProgressIndicator(color: Color(0xFF1B5E20)))
          : _isBooked
          ? _buildSuccessScreen()
          : _buildBookingForm(),
    );
  }

  Widget _buildBookingForm() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20.0),
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            TextFormField(
              controller: _addressController,
              decoration: const InputDecoration(
                  labelText: 'Pickup Address',
                  prefixIcon: Icon(LineIcons.mapMarker)),
              validator: (v) => v!.isEmpty ? 'Enter address' : null,
            ),
            const SizedBox(height: 20),
            DropdownButtonFormField<String>(
              decoration: const InputDecoration(
                  labelText: 'Waste Type', prefixIcon: Icon(LineIcons.trash)),
              items: _wasteTypes.map((t) => DropdownMenuItem(value: t, child: Text(t))).toList(),
              onChanged: (v) => setState(() => _selectedWasteType = v),
              validator: (v) => v == null ? 'Required' : null,
            ),
            const SizedBox(height: 20),
            ListTile(
              title: Text(_selectedDate == null
                  ? 'Select Date'
                  : DateFormat('yyyy-MM-dd').format(_selectedDate!)),
              leading: const Icon(LineIcons.calendar),
              onTap: _pickDate,
              tileColor: Colors.grey[100],
            ),
            const SizedBox(height: 40),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF1B5E20)),
                onPressed: _isLoading ? null : _submitBooking,
                child: _isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text('Confirm Pickup', style: TextStyle(color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSuccessScreen() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Lottie.network(
            'https://assets10.lottiefiles.com/packages/lf20_stt0xcqf.json',
            repeat: false),
        const Text("Booking Confirmed!",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 20),
        ElevatedButton(
            onPressed: () => Get.back(), child: const Text("Back to Home")),
      ],
    );
  }
}