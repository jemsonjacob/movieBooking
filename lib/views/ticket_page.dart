import 'package:flutter/material.dart';

class TicketPage extends StatefulWidget {
  const TicketPage({super.key});

  @override
  State<TicketPage> createState() => _TicketPageState();
}

class _TicketPageState extends State<TicketPage> {
  final int seatPrice = 240;

  // Seats which are already booked
  final Set<String> bookedSeats = {
    'B3',
    'B4',
    'B5',
    'B6',
    'E3',
    'E4',
    'E5',
    'E6',
  };

  // Wheelchair seats
  final Set<String> wheelchairSeats = {'H1', 'H2', 'H7', 'H8'};

  // User selected seats
  final Set<String> selectedSeats = {'D4', 'D5'};

  final List<String> rows = ['A', 'B', 'C', 'D', 'E', 'F', 'G', 'H'];

  void toggleSeat(String seat) {
    if (bookedSeats.contains(seat) || wheelchairSeats.contains(seat)) {
      return;
    }

    setState(() {
      if (selectedSeats.contains(seat)) {
        selectedSeats.remove(seat);
      } else {
        selectedSeats.add(seat);
      }
    });
  }

  Color getSeatColor(String seat) {
    if (bookedSeats.contains(seat)) {
      return Colors.red.shade400;
    }

    if (selectedSeats.contains(seat)) {
      return Colors.green;
    }

    return Colors.white;
  }

  int get totalAmount => selectedSeats.length * seatPrice;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF080B10),
      body: SafeArea(
        child: Column(
          children: [
            // App bar
            // Container(
            //   height: 80,
            //   color: const Color(0xFF312783),
            //   padding: const EdgeInsets.symmetric(horizontal: 16),
            //   child: Row(
            //     children: [
            //       const Icon(Icons.arrow_back, color: Colors.white, size: 30),
            //       const SizedBox(width: 25),
            //       const Expanded(
            //         child: Text(
            //           'Select Seats',
            //           style: TextStyle(
            //             color: Colors.white,
            //             fontSize: 23,
            //             fontWeight: FontWeight.w600,
            //           ),
            //         ),
            //       ),
            //       IconButton(
            //         onPressed: () {},
            //         icon: const Icon(
            //           Icons.calendar_month_outlined,
            //           color: Colors.white,
            //         ),
            //       ),
            //     ],
            //   ),
            // ),

            // // Movie information
            // Padding(
            //   padding: const EdgeInsets.all(16),
            //   child: Row(
            //     children: [
            //       Container(
            //         width: 75,
            //         height: 100,
            //         decoration: BoxDecoration(
            //           borderRadius: BorderRadius.circular(8),
            //           image: const DecorationImage(
            //             image: NetworkImage(
            //               'https://image.tmdb.org/t/p/w500/'
            //               'or06FN3Dka5tukK1e9sl16pB3iy.jpg',
            //             ),
            //             fit: BoxFit.cover,
            //           ),
            //         ),
            //       ),

            //       const SizedBox(width: 15),

            //       const Column(
            //         crossAxisAlignment: CrossAxisAlignment.start,
            //         children: [
            //           Text(
            //             'Avengers: Endgame',
            //             style: TextStyle(
            //               color: Colors.white,
            //               fontSize: 18,
            //               fontWeight: FontWeight.bold,
            //             ),
            //           ),
            //           SizedBox(height: 10),
            //           Text(
            //             'Fri, 24 May 2024 • 7:30 PM',
            //             style: TextStyle(color: Colors.white70, fontSize: 14),
            //           ),
            //           SizedBox(height: 8),
            //           Text(
            //             'PVR: Orion Mall, Bangalore',
            //             style: TextStyle(color: Colors.white70, fontSize: 14),
            //           ),
            //         ],
            //       ),
            //     ],
            //   ),
            // ),

            // // Legend
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _legend(color: Colors.white, text: 'Available'),
                  _legend(color: Colors.green, text: 'Selected'),
                  _legend(color: Colors.red.shade400, text: 'Booked'),
                ],
              ),
            ),

            const SizedBox(height: 15),

            const Text(
              'SCREEN THIS WAY',
              style: TextStyle(
                color: Colors.white70,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),

            // Screen
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 10),
              child: ClipPath(
                clipper: ScreenClipper(),
                child: Container(height: 15, color: Colors.white),
              ),
            ),

            // Seats
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                itemCount: rows.length,
                itemBuilder: (context, rowIndex) {
                  final row = rows[rowIndex];

                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Row(
                      children: [
                        SizedBox(
                          width: 30,
                          child: Text(
                            row,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                            ),
                          ),
                        ),

                        Expanded(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: List.generate(8, (seatIndex) {
                              final seat = '$row${seatIndex + 1}';

                              return _seat(
                                seat,
                                wheelchairSeats.contains(seat),
                              );
                            }),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            // Bottom summary
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF151A20),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Selected Seats',
                        style: TextStyle(color: Colors.white70, fontSize: 14),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        selectedSeats.isEmpty
                            ? 'None'
                            : selectedSeats.join(', '),
                        style: const TextStyle(
                          color: Colors.green,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      const Text(
                        'Total Amount',
                        style: TextStyle(color: Colors.white70, fontSize: 14),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        '₹$totalAmount.00',
                        style: const TextStyle(
                          color: Colors.green,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Confirm button
            Padding(
              padding: const EdgeInsets.all(16),
              child: SizedBox(
                width: double.infinity,
                height: 58,
                child: ElevatedButton(
                  onPressed: selectedSeats.isEmpty
                      ? null
                      : () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                'Booking confirmed for '
                                '${selectedSeats.join(', ')}',
                              ),
                            ),
                          );
                        },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF3B2ACB),
                    disabledBackgroundColor: Colors.grey.shade800,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Confirm Booking',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _seat(String seat, bool wheelchair) {
    return GestureDetector(
      onTap: () => toggleSeat(seat),
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: wheelchair ? Colors.white : getSeatColor(seat),
          borderRadius: BorderRadius.circular(5),
        ),
        child: wheelchair
            ? const Icon(Icons.accessible, color: Colors.black, size: 20)
            : null,
      ),
    );
  }

  Widget _legend({required Color color, required String text}) {
    return Row(
      children: [
        Container(
          width: 25,
          height: 25,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        const SizedBox(width: 7),
        Text(text, style: const TextStyle(color: Colors.white, fontSize: 13)),
      ],
    );
  }
}

class ScreenClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();

    path.moveTo(0, size.height);

    path.quadraticBezierTo(
      size.width / 2,
      -size.height * 2,
      size.width,
      size.height,
    );

    path.lineTo(size.width, size.height + 5);
    path.lineTo(0, size.height + 5);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) {
    return false;
  }
}
