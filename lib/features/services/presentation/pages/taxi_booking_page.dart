import 'package:flutter/material.dart';

class TaxiBookingPage extends StatefulWidget {
  const TaxiBookingPage({super.key});

  @override
  State<TaxiBookingPage> createState() => _TaxiBookingPageState();
}

class _TaxiBookingPageState extends State<TaxiBookingPage> {
  int _step = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Taxi Service')),
      body: Stepper(
        currentStep: _step,
        onStepContinue: () {
          if (_step < 2) setState(() => _step += 1);
        },
        onStepCancel: () {
          if (_step > 0) setState(() => _step -= 1);
        },
        controlsBuilder: (context, details) {
          return Padding(
            padding: const EdgeInsets.only(top: 16.0),
            child: Row(
              children: [
                if (_step < 2)
                  ElevatedButton(onPressed: details.onStepContinue, child: Text(_step == 0 ? 'Find Drivers' : 'Confirm Ride')),
                if (_step > 0 && _step < 2)
                  TextButton(onPressed: details.onStepCancel, child: const Text('Back')),
              ],
            ),
          );
        },
        steps: [
          Step(
            title: const Text('Trip Details'),
            content: Column(
              children: [
                TextFormField(initialValue: 'Campus Main Gate', decoration: const InputDecoration(labelText: 'Pickup', prefixIcon: Icon(Icons.my_location))),
                const SizedBox(height: 16),
                TextFormField(decoration: const InputDecoration(labelText: 'Destination', prefixIcon: Icon(Icons.location_on))),
                const SizedBox(height: 16),
                DropdownButtonFormField<int>(
                  value: 1,
                  items: [1, 2, 3, 4].map((e) => DropdownMenuItem(value: e, child: Text('$e Passenger(s)'))).toList(),
                  onChanged: (v) {},
                  decoration: const InputDecoration(labelText: 'Passengers'),
                ),
              ],
            ),
            isActive: _step >= 0,
          ),
          Step(
            title: const Text('Select Driver'),
            content: Column(
              children: [
                _buildDriverCard('Ramesh Kumar', 'Toyota Innova', '4.8', '2 mins'),
                _buildDriverCard('Suresh Singh', 'Maruti Switch', '4.5', '5 mins'),
              ],
            ),
            isActive: _step >= 1,
          ),
          Step(
            title: const Text('Ride Status'),
            content: Column(
              children: [
                const Icon(Icons.local_taxi, size: 80, color: Colors.green),
                const SizedBox(height: 16),
                const Text('Ride Confirmed!', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                const Text('Driver Ramesh is on the way.', style: TextStyle(color: Colors.grey)),
                const SizedBox(height: 24),
                LinearProgressIndicator(value: 0.3, backgroundColor: Colors.grey[200]),
                const SizedBox(height: 8),
                const Text('Arriving in 2 mins'),
                const SizedBox(height: 24),
                OutlinedButton(onPressed: () {}, child: const Text('Cancel Ride')),
              ],
            ),
            isActive: _step >= 2,
          ),
        ],
      ),
    );
  }

  Widget _buildDriverCard(String name, String car, String rating, String eta) {
    return Card(
      child: RadioListTile(
        value: name,
        groupValue: 'Ramesh Kumar', // Dummy selection
        onChanged: (v) {},
        title: Text(name),
        subtitle: Text('$car • $eta away'),
        secondary: Row(mainAxisSize: MainAxisSize.min, children: [const Icon(Icons.star, size: 16, color: Colors.amber), Text(rating)]),
      ),
    );
  }
}
