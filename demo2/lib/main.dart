// import 'package:flutter/material.dart';
//
//
// void main() => runApp(MaterialApp(home: TimeSlotScreen()));
// // Data Models
// class Doctor {
//   final String name;
//   final String experience;
//   final String specialization;
//   final String clinic;
//   final double fee;
//
//   Doctor({
//     required this.name,
//     required this.experience,
//     required this.specialization,
//     required this.clinic,
//     required this.fee,
//   });
// }
//
// class DateSlot {
//   final String day;
//   final String date;
//   final String month;
//   bool isSelected;
//
//   DateSlot({
//     required this.day,
//     required this.date,
//     required this.month,
//     this.isSelected = false,
//   });
// }
//
// class TimeSlot {
//   final String time;
//   bool isAvailable;
//
//   TimeSlot({
//     required this.time,
//     this.isAvailable = true,
//   });
// }
//
// // Main Screen
// class TimeSlotScreen extends StatefulWidget {
//   @override
//   _TimeSlotScreenState createState() => _TimeSlotScreenState();
// }
//
// class _TimeSlotScreenState extends State<TimeSlotScreen> {
//   late Doctor selectedDoctor;
//   List<DateSlot> dates = [];
//   List<TimeSlot> eveningSlots = [];
//   int? selectedDateIndex;
//   int? selectedTimeIndex;
//
//   @override
//   void initState() {
//     super.initState();
//     _loadMockData();
//   }
//
//   void _loadMockData() {
//     selectedDoctor = Doctor(
//       name: "Dr. Mijanur Rahaman Mondal",
//       experience: "3 YEARS",
//       specialization: "General Practitioner",
//       clinic: "Dr Utsa Basu Clinic",
//       fee: 500,
//     );
//
//     dates = [
//       DateSlot(day: "TUE", date: "18", month: "FEB"),
//       DateSlot(day: "WED", date: "19", month: "FEB"),
//       DateSlot(day: "THU", date: "20", month: "FEB"),
//       DateSlot(day: "FRI", date: "21", month: "FEB"),
//       DateSlot(day: "SAT", date: "22", month: "FEB"),
//       DateSlot(day: "SUN", date: "23", month: "FEB"),
//     ];
//
//     eveningSlots = [
//       TimeSlot(time: "09:20 PM"),
//       TimeSlot(time: "09:35 PM"),
//       TimeSlot(time: "09:50 PM"),
//       TimeSlot(time: "09:25 PM"),
//       TimeSlot(time: "09:40 PM"),
//       TimeSlot(time: "09:55 PM"),
//       TimeSlot(time: "09:30 PM"),
//       TimeSlot(time: "09:45 PM"),
//     ];
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Select Time Slot")),
//       body: SingleChildScrollView(
//         padding: EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             _buildDoctorInfo(),
//             SizedBox(height: 24),
//             _buildDateSelector(),
//             SizedBox(height: 24),
//             _buildTimeGrid(),
//             SizedBox(height: 24),
//             _buildContinueButton(),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildDoctorInfo() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           "Book Digital Consult",
//           style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//         ),
//         SizedBox(height: 8),
//         Text(
//           selectedDoctor.name,
//           style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
//         ),
//         SizedBox(height: 4),
//         Text(
//           "${selectedDoctor.experience} • ${selectedDoctor.specialization}",
//           style: TextStyle(color: Colors.grey[600]),
//         ),
//         Text(
//           selectedDoctor.clinic,
//           style: TextStyle(color: Colors.grey[600]),
//         ),
//         SizedBox(height: 8),
//         Text(
//           "\$${selectedDoctor.fee.toStringAsFixed(0)}",
//           style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.blue),
//         ),
//       ],
//     );
//   }
//
//   Widget _buildDateSelector() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//             "SELECT DATE",
//             style: TextStyle(fontWeight: FontWeight.bold)
//         ),
//         SizedBox(height: 8),
//         SizedBox(
//           height: 80,
//           child: ListView.builder(
//             scrollDirection: Axis.horizontal,
//             itemCount: dates.length,
//             itemBuilder: (context, index) {
//               return GestureDetector(
//                 onTap: () {
//                   setState(() {
//                     dates.forEach((date) => date.isSelected = false);
//                     dates[index].isSelected = true;
//                     selectedDateIndex = index;
//                   });
//                 },
//                 child: Container(
//                   width: 60,
//                   margin: EdgeInsets.only(right: 8),
//                   decoration: BoxDecoration(
//                     color: dates[index].isSelected ? Colors.blue[50] : null,
//                     border: Border.all(
//                       color: dates[index].isSelected ? Colors.blue : Colors.grey,
//                     ),
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                   child: Column(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Text(
//                         dates[index].day,
//                         style: TextStyle(
//                           fontWeight: FontWeight.bold,
//                           color: dates[index].isSelected ? Colors.blue : Colors.black,
//                         ),
//                       ),
//                       Text(
//                         dates[index].date,
//                         style: TextStyle(
//                           fontSize: 18,
//                           fontWeight: FontWeight.bold,
//                           color: dates[index].isSelected ? Colors.blue : Colors.black,
//                         ),
//                       ),
//                       Text(
//                         dates[index].month,
//                         style: TextStyle(
//                           color: dates[index].isSelected ? Colors.blue : Colors.grey,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               );
//             },
//           ),
//         ),
//       ],
//     );
//   }
//
//   Widget _buildTimeGrid() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Row(
//           children: [
//             Icon(Icons.star, color: Colors.amber),
//             SizedBox(width: 4),
//             Text(
//               "Evening",
//               style: TextStyle(fontWeight: FontWeight.bold),
//             ),
//           ],
//         ),
//         SizedBox(height: 12),
//         GridView.builder(
//           shrinkWrap: true,
//           physics: NeverScrollableScrollPhysics(),
//           gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//             crossAxisCount: 3,
//             crossAxisSpacing: 8,
//             mainAxisSpacing: 8,
//             childAspectRatio: 2,
//           ),
//           itemCount: eveningSlots.length,
//           itemBuilder: (context, index) {
//             return GestureDetector(
//               onTap: () {
//                 setState(() {
//                   selectedTimeIndex = index;
//                 });
//               },
//               child: Container(
//                 decoration: BoxDecoration(
//                   color: selectedTimeIndex == index ? Colors.blue : Colors.grey[200],
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//                 alignment: Alignment.center,
//                 child: Text(
//                   eveningSlots[index].time,
//                   style: TextStyle(
//                     color: selectedTimeIndex == index ? Colors.white : Colors.black,
//                     fontWeight: FontWeight.w500,
//                   ),
//                 ),
//               ),
//             );
//           },
//         ),
//       ],
//     );
//   }
//
//   Widget _buildContinueButton() {
//     return SizedBox(
//         width: double.infinity,
//         child: ElevatedButton(
//           onPressed: () {
//             // Handle continue booking
//           },
//           child: Text("Continue Booking"),
//
//         style: ElevatedButton.styleFrom(
//         padding: EdgeInsets.symmetric(vertical: 16),
//     shape: RoundedRectangleBorder(
//     borderRadius: BorderRadius.circular(8)),
//     ))
//     );
//   }
// }

//
// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart'; // For formatting dates
//
// void main() {
//   runApp(MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: DateScreen(),
//     );
//   }
// }
//
// class DateScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     DateTime now = DateTime.now(); // Get current date
//     DateTime nextDay = now.add(Duration(days: 1)); // Add one day
//
//     String formattedNow = DateFormat('yyyy-MM-dd').format(now); // Format current date
//     String formattedNextDay = DateFormat('yyyy-MM-dd').format(nextDay); // Format next day's date
//
//     return Scaffold(
//       appBar: AppBar(title: Text('Date Display')),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Text('Current Date: $formattedNow', style: TextStyle(fontSize: 20)),
//             SizedBox(height: 10),
//             Text('Next Day: $formattedNextDay', style: TextStyle(fontSize: 20)),
//           ],
//         ),
//       ),
//     );
//   }
// }

//
// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart'; // For date formatting
//
// void main() {
//   runApp(MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: DateScreen(),
//     );
//   }
// }
//
// class DateScreen extends StatefulWidget {
//   @override
//   _DateScreenState createState() => _DateScreenState();
// }
//
// class _DateScreenState extends State<DateScreen> {
//   DateTime now = DateTime.now(); // Get current date
//   int selectedDateIndex = -1; // Initially no date is selected
//
//   List<Map<String, String>> getNext17Days() {
//     return List.generate(17, (index) {
//       DateTime nextDay = now.add(Duration(days: index + 1));
//       return {
//         'date': DateFormat('MM dd').format(nextDay),
//         'year':DateFormat('yyyy').format(nextDay),
//         'day': DateFormat('EEEE').format(nextDay), // Get full day name
//       };
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     List<Map<String, String>> next17Days = getNext17Days();
//
//     return Scaffold(
//       appBar: AppBar(title: Text('Select a Date')),
//       body: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           SingleChildScrollView(
//             scrollDirection: Axis.horizontal,
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: List.generate(
//                 next17Days.length,
//                     (index) => GestureDetector(
//                   onTap: () {
//                     setState(() {
//                       selectedDateIndex = index; // Update selected date index
//                     });
//                   },
//                   child: Container(
//                     height: 70,
//                     width: 120,
//                     margin: const EdgeInsets.symmetric(horizontal: 5),
//                     padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//                     decoration: BoxDecoration(
//                       color: selectedDateIndex == index
//                           ? Color(0xff1f8acc)
//                           : Colors.transparent,
//                       border: Border.all(
//                         color: Color(0xff1f8acc),
//                         width: 1.5,
//                       ),
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Text(
//                           next17Days[index]['day']!, // Show day name
//                           style: TextStyle(
//                             color: selectedDateIndex == index
//                                 ? Colors.white
//                                 : Color(0xff1f8acc),
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                         SizedBox(height: 5),
//                         Text(
//                           next17Days[index]['date']!, // Show date
//                           style: TextStyle(
//                             color: selectedDateIndex == index
//                                 ? Colors.white
//                                 : Color(0xff1f8acc),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ),
//           SizedBox(height: 20),
//           if (selectedDateIndex != -1) // Show selected date below
//             Text(
//               'Selected Date: ${next17Days[selectedDateIndex]['day']} - ${next17Days[selectedDateIndex]['date']}',
//               style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//             ),
//         ],
//       ),
//     );
//   }
// }

//
// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
//
// void main() {
//   runApp(MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: TimeSelectionScreen(),
//     );
//   }
// }
//
// class TimeSelectionScreen extends StatefulWidget {
//   @override
//   _TimeSelectionScreenState createState() => _TimeSelectionScreenState();
// }
//
// class _TimeSelectionScreenState extends State<TimeSelectionScreen> {
//   int selectedTimeIndex = -1;
//   String selectedTime = "";
//
//   List<String> getWorkingHours() {
//     List<String> workingHours = [];
//     for (int hour = 5; hour <= 22; hour++) { // 5 AM to 10 PM
//       DateTime time = DateTime(2025, 1, 1, hour, 0); // Example date with hour
//       workingHours.add(DateFormat('h:mm a').format(time)); // Convert to 12-hour format
//     }
//     return workingHours;
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     List<String> workingHours = getWorkingHours();
//     return Scaffold(
//       appBar: AppBar(title: Text('Select Time')),
//       body: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Text('Select a Time', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//           SingleChildScrollView(
//             scrollDirection: Axis.horizontal,
//             child: Row(
//               children: List.generate(
//                 workingHours.length,
//                     (index) => GestureDetector(
//                   onTap: () {
//                     setState(() {
//                       selectedTimeIndex = index;
//                       selectedTime = workingHours[index];
//                       print("Selected Time: $selectedTime");
//                     });
//                   },
//                   child: Container(
//                     height: 50,
//                     width: 90,
//                     margin: const EdgeInsets.symmetric(horizontal: 5),
//                     padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
//                     decoration: BoxDecoration(
//                       color: selectedTimeIndex == index ? Color(0xff1f8acc) : Colors.transparent,
//                       border: Border.all(color: Color(0xff1f8acc), width: 1.5),
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                     child: Center(
//                       child: Text(
//                         workingHours[index],
//                         style: TextStyle(
//                           color: selectedTimeIndex == index ? Colors.white : Color(0xff1f8acc),
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ),
//           SizedBox(height: 20),
//           if (selectedTimeIndex != -1)
//             Text(
//               'Selected Time: $selectedTime',
//               style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//             ),
//         ],
//       ),
//     );
//   }
// }

// import 'dart:ui' as html;
//
// import 'package:flutter/material.dart';
// import 'package:url_launcher/url_launcher.dart';
// import 'package:vibration/vibration.dart';
//
// void main() {
//   runApp(MyApp());
// }
//
// class MyApp extends StatefulWidget {
//   @override
//   State<MyApp> createState() => _MyAppState();
// }
//
// class _MyAppState extends State<MyApp> {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: Scaffold(
//         appBar: AppBar(title: Text('Vibration Example'),
//             bottom: PreferredSize(
//             preferredSize: Size.fromHeight(60),
//         child: Padding(
//           padding: EdgeInsets.only(
//             left: 10.0,
//           ),
//           child: Padding(
//               padding: EdgeInsets.all(8.0),
//               child: GestureDetector(
//                 onTap: (){
//
//                 },
//                 child: Container(
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(10),
//                     border: Border.all(color: Colors.black,width: 1)
//                   ),
//                   width: 320,
//                   height: 45,
//                   child: Align(
//                     alignment: Alignment.centerLeft,
//                       child: Padding(
//                         padding:  EdgeInsets.only(left: 18.0),
//                         child: Text("Search Chats ....",style: TextStyle(color: Color(0xff1f8acc)),),
//                       ))
//                 ),
//               )),
//         ),
//       ),
//         ),
//         body: Center(
//           child: ElevatedButton(
//             onPressed: () async {
//               if (await Vibration.hasVibrator() ?? false) {
//                 Vibration.vibrate(duration: 500);
//               }
//             },
//             child: Text('Vibrate Phone'),
//           ),
//         ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:url_launcher/url_launcher.dart';
//
// class GooglePayPhoneExample extends StatefulWidget {
//   const GooglePayPhoneExample({Key? key}) : super(key: key);
//
//   @override
//   State<GooglePayPhoneExample> createState() => _GooglePayPhoneExampleState();
// }
//
// class _GooglePayPhoneExampleState extends State<GooglePayPhoneExample> {
//   final TextEditingController _phoneController = TextEditingController();
//
//   Future<void> _openGooglePay() async {
//     final phoneNumber = _phoneController.text.trim();
//
//     // Validate phone number: must be 10 digits
//     if (phoneNumber.isEmpty || phoneNumber.length != 10 || !RegExp(r'^[0-9]+$').hasMatch(phoneNumber)) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Enter a valid 10-digit phone number")),
//       );
//       return;
//     }
//
//     // Construct UPI ID with phone number (assuming a provider like "@upi" or "@paytm")
//     // Note: This may not work unless the phone number is a registered UPI Number
//     final String upiId = "$phoneNumber@upi"; // Fallback; ideally, use a known provider like "@paytm"
//     final String name = "Recipient";
//
//     // UPI URI: Using the phone number as the payee address
//     final Uri uri = Uri.parse(
//       "upi://pay?pa=$upiId&pn=$name&cu=100",
//     );
//
//     if (await canLaunchUrl(uri)) {
//       await launchUrl(uri, mode: LaunchMode.externalApplication);
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Could not launch Google Pay. Ensure it’s installed.")),
//       );
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Pay via Google Pay')),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           children: [
//             TextField(
//               controller: _phoneController,
//               keyboardType: TextInputType.phone,
//               maxLength: 10, // Limits input to 10 digits
//               decoration: const InputDecoration(
//                 labelText: 'Enter Phone Number',
//                 border: OutlineInputBorder(),
//                 counterText: '', // Hides character counter
//               ),
//             ),
//             const SizedBox(height: 16),
//             ElevatedButton(
//               onPressed: _openGooglePay,
//               child: const Text('Open Google Pay'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// void main() {
//   runApp(const MaterialApp(home: GooglePayPhoneExample()));
// }

//  ###################################################################important code#######################################################
//

// ############################################################################working google pay code########################################################
// import 'package:flutter/material.dart';
// import 'package:url_launcher/url_launcher.dart';
//
// class GooglePayButtonExample extends StatefulWidget {
//   const GooglePayButtonExample({Key? key}) : super(key: key);
//
//   @override
//   State<GooglePayButtonExample> createState() => _GooglePayButtonExampleState();
// }
//
// class _GooglePayButtonExampleState extends State<GooglePayButtonExample> {
//   final TextEditingController _phoneController = TextEditingController();
//
//   Future<void> _openGooglePay() async {
//     final phoneNumber = _phoneController.text.trim();
//     // final Uri uri = Uri.parse("upi://pay?pa=$phoneNumber@paytm&pn=Recipient&cu=INR");
//     // final Uri uri = Uri.parse("upi://pay?pa=ksharmila010981@okhdfcbank&pn=Recipient&cu=INR&am=1");
//     final Uri uri = Uri.parse("upi://pay?pa=kgokulraj20022005@oksbi&pn=Recipient&cu=INR&am=1");
//     await launchUrl(uri, mode: LaunchMode.externalApplication);
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 16.0),
//               child: TextField(
//                 controller: _phoneController,
//                 keyboardType: TextInputType.phone,
//                 maxLength: 10,
//                 decoration: const InputDecoration(
//                   labelText: 'Phone Number',
//                   border: OutlineInputBorder(),
//                   counterText: '',
//                 ),
//               ),
//             ),
//             const SizedBox(height: 16),
//             ElevatedButton(
//               onPressed: _openGooglePay,
//               child: const Text('Open Google Pay'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// void main() {
//   runApp(const MaterialApp(home: GooglePayButtonExample()));
// }
//
//

//
// import 'package:flutter/material.dart';
// import 'package:url_launcher/url_launcher.dart';
//
// class UPIPaymentExample extends StatefulWidget {
//   const UPIPaymentExample({Key? key}) : super(key: key);
//
//   @override
//   State<UPIPaymentExample> createState() => _UPIPaymentExampleState();
// }
//
// class _UPIPaymentExampleState extends State<UPIPaymentExample> {
//   Future<void> _launchUPI() async {
//     final Uri uri = Uri.parse(
//       "upi://pay?pa=ksharmila010981@okhdfcbank&pn=Recipient&am=1.00&cu=INR&tr=TXN${DateTime.now().millisecondsSinceEpoch}&tn=Test%20Payment",
//     );
//     try {
//       if (await canLaunchUrl(uri)) {
//         await launchUrl(uri, mode: LaunchMode.externalApplication);
//       } else {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text('No UPI app found')),
//         );
//       }
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Error: $e')),
//       );
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('UPI Payment Example'),
//       ),
//       body: Center(
//         child: ElevatedButton(
//           onPressed: _launchUPI,
//           child: const Text('Pay with UPI'),
//         ),
//       ),
//     );
//   }
// }
//
// void main() {
//   runApp(const MaterialApp(home: UPIPaymentExample()));
// }

// import 'package:flutter/material.dart';
// import 'package:url_launcher/url_launcher.dart';
//
// class UPIPaymentExample extends StatefulWidget {
//   const UPIPaymentExample({Key? key}) : super(key: key);
//
//   @override
//   State<UPIPaymentExample> createState() => _UPIPaymentExampleState();
// }
//
// class _UPIPaymentExampleState extends State<UPIPaymentExample> {
//   Future<void> _launchUPI() async {
//     final Uri uri = Uri.parse(
//       "upi://pay?pa=ksharmila010981@okhdfcbank&pn=Recipient&am=1.00&cu=INR&tr=TXN${DateTime.now().millisecondsSinceEpoch}&tn=Test%20Payment",
//     );
//     print('Launching URI: $uri'); // Debug log
//     try {
//       if (await canLaunchUrl(uri)) {
//         await launchUrl(uri, mode: LaunchMode.externalApplication);
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text('UPI app launched. Complete the transaction there.')),
//         );
//       } else {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text('No UPI app found on device')),
//         );
//       }
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Error launching UPI: $e')),
//       );
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('UPI Payment Example'),
//       ),
//       body: Center(
//         child: ElevatedButton(
//           onPressed: _launchUPI,
//           child: const Text('Pay with UPI'),
//         ),
//       ),
//     );
//   }
// }
//
// void main() {
//   runApp(const MaterialApp(home: UPIPaymentExample()));
// }

//
// import 'package:flutter/material.dart';
//
// class PaymentMethodPage extends StatefulWidget {
//   @override
//   _PaymentMethodPageState createState() => _PaymentMethodPageState();
// }
//
// class _PaymentMethodPageState extends State<PaymentMethodPage> {
//   String selectedPaymentMethod = "Cash on delivery";
//
//   void _onCashOnDelivery() {
//     setState(() {
//       selectedPaymentMethod = "Cash on delivery";
//     });
//     print("Selected: Cash on delivery");
//     // Your Cash on Delivery function here
//   }
//
//   void _onVisaPayment() {
//     setState(() {
//       selectedPaymentMethod = "VISA ....6766";
//     });
//     print("Selected: VISA ....6766");
//     // Your VISA Payment function here
//   }
//
//   void _onGPay() {
//     setState(() {
//       selectedPaymentMethod = "G Pay kgokulraj.developer@gmail.com";
//     });
//     print("Selected: G Pay");
//     // Your GPay function here
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Checkout")),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           children: [
//             Text("Payment Method", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//
//             SizedBox(height: 10),
//
//             _buildPaymentOption("Cash on dhkfvhvhelivery", selectedPaymentMethod == "Cash on delivery", _onCashOnDelivery),
//             _buildPaymentOption("VISA ....6766", selectedPaymentMethod == "VISA ....6766", _onVisaPayment),
//             _buildPaymentOption("G Pay kgokulraj.developer@gmail.com", selectedPaymentMethod == "G Pay kgokulraj.developer@gmail.com", _onGPay),
//
//             SizedBox(height: 20),
//
//             Text("Selected: $selectedPaymentMethod", style: TextStyle(fontSize: 16, color: Colors.blue)),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildPaymentOption(String method, bool isSelected, VoidCallback onTap) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         margin: EdgeInsets.symmetric(vertical: 8),
//         padding: EdgeInsets.all(16),
//         decoration: BoxDecoration(
//           color: isSelected ? Colors.orange.shade100 : Colors.grey.shade200,
//           borderRadius: BorderRadius.circular(10),
//         ),
//         child: Row(
//           children: [
//             Expanded(child: Text(method, style: TextStyle(fontSize: 16))),
//             Icon(
//               isSelected ? Icons.radio_button_checked : Icons.radio_button_off,
//               color: Colors.orange,
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// void main() {
//   runApp(MaterialApp(home: PaymentMethodPage()));
// }

//
// import 'package:url_launcher/url_launcher.dart';
// import 'package:vibration/vibration.dart';
// import 'package:flutter/material.dart';
//
// void main() {
//   runApp(first_app());
// }
//
// class first_app extends StatefulWidget {
//   const first_app({super.key});
//
//   @override
//   State<first_app> createState() => _first_appState();
// }
//
// class _first_appState extends State<first_app> {
//   String selectedPaymentMethod = "Cash on delivery";
//
//   void _onCashOnDelivery() {
//     setState(() {
//       selectedPaymentMethod = "Cash on delivery";
//     });
//     print("Selected: Cash on delivery");
//     // Your Cash on Delivery function here
//   }
//
//   void _onVisaPayment() {
//     setState(() {
//       selectedPaymentMethod = "VISA ....6766";
//     });
//     print("Selected: VISA ....6766");
//     // Your VISA Payment function here
//   }
//
//   void _onGPay() {
//     setState(() {
//       selectedPaymentMethod = "G Pay kgokulraj.developer@gmail.com";
//     });
//     print("Selected: G Pay");
//     // Your GPay function here
//   }
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: Scaffold(
//         appBar: AppBar(),
//         body: ListView(
//           children: [
//             Padding(
//               padding: EdgeInsets.all(15.0),
//               child: Container(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       "Delivery Address",
//                       style: TextStyle(
//                           color: Colors.grey, fontWeight: FontWeight.bold),
//                     ),
//                     ListTile(
//                       title: Text(
//                         "full name",
//                         style: TextStyle(
//                             color: Colors.black,
//                             fontWeight: FontWeight.bold,
//                             fontSize: 18),
//                       ),
//                       subtitle: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               Flexible(
//                                   child: Text(
//                                     "data oaeirhjjopiaeir \n ehrgopiaheerhpoihaerhropi\nhaeerporhiaepoerihgapeoeirghpaoe\nighpoaiehrpoiaehrrpoiaheer\npoihaerrhpoih",
//                                     style: TextStyle(
//                                         color: Colors.black,
//                                         fontWeight: FontWeight.bold,
//                                         fontSize: 18),
//                                   )),
//                               TextButton(
//                                   onPressed: () {}, child: Text("change"))
//                             ],
//                           ),
//                           TextButton(
//                               onPressed: () {}, child: Text("add address"))
//                         ],
//                       ),
//                     ),
//                     Container(
//                       width: 400,
//                       height: 400,
//                       // color: Colors.red,
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                             "payment method",
//                             style: TextStyle(
//                                 color: Colors.grey,
//                                 fontWeight: FontWeight.bold),
//                           ),
//                       _buildPaymentOption("Cash on dhkfvhvhelivery", selectedPaymentMethod == "Cash on delivery", _onCashOnDelivery),
//                       _buildPaymentOption("VISA ....6766", selectedPaymentMethod == "VISA ....6766", _onVisaPayment),
//                       _buildPaymentOption("G Pay kgokulraj.developer@gmail.com", selectedPaymentMethod == "G Pay kgokulraj.developer@gmail.com", _onGPay),
//
//                       SizedBox(height: 20),
//
//                       Text("Selected: $selectedPaymentMethod", style: TextStyle(fontSize: 16, color: Colors.blue)),
//                         ],
//                       ),
//                     ),
//                     Padding(
//                       padding: EdgeInsets.only(top: 30.0),
//                       child: Container(
//                         // width: 140,
//                         // height: 160,
//                         // color: Colors.red,
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             Padding(
//                               padding: EdgeInsets.only(right: 2.0),
//                               child: Column(
//                                 mainAxisAlignment: MainAxisAlignment.center,
//                                 children: [
//                                   Container(
//                                     child: Image(
//                                         image: NetworkImage(
//                                             scale: 10,
//                                             "https://www.shutterstock.com/shutterstock/photos/2383614127/display_1500/stock-photo-jhargram-west-bengal-october-zedex-cough-syrup-relief-from-cough-and-cold-lazin-2383614127.jpg")),
//                                   ),
//                                   Padding(
//                                     padding: EdgeInsets.all(8.0),
//                                     child: Text("delivery time: Wednestday"),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                             Column(
//                               mainAxisAlignment: MainAxisAlignment.center,
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Text("Cough syrup"),
//                                 Text("cure the cough and fever"),
//                                 Text("500 ml bottle"),
//                                 Text("100 Rs"),
//                               ],
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                     Padding(
//                       padding: EdgeInsets.only(top: 28.0),
//                       child: Center(
//                         child: Container(
//                           width: 200,
//                           height: 70,
//                           child: OutlinedButton(
//                               style: OutlinedButton.styleFrom(
//                                   side: BorderSide(
//                                       color: Colors.blueAccent, width: 2)),
//                               onPressed: () {},
//                               child: Text(
//                                 "Place the order",
//                                 style: TextStyle(
//                                     color: Colors.blueAccent,
//                                     fontWeight: FontWeight.bold,
//                                     fontSize: 18),
//                               )),
//                         ),
//                       ),
//                     )
//                   ],
//                 ),
//               ),
//             ),
//             Container(
//               height: 100,
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// Widget _buildPaymentOption(String method, bool isSelected, VoidCallback onTap) {
//   return GestureDetector(
//     onTap: onTap,
//     child: Container(
//       margin: EdgeInsets.symmetric(vertical: 8),
//       padding: EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         // color: isSelected ? Colors.blue.shade100 : Colors.,
//         borderRadius: BorderRadius.circular(10),
//         border: Border.all(color: Colors.black,width: 1)
//       ),
//       child: Row(
//         children: [
//           Expanded(child: Text(method, style: TextStyle(fontSize: 16))),
//           Icon(
//             isSelected ? Icons.radio_button_checked : Icons.radio_button_off,
//             color: Colors.blueAccent,
//           ),
//         ],
//       ),
//     ),
//   );
// }
//

//
// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
//
// import 'demo.dart';
//
// void main() {
//   runApp(specific_product(product_number: 1));
// }
//
// String ip = "198:168:8:17";
//
// class specific_product extends StatefulWidget {
//   final dynamic product_number;
//
//   specific_product({super.key, required this.product_number});
//
//   @override
//   State<specific_product> createState() => _specific_productState();
// }
//
// class _specific_productState extends State<specific_product> {
//   bool isloading = true;
//   String errs = "";
//   bool isChecked = true;
//   String phone_number = "";
//   int a = 1;
//   int amount = 200;
//   int totalau= 200;
//
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//     // _specific_products();
//     // _get_patients_address();
//   }
//
//   void addition(){
//     // int a=0;
//     setState(() {
//       if(a<10){
//       a++;
//       totalau=totalau+amount;}
//     });
//   }
//
//   void minus (){
//     // int a = 0;
//     setState(() {
//       if(a>1){
//       a--;
//       totalau=totalau-amount;
//       }
//     });
//   }
//
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: Scaffold(
//         appBar: AppBar(
//           backgroundColor: Colors.white,
//           centerTitle: true,
//           title: isloading
//               ? Text(
//                   "product details",
//                   style: TextStyle(color: Colors.blueAccent),
//                 )
//               : SizedBox(),
//         ),
//         body: isloading
//             ? Padding(
//                 padding: const EdgeInsets.only(left: 15.0, right: 10),
//                 child: ListView(
//                   children: [
//                     Center(
//                       child: Container(
//                         width: 150,
//                         height: 300,
//                         child: Image(
//                             image: NetworkImage(
//                                 "https://media.gettyimages.com/id/86056389/photo/cold-syrup-bottle.jpg?s=612x612&w=gi&k=20&c=eXXPzDFMHPYo77qtqYLXwQdtwjy9cTNiuV7tqqzWuI0=")),
//                       ),
//                     ),
//                     Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           "Brand : BlaseTech",
//                           style: TextStyle(
//                               color: Colors.blue, fontWeight: FontWeight.bold),
//                         ),
//                         Text(
//                           "BlazeTech back case cover for  mi redmi note 11t 5g honey comb pattern polycarbonate hard Bumper case for mi redmi noe 11t 5g - transparent",
//                           style: TextStyle(
//                               fontWeight: FontWeight.bold, color: Colors.grey),
//                         ),
//                         Text("under 18,cure cold and fever"),
//                         Row(
//                           children: [
//                             Text(
//                               "₹ 200",
//                               style: TextStyle(
//                                   fontWeight: FontWeight.bold, fontSize: 40),
//                             ),
//                             Padding(
//                               padding: EdgeInsets.only(left: 8.0),
//                               child: Container(
//                                 height: 40,
//                                 width: 60,
//                                 decoration: BoxDecoration(
//                                   borderRadius: BorderRadius.circular(10),
//                                   color: Colors.red,
//                                 ),
//                                 child: Center(
//                                   child: Text(
//                                     "-63%",
//                                     style: TextStyle(
//                                         color: Colors.white,
//                                         fontSize: 20,
//                                         fontWeight: FontWeight.bold),
//                                   ),
//                                 ),
//                               ),
//                             ),
//                             Padding(
//                               padding:  EdgeInsets.only(left: 8.0),
//                               child: Container(
//                                 height: 90,
//                                 width: 190,
//                                 // color:Colors.red,
//                                 child: Column(
//
//                                   children: [
//                                     Text("Quantity"),
//                                     Row(
//                                       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                                       children: [
//                                         Container(
//                                         width: 60,
//                                             child: OutlinedButton(onPressed: (){
//                                               minus();
//                                             }, child: Text("-"))
//                                         ),
//                                         Container(
//                                             width: 60,
//                                             child: OutlinedButton(onPressed: (){}, child: Text("$a"))
//                                         ),
//                                         Container(
//                                             width: 60,
//                                             child: OutlinedButton(onPressed: (){
//                                               addition();
//                                             }, child: Text("+"))
//                                         ),
//
//                                       ],
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             )
//                           ],
//                         ),
//                         Text(
//                           " total quantity :$a",
//                           style: TextStyle(
//                               fontWeight: FontWeight.bold, fontSize: 40),
//                         ),Text(
//                           " total price :₹ $totalau",
//                           style: TextStyle(
//                               fontWeight: FontWeight.bold, fontSize: 40),
//                         ),
//                         Text(
//                           "inclusive of all taxes",
//                           style: TextStyle(
//                               color: Colors.black,
//                               fontWeight: FontWeight.bold,
//                               fontSize: 18),
//                         ),
//                       ],
//                     ),
//                     Padding(
//                       padding:  EdgeInsets.only(top: 18.0),
//                       child: Text(
//                         "FREE delivery Monday,31 March, Order within 19hrs 56 mins.",
//                         style: TextStyle(
//                             color: Colors.black,
//                             fontSize: 18,
//                             fontWeight: FontWeight.bold),
//                       ),
//                     ),
//                     Padding(
//                       padding:  EdgeInsets.only(top: 18.0),
//                       child: Row(
//                         children: [
//                           Icon(
//                             Icons.location_on_sharp,
//                             color: Colors.blue,
//                           ),
//                           Text("add the user current address"),
//                         ],
//                       ),
//                     ),
//                     Padding(
//                       padding:  EdgeInsets.only(top: 18.0),
//                       child: Text(
//                         "in stock",
//                         style: TextStyle(
//                             color: Colors.green,
//                             fontWeight: FontWeight.bold,
//                             fontSize: 20),
//                       ),
//                     ),
//                     Center(
//                       child: Padding(
//                         padding: EdgeInsets.only(
//                             top: 8.0, bottom: 8, right: 5, left: 5),
//                         child: Container(
//                           width: 420,
//                           height: 70,
//                           child: Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               Container(
//                                 height: 60,
//                                 width: 115,
//                                 clipBehavior: Clip.hardEdge,
//                                 decoration: BoxDecoration(
//                                     border: Border.all(
//                                         color: Colors.black, width: 0.3),
//                                     // color: Colors.red,
//                                     borderRadius: BorderRadius.circular(10)),
//                                 child: Column(
//                                   crossAxisAlignment: CrossAxisAlignment.center,
//                                   mainAxisAlignment:
//                                       MainAxisAlignment.spaceAround,
//                                   children: [
//                                     Icon(FontAwesomeIcons.cashRegister),
//                                     Text(
//                                       "Lowest Price",
//                                       style: TextStyle(color: Colors.black),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                               Container(
//                                 height: 60,
//                                 width: 115,
//                                 clipBehavior: Clip.hardEdge,
//                                 decoration: BoxDecoration(
//                                     border: Border.all(
//                                         color: Colors.black, width: 0.3),
//                                     borderRadius: BorderRadius.circular(10)),
//                                 child: Column(
//                                   crossAxisAlignment: CrossAxisAlignment.center,
//                                   mainAxisAlignment:
//                                       MainAxisAlignment.spaceEvenly,
//                                   children: [
//                                     Icon(Icons.money),
//                                     Text(
//                                       "Cash on Delivery",
//                                       style: TextStyle(color: Colors.black),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                               Container(
//                                 height: 60,
//                                 width: 115,
//                                 clipBehavior: Clip.hardEdge,
//                                 decoration: BoxDecoration(
//                                     border: Border.all(
//                                         color: Colors.black, width: 0.3),
//                                     borderRadius: BorderRadius.circular(10)),
//                                 child: Column(
//                                   crossAxisAlignment: CrossAxisAlignment.center,
//                                   mainAxisAlignment:
//                                       MainAxisAlignment.spaceEvenly,
//                                   children: [
//                                     Icon(FontAwesomeIcons.boxOpen),
//                                     Text(
//                                       "Non Returnable",
//                                       style: TextStyle(color: Colors.black),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ),
//                     Center(
//                       child: Padding(
//                         padding: const EdgeInsets.all(8.0),
//                         child: Container(
//                           width: 350,
//                           // color: Colors.red,
//                           child: Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               Container(
//                                 height: 50,
//                                 width: 170,
//                                 clipBehavior: Clip.hardEdge,
//                                 decoration: BoxDecoration(
//                                     borderRadius: BorderRadius.circular(10)),
//                                 child: OutlinedButton(
//                                     style: OutlinedButton.styleFrom(
//                                         side: BorderSide(
//                                             color: Colors.blue, width: 1),
//                                         shape: RoundedRectangleBorder()),
//                                     onPressed: () {},
//                                     child: Text(
//                                       "Add to cart",
//                                       style: TextStyle(color: Colors.blue),
//                                     )),
//                               ),
//                               Container(
//                                 height: 50,
//                                 width: 170,
//                                 clipBehavior: Clip.hardEdge,
//                                 decoration: BoxDecoration(
//                                     borderRadius: BorderRadius.circular(10)),
//                                 child: OutlinedButton(
//                                     style: OutlinedButton.styleFrom(
//                                         side: BorderSide(
//                                             color: Colors.blue, width: 1),
//                                         backgroundColor: Colors.blue,
//                                         shape: RoundedRectangleBorder()),
//                                     onPressed: () {},
//                                     child: Text(
//                                       "Buy Now",
//                                       style: TextStyle(color: Colors.white),
//                                     )),
//                               )
//                             ],
//                           ),
//                         ),
//                       ),
//                     ),
//                     Container(
//                       height: 100,
//                     )
//                   ],
//                 ),
//               )
//             : Center(child: Container(child: CircularProgressIndicator())),
//       ),
//     );
//   }
// }
//
// class bottom_add_to_show extends StatefulWidget {
//   final dynamic product_img;
//   final dynamic product_name;
//
//   bottom_add_to_show(
//       {super.key, required this.product_img, required this.product_name});
//
//   @override
//   State<bottom_add_to_show> createState() => _bottom_add_to_showState();
// }
//
// class _bottom_add_to_showState extends State<bottom_add_to_show> {
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       color: Colors.white,
//       child: Column(children: [
//         AppBar(
//           backgroundColor: Colors.white,
//           leading: Text(""),
//           actions: [
//             IconButton(
//                 onPressed: () {
//                   Navigator.pop(context);
//                 },
//                 icon: Icon(Icons.close))
//           ],
//         ),
//         Column(
//           // crossAxisAlignment: CrossAxisAlignment.center,
//           // mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Container(
//               color: Colors.white,
//               width: 150,
//               height: 150,
//               child: Image(
//                   image: NetworkImage("http://$ip:8000${widget.product_img}")),
//             ),
//             Text("${widget.product_name}"),
//             Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Icon(
//                     Icons.check_circle,
//                     color: Colors.green,
//                     size: 20,
//                   ),
//                   Padding(
//                     padding: EdgeInsets.only(left: 8.0),
//                     child: Text(
//                       "Added to Cart",
//                       style: TextStyle(
//                           color: Colors.green,
//                           fontWeight: FontWeight.bold,
//                           fontSize: 25),
//                     ),
//                   )
//                 ],
//               ),
//             )
//           ],
//         ),
//       ]),
//     );
//   }
// }

// import 'package:flutter/material.dart';
//
// void main() {
//   runApp(show_spe_order_pro());
// }
//
// class show_spe_order_pro extends StatefulWidget {
//   show_spe_order_pro({
//     super.key,
//   });
//
//   @override
//   State<show_spe_order_pro> createState() => _show_spe_order_proState();
// }
//
// class _show_spe_order_proState extends State<show_spe_order_pro> {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(home: Scaffold(
//         appBar: AppBar(),
//         body: ListView(
//           children: [
//
//           ],
//         )
//     )
//     );
//   }
// }

import 'dart:convert';

import 'package:android_intent_plus/android_intent.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:demo2/pages/add_page.dart';
import 'package:flutter/material.dart';

import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

//
// void main() {
//   runApp(const MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: HomePage(),
//     );
//   }
// }
//
// class HomePage extends StatelessWidget {
//   const HomePage({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('AppDrawer with CircleAvatar')),
//       drawer: AppDrawer(),
//       body: const Center(child: Text('Home Page Content')),
//     );
//   }
// }
//
// class AppDrawer extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Drawer(
//       child: ListView(
//         padding: EdgeInsets.zero,
//         children: [
//           UserAccountsDrawerHeader(
//             decoration: const BoxDecoration(color: Colors.blue),
//             accountName: const Text('Gokul'),
//             accountEmail: const Text('gokul@example.com'),
//             currentAccountPicture: const CircleAvatar(
//               backgroundImage: AssetImage('assets/profile.jpg'), // Add your image path
//             ),
//           ),
//           ListTile(
//             leading: const Icon(Icons.home),
//             title: const Text('Home'),
//             onTap: () {
//               Navigator.pop(context);
//             },
//           ),
//           ListTile(
//             leading: const Icon(Icons.settings),
//             title: const Text('Settings'),
//             onTap: () {
//               Navigator.pop(context);
//             },
//           ),
//           ListTile(
//             leading: const Icon(Icons.logout),
//             title: const Text('Logout'),
//             onTap: () {
//               Navigator.pop(context);
//             },
//           ),
//         ],
//       ),
//     );
//   }
// }

// the working code for my project
//
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:url_launcher/url_launcher.dart';
//
// void main() {
//   runApp(const MyApp());
// }
//
// class MyApp extends StatefulWidget {
//   const MyApp({super.key});
//
//   @override
//   State<MyApp> createState() => _MyAppState();
// }
//
// class _MyAppState extends State<MyApp> {
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//   }
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: HomePage(),
//     );
//   }
// }
//
// class HomePage extends StatefulWidget {
//   const HomePage({super.key});
//
//   @override
//   State<HomePage> createState() => _HomePageState();
// }
//
// class _HomePageState extends State<HomePage> {
//   final List<String> images = [
//     "https://static.vecteezy.com/system/resources/previews/016/699/936/non_2x/book-doctor-appointment-online-flat-banner-template-making-visit-poster-leaflet-printable-color-designs-editable-flyer-page-with-text-space-vector.jpg",
//     // "https://img.freepik.com/free-psd/medical-business-social-media-promo-template_23-2149488299.jpg?uid=R162018176&ga=GA1.1.249085122.1736660184&semt=ais_incoming",
//     // "https://img.freepik.com/free-psd/medical-business-horizontal-banner-template_23-2149488295.jpg?uid=R162018176&ga=GA1.1.249085122.1736660184&semt=ais_incoming"
//   ];
//
//   List<String> options=[
//     "Message",
//     "Appointment",
//     "After appointment",
//     "Doctor_plan",
//     "Location",
//     "Medicine"
//   ];
//
//   List<Icon> ico=[
//     Icon(Icons.add),
//     Icon(Icons.add),
//     Icon(Icons.add),
//     Icon(Icons.add),
//     Icon(Icons.add),
//     Icon(Icons.add),
//
//   ];
//
//   Widget one(String txt,IconData ic){
//     return Container(
//       height: 70,
//       width: 70,
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(20),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.center,
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Icon(ic,color: Colors.blueAccent,),
//           Text(txt)
//         ],
//       ),
//     );
//   }
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         leadingWidth: 1000,
//         leading: Builder(
//           builder: (context) {
//             return GestureDetector(
//                 onTap: () {
//                   Scaffold.of(context).openDrawer();
//                 },
//               child: Row(
//                 children: [
//                   Padding(
//                     padding:  EdgeInsets.only(left: 8.0),
//                     child: CircleAvatar(
//                       radius: 22.0,
//                       backgroundImage: NetworkImage("https://i.postimg.cc/QMrGLDb2/deadpool.jpg"),
//                     ),
//                   ),
//                   Padding(
//                     padding:  EdgeInsets.only(left: 10.0),
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           "Hi, Welcome,",
//                           style: TextStyle(
//                             color: Colors.grey,
//                             fontSize: 16,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                         Text(
//                           "gokulraj",
//                           style: TextStyle(
//                             color: Colors.black,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         )
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             );
//           }
//         ),
//         actions: [
//           IconButton(onPressed: (){}, icon: Icon(Icons.notifications_active))
//         ],
//       ),
//       drawer: AppDrawer(),
//       body: Padding(
//         padding: EdgeInsets.all(8.0),
//         child: ListView(
//           clipBehavior: Clip.hardEdge,
//           children: [
//             CarouselSlider(
//               items: images
//                   .map((imagePath) => ClipRRect(
//                         borderRadius: BorderRadius.circular(8.0),
//                         child: Image.network(
//                           imagePath,
//                           fit: BoxFit.cover,
//                           width: double.infinity,
//                         ),
//                       ))
//                   .toList(),
//               options: CarouselOptions(
//                 height: 200.0,
//                 autoPlay: true,
//                 autoPlayInterval: Duration(seconds: 5),
//                 autoPlayAnimationDuration: Duration(milliseconds: 800),
//                 clipBehavior: Clip.hardEdge,
//                 enlargeCenterPage: true,
//                 viewportFraction: 0.9,
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.only(left: 20.0,right: 20,top: 40,bottom: 20),
//             //   child: SizedBox(
//             //     height: 300,
//             //     child: GridView.builder(
//             //       gridDelegate:
//             //           SliverGridDelegateWithFixedCrossAxisCount(
//             //               crossAxisCount: 3,
//             //             crossAxisSpacing: 10,
//             //             mainAxisSpacing: 10
//             //           ),
//             //       itemCount: options.length,
//             //       itemBuilder: (BuildContext context, int index) {
//             //         var op = options[index];
//             //         return Container(
//             //           height: 100,
//             //           width: 200,
//             //           decoration: BoxDecoration(
//             //             borderRadius: BorderRadius.circular(20),
//             //             color: Colors.blueAccent,),
//             //           child: Column(
//             //             mainAxisAlignment: MainAxisAlignment.center,
//             //             children: [
//             //               ico[index],
//             //               Text("${op}"),
//             //             ],
//             //           ),
//             //         );
//             //       },
//             //     ),
//             //   ),
//               child: Container(
//                 // height: 150,
//                 // color: Colors.red,
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Row(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                       children: [
//                         one("Message", Icons.message),
//                         one("Message", Icons.message),
//                         one("Message", Icons.message),
//                       ],
//                     ),Padding(
//                       padding:  EdgeInsets.only(top: 30.0),
//                       child: Row(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                         children: [
//                           one("Message", Icons.message),
//                           one("Message", Icons.message),
//                           one("Message", Icons.message),
//                         ],
//                       ),
//                     )
//                   ],
//                 ),
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: Text("Today Appointment",style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold,fontSize: 20),),
//             ),
//             GestureDetector(
//               onTap: (){
//                 Navigator.push(context, MaterialPageRoute(builder: (context)=>specific_patient()));
//               },
//               child: Card(
//                 margin:
//                 EdgeInsets.symmetric(horizontal: 10, vertical: 5),
//                 elevation: 5,
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//                 clipBehavior: Clip.hardEdge,
//                 shadowColor: Colors.grey,
//                 child: Container(
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     // borderRadius: BorderRadius.circular(40),
//                   ),
//                   height: 190,
//                   child: Padding(
//                     padding: EdgeInsets.only(
//                         left: 10.0, top: 15, bottom: 15),
//                     child: Center(
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         crossAxisAlignment: CrossAxisAlignment.center,
//                         children: [
//                           CircleAvatar(
//                             radius: 50,
//                             backgroundImage: NetworkImage(
//                               // scale: 10,
//                               "https://i.postimg.cc/QMrGLDb2/deadpool.jpg"
//                             ),
//                           ),
//                           Padding(
//                             padding: EdgeInsets.only(left: 28.0),
//                             child: Column(
//                               mainAxisAlignment:
//                               MainAxisAlignment.center,
//                               crossAxisAlignment:
//                               CrossAxisAlignment.start,
//                               children: [
//                                 Row(
//                                   mainAxisAlignment:
//                                   MainAxisAlignment.spaceBetween,
//                                   children: [
//                                     Text(
//                                       "gokulraj",
//                                       style: TextStyle(
//                                           color: Colors.black,
//                                           fontSize: 20),
//                                     ),
//                                   ],
//                                 ),
//                                 Padding(
//                                   padding:
//                                   EdgeInsets.only(bottom: 5.0),
//                                   child: Text(
//                                     "age:20",
//                                     style: TextStyle(
//                                       fontSize: 14,
//                                     ),
//                                   ),
//                                 ),
//                                 Padding(
//                                   padding:
//                                   EdgeInsets.only(bottom: 5.0),
//                                   child: Text(
//                                     "gender: male",
//                                     style: TextStyle(
//                                       fontSize: 14,
//                                     ),
//                                   ),
//                                 ),
//                                 // Padding(
//                                 //   padding: EdgeInsets.only(bottom: 5.0),
//                                 //   child: Text(
//                                 //     doctor.language ?? "english",
//                                 //     style: TextStyle(
//                                 //       fontSize: 14,
//                                 //     ),
//                                 //   ),
//                                 // ),
//                                 // Padding(
//                                 //   padding: EdgeInsets.only(bottom: 5.0),
//                                 //   child: Text(
//                                 //     doctor.doctorLocation ??
//                                 //         "No specility",
//                                 //     style: TextStyle(
//                                 //       fontSize: 14,
//                                 //     ),
//                                 //   ),
//                                 // ),
//
//                               ],
//                             ),
//                           )
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
// class AppDrawer extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Drawer(
//       child: ListView(
//         padding: EdgeInsets.zero,
//         children: [
//           const DrawerHeader(
//             decoration: BoxDecoration(color: Colors.blue),
//             child: Text(
//               'Welcome Gokul!',
//               style: TextStyle(color: Colors.white, fontSize: 24),
//             ),
//           ),
//           ListTile(
//             leading: const Icon(Icons.home),
//             title: const Text('Home'),
//             onTap: () {
//               Navigator.pop(context);
//             },
//           ),
//           ListTile(
//             leading: const Icon(Icons.settings),
//             title: const Text('Settings'),
//             onTap: () {
//               Navigator.pop(context);
//             },
//           ),
//           ListTile(
//             leading: const Icon(Icons.logout),
//             title: const Text('Logout'),
//             onTap: () {
//               Navigator.pop(context);
//             },
//           ),
//         ],
//       ),
//     );
//   }
// }
//
//
//
//
// class specific_patient extends StatefulWidget {
//   const specific_patient({super.key});
//
//   @override
//   State<specific_patient> createState() => _specific_patientState();
// }
//
// class _specific_patientState extends State<specific_patient> {
//   Future<void> _sendEmail(BuildContext context) async {
//     // Gmail-specific deep link
//     final Uri gmailUri = Uri.parse(
//       'googlegmail://co?to=kgokulraj20022005@gmail.com&subject=hello&body=send%20message%20successfully',
//     );
//
//     // Fallback mailto URI with corrected body
//
//
//     try {
//       // Try launching Gmail first
//       if (await canLaunchUrl(gmailUri)) {
//         await launchUrl(gmailUri, mode: LaunchMode.externalApplication);
//         return; // Exit if Gmail launches successfully
//       }
//       // Fallback to mailto
//        else {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text('No email client found on this device')),
//         );
//       }
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Error launching email: $e')),
//       );
//     }
//   }
//
//
//
//   void openGmailDirectly() {
//     final intent = AndroidIntent(
//       action: 'android.intent.action.SEND',
//       package: 'com.google.android.gm',
//       type: 'text/plain',
//       arguments: <String, dynamic>{
//         'android.intent.extra.EMAIL': ['kgokulraj20022005@gmail.com'],
//         'android.intent.extra.SUBJECT': 'hello',
//         'android.intent.extra.TEXT': 'send message successfully',
//       },
//     );
//     intent.launch();
//   }
//
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         centerTitle: true,
//         title: Text(
//           "Booked",
//           style: TextStyle(color: Colors.blueAccent, fontWeight: FontWeight.bold),
//         ),
//         actions: [
//           IconButton(onPressed: () {}, icon: Icon(Icons.chat)),
//         ],
//       ),
//       body: Padding(
//         padding: EdgeInsets.all(15.0),
//         child: ListView(
//           children: [
//             Center(
//               child: Image.network(
//                 scale: 1,
//                 "https://i.postimg.cc/QMrGLDb2/deadpool.jpg",
//               ),
//             ),
//             Padding(
//               padding: EdgeInsets.only(top: 18.0),
//               child: Text(
//                 "About Patient",
//                 style: TextStyle(
//                   color: Colors.black,
//                   fontWeight: FontWeight.bold,
//                   fontSize: 20,
//                 ),
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text("Name : gokulraj"),
//                   Text("Age: 21"),
//                   Text("gender: male"),
//                 ],
//               ),
//             ),
//             Padding(
//               padding: EdgeInsets.only(top: 18.0),
//               child: Text(
//                 "Patient Email",
//                 style: TextStyle(
//                   color: Colors.black,
//                   fontWeight: FontWeight.bold,
//                   fontSize: 20,
//                 ),
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Text("kgokulraj@gmail.com"),
//                   Icon(Icons.email, color: Colors.blueAccent),
//                 ],
//               ),
//             ),
//             Padding(
//               padding: EdgeInsets.only(top: 18.0),
//               child: Text(
//                 "Patient Phone Number",
//                 style: TextStyle(
//                   color: Colors.black,
//                   fontWeight: FontWeight.bold,
//                   fontSize: 20,
//                 ),
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Text("+917845711277"),
//                   Icon(Icons.call, color: Colors.blueAccent),
//                 ],
//               ),
//             ),
//             Padding(
//               padding: EdgeInsets.only(top: 18.0),
//               child: Text(
//                 "Booking Date and Time",
//                 style: TextStyle(
//                   color: Colors.black,
//                   fontWeight: FontWeight.bold,
//                   fontSize: 20,
//                 ),
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text("Date: booking date"),
//                   Text("Time: booking time"),
//                 ],
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: Center(
//                 child: SizedBox(
//                   height: 50,
//                   width: 1000,
//                   child: OutlinedButton(
//                     style: OutlinedButton.styleFrom(
//                       side: BorderSide(color: Colors.blueAccent, width: 1),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(10),
//                       ),
//                     ),
//                     onPressed: () {
//                       openGmailDirectly(); // Pass context here
//                     },
//                     child: Text(
//                       "Cancel the Booking",
//                       style: TextStyle(
//                         color: Colors.blueAccent,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//



// import 'package:flutter/material.dart';
//
// void main(){
//   runApp(slideanime());
// }
//
// class slideanime extends StatefulWidget {
//   const slideanime({super.key});
//
//   @override
//   State<slideanime> createState() => _slideanimeState();
// }
//
// class _slideanimeState extends State<slideanime> with SingleTickerProviderStateMixin{
//   late final AnimationController _controller = AnimationController(
//     duration: const Duration(seconds: 2),
//       vsync: this
//   )..repeat(reverse: true);
//   late final Animation<Offset> _offsetanimate =  Tween<Offset>(
//     begin: Offset.zero,
//     end: const Offset(5, 0)
//   ).animate(
//     CurvedAnimation(parent: _controller, curve: Curves.elasticIn)
//   );
//   @override
//   void dispose() {
//     _controller.dispose();
//     // TODO: implement dispose
//     super.dispose();
//   }
//   @override
//   Widget build(BuildContext context) {
//     return Center(
//       child: SlideTransition(position: _offsetanimate,child: FlutterLogo(size: 150,),),
//     );
//   }
// }

//
// import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
// void main() {
//   runApp(const MaterialApp(home: SlideeAnime()));
// }
//
// class SlideeAnime extends StatefulWidget {
//   const SlideeAnime({super.key});
//
//   @override
//   State<SlideeAnime> createState() => _SlideeAnimeState();
// }
// class _SlideeAnimeState extends State<SlideeAnime> with TickerProviderStateMixin {
//   List<String> a = [
//     "guharogh",
//     "rugargou",
//     "aouirhgouhrg",
//     "oaeuirjhgoui",
//     "oaeirehgoerig"
//   ];
// @override
// Widget build(BuildContext context) {
//   return Scaffold(
//     body: ListView.builder(
//       itemCount: a.length,
//       itemBuilder: (context, index) {
//         return AnimationConfiguration.staggeredList(
//           position: index,
//           duration: const Duration(milliseconds: 600),
//           child: SlideAnimation(
//             horizontalOffset: 5000.0,
//             child: FadeInAnimation(
//               child: Center(child: Text(a[index])),
//             ),
//           ),
//         );
//       },
//     ),
//   );
// }}
//
// //
// // class SlideeAnime extends StatefulWidget {
// //   const SlideeAnime({super.key});
// //
// //   @override
// //   State<SlideeAnime> createState() => _SlideeAnimeState();
// // }
// //
// // class _SlideeAnimeState extends State<SlideeAnime> with TickerProviderStateMixin {
// //   List<String> a = [
// //     "guharogh",
// //     "rugargou",
// //     "aouirhgouhrg",
// //     "oaeuirjhgoui",
// //     "oaeirehgoerig"
// //   ];
// //
// //   late List<AnimationController> controllers = [];
// //   late List<Animation<Offset>> animations = [];
// //
// //   @override
// //   void initState() {
// //     super.initState();
// //
// //     for (int i = 0; i < a.length; i++) {
// //       final controller = AnimationController(
// //         duration: const Duration(milliseconds: 600),
// //         vsync: this,
// //       );
// //
// //       final animation = Tween<Offset>(
// //         begin: const Offset(5, 0), // from right
// //         end: Offset.zero,
// //       ).animate(CurvedAnimation(
// //         parent: controller,
// //         curve: Curves.elasticOut,
// //       ));
// //
// //       controllers.add(controller);
// //       animations.add(animation);
// //
// //       Future.delayed(Duration(milliseconds: 300 * i), () {
// //         controller.forward();
// //       });
// //     }
// //   }
// //
// //   @override
// //   void dispose() {
// //     for (var c in controllers) {
// //       c.dispose();
// //     }
// //     super.dispose();
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       body: ListView.builder(
// //         itemCount: a.length,
// //         itemBuilder: (context, index) {
// //           return Center(
// //             child: SlideTransition(
// //               position: animations[index],
// //               child: Padding(
// //                 padding: const EdgeInsets.all(8.0),
// //                 child: Text(
// //                   a[index],
// //                   style: const TextStyle(fontSize: 24),
// //                 ),
// //               ),
// //             ),
// //           );
// //         },
// //       ),
// //     );
// //   }
// // }
//
// //
// // class SlideeAnime extends StatefulWidget {
// //   const SlideeAnime({super.key});
// //
// //   @override
// //   State<SlideeAnime> createState() => _SlideeAnimeState();
// // }
// //
// // class _SlideeAnimeState extends State<SlideeAnime> with SingleTickerProviderStateMixin {
// //   late final AnimationController _controller;
// //   late final Animation<Offset> _offsetAnimation;
// //
// //   // late final AnimationController _controller;
// // //   late final Animation<Offset> _offsetAnimation;
// // //
// // //   @override
// // //   void initState() {
// // //     super.initState();
// // //     _controller = AnimationController(
// // //       duration: const Duration(seconds: 2),
// // //       vsync: this,
// // //     );
// // //
// // //     _offsetAnimation = Tween<Offset>(
// // //       begin: const Offset(0.0, 5.0), // Start off-screen to the right
// // //       end: Offset.zero,              // End at the original position (center)
// // //     ).animate(CurvedAnimation(
// // //       parent: _controller,
// // //       curve: Curves.elasticIn,         // Smooth out the slide
// // //     ));
// // //
// // //     _controller.forward(); // Runs the animation once from right to center
// // //   }
// // //
// // //   @override
// // //   void dispose() {
// // //     _controller.dispose(); // Always dispose controller
// // //     super.dispose();
// // //   }
// // //
// //
// //   @override
// //   void initState() {
// //     super.initState();
// //     _controller = AnimationController(
// //       duration: const Duration(seconds: 2),
// //       vsync: this,
// //     );
// //
// //     // Slide in from right, then shake at center
// //     _offsetAnimation = TweenSequence<Offset>([
// //       // Slide from right to center (first 70% of time)
// //       TweenSequenceItem(
// //         tween: Tween<Offset>(
// //           begin: const Offset(5, 0.0),
// //           end: Offset.zero,
// //         ).chain(CurveTween(curve: Curves.elasticIn)),
// //         weight: 70,
// //       ),
// //       // Shake in center (last 30%)
// //       TweenSequenceItem(
// //         tween: Tween<Offset>(
// //           begin: Offset.zero,
// //           end: const Offset(0.3, 0.0),
// //         ),
// //         weight: 5,
// //       ),
// //       TweenSequenceItem(
// //         tween: Tween<Offset>(
// //           begin: const Offset(0.03, 0.0),
// //           end: const Offset(-0.03, 0.0),
// //         ),
// //         weight: 5,
// //       ),
// //       TweenSequenceItem(
// //         tween: Tween<Offset>(
// //           begin: const Offset(-0.03, 0.0),
// //           end: const Offset(0.015, 0.0),
// //         ),
// //         weight: 5,
// //       ),
// //       TweenSequenceItem(
// //         tween: Tween<Offset>(
// //           begin: const Offset(0.015, 0.0),
// //           end: Offset.zero,
// //         ),
// //         weight: 5,
// //       ),
// //     ]).animate(_controller);
// //
// //     _controller.forward();
// //   }
// //
// //   @override
// //   void dispose() {
// //     _controller.dispose(); // Cleanup
// //     super.dispose();
// //   }
// //
// //   List<String> a = [
// //     "guharogh",
// //     "rugargou",
// //     "aouirhgouhrg",
// //     "oaeuirjhgoui",
// //     "oaeirehgoerig"
// //   ];
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       body: ListView.builder(
// //         itemCount: a.length,
// //           itemBuilder: (context,index){
// //         return Center(
// //           child: SlideTransition(
// //             position: _offsetAnimation,
// //             child:  Text("${a[index]}")
// //             ,
// //           ),
// //         );
// //       }
// //       ),
// //     );
// //   }
// // }


void main(){
  runApp(myapp());
}

class chat_doc_only_user_chat {
  int? id;
  int? doctorPhoneNumber;
  int? phoneNumber;
  String? firstName;
  String? lastName;
  String? gender;
  int? age;
  String? email;
  String? location;
  String? userPhoto;
  int? patient;

  chat_doc_only_user_chat(
      {this.id,
        this.doctorPhoneNumber,
        this.phoneNumber,
        this.firstName,
        this.lastName,
        this.gender,
        this.age,
        this.email,
        this.location,
        this.userPhoto,
        this.patient});

  chat_doc_only_user_chat.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    doctorPhoneNumber = json['doctor_phone_number'];
    phoneNumber = json['phone_number'];
    firstName = json['first_name'];
    lastName = json['last_name'];
    gender = json['gender'];
    age = json['age'];
    email = json['email'];
    location = json['location'];
    userPhoto = json['user_photo'];
    patient = json['patient'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['doctor_phone_number'] = this.doctorPhoneNumber;
    data['phone_number'] = this.phoneNumber;
    data['first_name'] = this.firstName;
    data['last_name'] = this.lastName;
    data['gender'] = this.gender;
    data['age'] = this.age;
    data['email'] = this.email;
    data['location'] = this.location;
    data['user_photo'] = this.userPhoto;
    data['patient'] = this.patient;
    return data;
  }
}


class myapp extends StatefulWidget {
  const myapp({super.key});

  @override
  State<myapp> createState() => _myappState();
}

class _myappState extends State<myapp> {

  List<chat_doc_only_user_chat> chat_user_only_doc_chat =[];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _chats_user_only_doc_chat();
  }

  Future<void> _chats_user_only_doc_chat() async{
    String doc_phone_no = "";
    SharedPreferences perf = await SharedPreferences.getInstance();
    setState(() {
      doc_phone_no = perf.getString("doctor_phone_no")??"";
      doc_phone_no = doc_phone_no.replaceFirst("+", "");
    });
    try{
      final response = await http.get(Uri.parse("http://192.168.176.129:8000/booking_doctor/get_chat_doc_only_user_chat/916380642005/"),
          headers: {"Content-Type":"application/json"}
      );
      if(response.statusCode==200){
        List<dynamic> jsonResponse = jsonDecode(response.body);
        setState(() {
          chat_user_only_doc_chat = jsonResponse.map((data)=>chat_doc_only_user_chat.fromJson(data)).toList();
          // isLoading=true;
        });
      }else{
        setState(() {
          print("err in backend");
          // errormessage ="failed to load user_details";
          // isLoading=true;
        });
      }
    }catch(e){
      // errormessage=e.toString();
    }
  }
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Placeholder(),
      ),
    );
  }
}
