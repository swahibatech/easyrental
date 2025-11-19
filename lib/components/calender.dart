import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

/// A page that displays a calendar.
///
/// This widget is a stateful widget that displays a calendar using the
/// [TableCalendar] widget. It allows the user to view the calendar and
/// select a date.
class CalendarPage extends StatefulWidget {
  @override
  /// Creates the mutable state for this widget.
  _CalendarPageState createState() => _CalendarPageState();
}

class _CalendarPageState extends State<CalendarPage> {
  /// The currently focused day in the calendar.
  late DateTime _focusedDay;

  /// The first day that can be selected in the calendar.
  late DateTime _firstDay;

  /// The last day that can be selected in the calendar.
  late DateTime _lastDay;

  @override
  /// Initializes the state of the widget.
  void initState() {
    super.initState();
    _focusedDay = DateTime.now();
    _firstDay =
        DateTime.utc(_focusedDay.year - 1, _focusedDay.month, _focusedDay.day);
    _lastDay =
        DateTime.utc(_focusedDay.year + 1, _focusedDay.month, _focusedDay.day);
  }

  @override
  /// Builds the widget tree for the [CalendarPage].
  ///
  /// This method returns a [Scaffold] that contains a [TableCalendar] widget.
  /// The calendar displays the days of the month and allows the user to
  /// select a date.
  ///
  /// The [context] parameter is the build context for this widget.
  ///
  /// Returns a [Widget] that represents the calendar page.
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Calendar'),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TableCalendar(
              focusedDay: _focusedDay,
              firstDay: _firstDay,
              lastDay: _lastDay,
            ),
            // Add other widgets or functionalities below
          ],
        ),
      ),
    );
  }

}
