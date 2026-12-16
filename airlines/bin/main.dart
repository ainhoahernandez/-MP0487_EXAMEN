import 'dart:io'; // Required to capture user keyboard input via stdin
import 'package:airlines/src/internal.dart';
import 'package:airlines/src/constants.dart';
//primer commit
void main() {
  // Initialize airline data collections
  List<Flight> flights = [
    Flight(
      id: AppConstants.flight1Id,
      flightNumber: AppConstants.flight1Number,
      departure: AppConstants.flight1From,
      destination: AppConstants.flight1To,
      departureTime: DateTime.now().add(Duration(hours: 2)),
      arrivalTime: DateTime.now().add(Duration(hours: 3, minutes: 30)),
      availableSeats: AppConstants.flight1Seats,
      ticketPrice: AppConstants.flight1Price,
      status: AppConstants.flightStatusOnTime,
      airline: AppConstants.flight1Airline,
    ),
    Flight(
      id: AppConstants.flight2Id,
      flightNumber: AppConstants.flight2Number,
      departure: AppConstants.flight2From,
      destination: AppConstants.flight2To,
      departureTime: DateTime.now().add(Duration(hours: 4)),
      arrivalTime: DateTime.now().add(Duration(hours: 5, minutes: 15)),
      availableSeats: AppConstants.flight2Seats,
      ticketPrice: AppConstants.flight2Price,
      status: AppConstants.flightStatusDelayed,
      airline: AppConstants.flight2Airline,
    ),
    Flight(
      id: AppConstants.flight3Id,
      flightNumber: AppConstants.flight3Number,
      departure: AppConstants.flight3From,
      destination: AppConstants.flight3To,
      departureTime: DateTime.now().add(Duration(hours: 6)),
      arrivalTime: DateTime.now().add(Duration(hours: 7, minutes: 45)),
      availableSeats: AppConstants.flight3Seats,
      ticketPrice: AppConstants.flight3Price,
      status: AppConstants.flightStatusOnTime,
      airline: AppConstants.flight3Airline,
    ),
    Flight(
      id: AppConstants.flight4Id,
      flightNumber: AppConstants.flight4Number,
      departure: AppConstants.flight4From,
      destination: AppConstants.flight4To,
      departureTime: DateTime.now().add(Duration(hours: 8)),
      arrivalTime: DateTime.now().add(Duration(hours: 9, minutes: 20)),
      availableSeats: AppConstants.flight4Seats,
      ticketPrice: AppConstants.flight4Price,
      status: AppConstants.flightStatusOnTime,
      airline: AppConstants.flight4Airline,
    ),
  ];

  List<Booking> bookings = [
    Booking(
      id: 5001,
      flightId: 1,
      passengerName: 'John Smith',
      passengerEmail: 'john@example.com',
      seatNumber: '12A',
      totalPrice: 89.99,
      bookingStatus: AppConstants.bookingStatusConfirmed,
      bookingDate: DateTime.now().subtract(Duration(days: 5)),
    ),
    Booking(
      id: 5002,
      flightId: 2,
      passengerName: 'Maria Garcia',
      passengerEmail: 'maria@example.com',
      seatNumber: '8C',
      totalPrice: 59.99,
      bookingStatus: AppConstants.bookingStatusConfirmed,
      bookingDate: DateTime.now().subtract(Duration(days: 3)),
    ),
  ];

  List<Passenger> passengers = [
    Passenger(
      id: 201,
      name: 'John Smith',
      email: 'john@example.com',
      passportNumber: 'JK123456',
      dateOfBirth: '1990-05-15',
      nationality: 'USA',
      bookingIds: [5001],
    ),
    Passenger(
      id: 202,
      name: 'Maria Garcia',
      email: 'maria@example.com',
      passportNumber: 'MG789012',
      dateOfBirth: '1988-03-22',
      nationality: 'Spain',
      bookingIds: [5002],
    ),
  ];

  bool isRunning = true;
  int nextBookingId = 5003;

  print(AppConstants.welcomeMessage);

  // Main menu loop
  while (isRunning) {
    print('\n${AppConstants.mainMenuTitle}');
    print(AppConstants.menuOption1);
    print(AppConstants.menuOption2);
    print(AppConstants.menuOption3);
    print(AppConstants.menuOption4);
    print(AppConstants.menuOption5);
    print(AppConstants.menuOption6);
    stdout.write(AppConstants.menuPrompt);

    String? input = stdin.readLineSync();

    switch (input) {
      case '1':
        viewAvailableFlights(flights);
        break;

      case '2':
        nextBookingId = bookFlight(flights, bookings, passengers, nextBookingId);
        break;

      case '3':
        viewDelayedFlights(flights);
        break;

      case '4':
        cancelBooking(bookings, flights);
        break;

      case '5':
        viewPassengerBookings(bookings, flights, passengers);
        break;

      case '6':
        print(AppConstants.sessionExitMessage);
        isRunning = false;
        break;

      default:
        print(AppConstants.invalidMenuChoiceError);
    }
  }
}

// Menu option methods

/// Displays all available flights
void viewAvailableFlights(List<Flight> flights) {
  print('\n${AppConstants.flightsTitle}');
  if (flights.isEmpty) {
    print(AppConstants.noFlightsMessage);
  } else {
    for (var flight in flights) {
      print(flight);
      break;
    }
  }
  print(AppConstants.flightsSeparator);
}

/// Books a flight for a passenger
int bookFlight(List<Flight> flights, List<Booking> bookings, List<Passenger> passengers, int nextBookingId) {
  print('\n${AppConstants.bookingTitle}');

  stdout.write(AppConstants.enterFlightIdPrompt);
  String? flightInput = stdin.readLineSync();
  int? flightId = validateFlightId(flightInput, flights);

  if (flightId == null) {
    print(AppConstants.invalidFlightIdError);
    return nextBookingId;
  }

  Flight? selectedFlight = findFlightById(flights, flightId);
  if (selectedFlight == null || !isFlightAvailable(selectedFlight)) {
    print(AppConstants.flightNotAvailableError);
    return nextBookingId;
  }

  stdout.write(AppConstants.enterPassengerNamePrompt);
  String? passengerName = stdin.readLineSync() ?? 'Unknown Passenger';

  stdout.write(AppConstants.enterPassengerEmailPrompt);
  String? passengerEmail = stdin.readLineSync() ?? 'noemail@example.com';

  stdout.write(AppConstants.enterSeatNumberPrompt);
  String? seatNumber = stdin.readLineSync() ?? '1A';

  // Check if passenger exists, if not create one
  int passengerId = 0;
  Passenger? existingPassenger = passengers.firstWhere(
    (p) => p.email == passengerEmail,
    orElse: () => Passenger(
      id: 0,
      name: '',
      email: '',
      passportNumber: '',
      dateOfBirth: '',
      nationality: '',
      bookingIds: [],
    ),
  );

  if (existingPassenger.id == 0) {
    // Create new passenger
    passengerId = passengers.isEmpty ? 201 : passengers.last.id + 1;
    Passenger newPassenger = Passenger(
      id: passengerId,
      name: passengerName,
      email: passengerEmail,
      passportNumber: 'UNKNOWN',
      dateOfBirth: 'TBD',
      nationality: 'TBD',
      bookingIds: [nextBookingId],
    );
    passengers.add(newPassenger);
  } else {
    passengerId = existingPassenger.id;
    existingPassenger.bookingIds.add(nextBookingId);
  }

  // Create booking
  Booking newBooking = Booking(
    id: nextBookingId,
    flightId: flightId,
    passengerName: passengerName,
    passengerEmail: passengerEmail,
    seatNumber: seatNumber,
    totalPrice: selectedFlight.ticketPrice,
    bookingStatus: AppConstants.bookingStatusConfirmed,
    bookingDate: DateTime.now(),
  );

  bookings.add(newBooking);
  selectedFlight.availableSeats -= 1; // Decrease available seats

  print(AppConstants.bookingCreatedSuccess.replaceFirst('{0}', newBooking.id.toString()));
  print('Flight: ${selectedFlight.flightNumber} | Passenger: $passengerName | Seat: $seatNumber | Price: \$${selectedFlight.ticketPrice}');

  return nextBookingId + 1;
}

/// Displays all delayed flights
void viewDelayedFlights(List<Flight> flights) {
  print('\n${AppConstants.delayedFlightsTitle}');
  List<Flight> delayedFlights = getDelayedFlights(flights);

  if (delayedFlights.isEmpty) {
    print(AppConstants.noDelayedFlightsMessage);
  } else {
    for (var flight in delayedFlights) {
      print(flight);
    }
  }
  print(AppConstants.flightsSeparator);
}

/// Cancels a booking
void cancelBooking(List<Booking> bookings, List<Flight> flights) {
  print('\n--- Cancel a Booking ---');

  stdout.write(AppConstants.enterBookingIdPrompt);
  String? bookingInput = stdin.readLineSync();
  int? bookingId = int.tryParse(bookingInput ?? '');

  if (bookingId == null) {
    print(AppConstants.invalidBookingIdError);
    return;
  }

  Booking? bookingToCancel = findBookingById(bookings, bookingId);
  if (bookingToCancel == null) {
    print(AppConstants.invalidBookingIdError);
    return;
  }

  // Update booking status
  bookings[bookings.indexOf(bookingToCancel)] = Booking(
    id: bookingToCancel.id,
    flightId: bookingToCancel.flightId,
    passengerName: bookingToCancel.passengerName,
    passengerEmail: bookingToCancel.passengerEmail,
    seatNumber: bookingToCancel.seatNumber,
    totalPrice: bookingToCancel.totalPrice,
    bookingStatus: AppConstants.bookingStatusCancelled,
    bookingDate: bookingToCancel.bookingDate,
  );

  // Restore available seats
  Flight? flight = findFlightById(flights, bookingToCancel.flightId);
  if (flight != null) {
    flight.availableSeats += 1;
  }

  print(AppConstants.bookingCancelledSuccess.replaceFirst('{0}', bookingId.toString()));
  print('Refund amount: \$${bookingToCancel.totalPrice}');
}

/// Displays bookings for a specific passenger
void viewPassengerBookings(List<Booking> bookings, List<Flight> flights, List<Passenger> passengers) {
  print('\n--- View My Bookings ---');

  stdout.write('Enter your email address: ');
  String? email = stdin.readLineSync() ?? '';

  Passenger? passenger = passengers.firstWhere(
    (p) => p.name == email,
    orElse: () => Passenger(
      id: 0,
      name: '',
      email: '',
      passportNumber: '',
      dateOfBirth: '',
      nationality: '',
      bookingIds: [],
    ),
  );

  if (passenger.id == 0) {
    print('--> [Error] No passenger found with this email.');
    return;
  }

  print('\nBookings for ${passenger.name}:');
  print(AppConstants.bookingsSeparator);

  if (passenger.bookingIds.isEmpty) {
    print(AppConstants.noBookingsMessage);
  } else {
    for (int bookingId in passenger.bookingIds) {
      Booking? booking = findBookingById(bookings, bookingId);
      if (booking != null) {
        Flight? flight = findFlightById(flights, booking.flightId);
        if (flight != null) {
          print('Booking #${booking.id} | Flight: ${flight.flightNumber} (${flight.airline}) | ${flight.departure} → ${flight.destination} | Seat: ${booking.seatNumber} | Status: ${booking.bookingStatus}');
        }
      }
    }
  }
  print(AppConstants.bookingsSeparator);
}
