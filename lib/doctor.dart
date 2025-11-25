import 'package:flutter/material.dart';

class DoctorPage extends StatefulWidget {
  const DoctorPage({super.key});

  @override
  State<DoctorPage> createState() => _DoctorPageState();
}

class _DoctorPageState extends State<DoctorPage> {
  String? selectedTime;
  final TextEditingController notesController = TextEditingController();

  final List<String> availableTimes = [
    "10:00 AM",
    "12:00 PM",
    "03:00 PM",
    "05:00 PM",
  ];

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: color.surface,
      appBar: AppBar(
        backgroundColor: color.primaryContainer,
        title: const Text(
          "Doctor Appointment",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            // Doctor Card
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    // Doctor Image
                    CircleAvatar(
                      radius: 45,
                      backgroundImage: AssetImage("assets/images/p1.jpg"),
                    ),
                    const SizedBox(width: 18),

                    // Doctor Text
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Dr",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: color.onSurface,
                          ),
                        ),
                        Text(
                          "Dermatologist",
                          style: TextStyle(
                            fontSize: 15,
                            color: color.onSurfaceVariant,
                          ),
                        ),
                        Row(
                          children: [
                            Icon(Icons.star, color: color.primary, size: 20),
                            const SizedBox(width: 4),
                            const Text("4.8"),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 25),

            // About Text
            Text(
              "About the doctor",
              style: TextStyle(
                  fontSize: 18, fontWeight: FontWeight.bold, color: color.onSurface),
            ),
            const SizedBox(height: 8),
            Text(
              "Dr. Sarah is a specialist in skin diseases and cosmetic "
                  "treatments with over 10 years of experience.",
              style: TextStyle(fontSize: 15, color: color.onSurfaceVariant),
            ),

            const SizedBox(height: 25),

            // --- Working Hours Section ---
            Text(
              "Working Hours",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: color.onSurface,
              ),
            ),
            const SizedBox(height: 12),

            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: const [
                    ScheduleRow(day: "Monday", time: "10:00 AM - 5:00 PM"),
                    ScheduleRow(day: "Tuesday", time: "10:00 AM - 5:00 PM"),
                    ScheduleRow(day: "Wednesday", time: "10:00 AM - 5:00 PM"),
                    ScheduleRow(day: "Thursday", time: "Closed"),
                    ScheduleRow(day: "Friday", time: "10:00 AM - 3:00 PM"),
                    ScheduleRow(day: "Saturday", time: "11:00 AM - 4:00 PM"),
                    ScheduleRow(day: "Sunday", time: "Closed"),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 25),

            // Time Picker Label
            Text(
              "Choose appointment time",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: color.onSurface,
              ),
            ),
            const SizedBox(height: 8),

            // Dropdown
            DropdownMenu<String>(
              hintText: "Select time",
              width: MediaQuery.of(context).size.width * 0.9,
              dropdownMenuEntries: availableTimes
                  .map((t) => DropdownMenuEntry(value: t, label: t))
                  .toList(),
              onSelected: (value) {
                setState(() {
                  selectedTime = value;
                });
              },
            ),

            const SizedBox(height: 25),

            // Notes Label
            Text(
              "Notes",
              style: TextStyle(
                  fontSize: 18, fontWeight: FontWeight.bold, color: color.onSurface),
            ),
            const SizedBox(height: 8),

            // Notes TextField
            TextField(
              controller: notesController,
              maxLines: 3,
              decoration: InputDecoration(
                labelText: "Enter notes",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 30),

            // Book Button
            FilledButton.icon(
              onPressed: () {
                if (selectedTime == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Please select a time")),
                  );
                  return;
                }

                showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: const Text("Appointment Confirmed"),
                    content: Text(
                      "Your appointment at $selectedTime has been booked.",
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text("OK"),
                      ),
                    ],
                  ),
                );
              },
              icon: const Icon(Icons.check_circle),
              label: const Text("Book Appointment"),
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14),
                textStyle: const TextStyle(fontSize: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ==================== Schedule Row Widget ====================

class ScheduleRow extends StatelessWidget {
  final String day;
  final String time;

  const ScheduleRow({super.key, required this.day, required this.time});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(
            child: Text(
              day,
              style: TextStyle(
                fontSize: 16,
                color: color.onSurface,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Text(
            time,
            style: TextStyle(
              fontSize: 15,
              color: time == "Closed"
                  ? Colors.red
                  : color.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
