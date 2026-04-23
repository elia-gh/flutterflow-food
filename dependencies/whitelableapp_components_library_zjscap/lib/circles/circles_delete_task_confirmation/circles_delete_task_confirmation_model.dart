import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'circles_delete_task_confirmation_widget.dart'
    show CirclesDeleteTaskConfirmationWidget;
import 'package:carousel_slider/carousel_slider.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class CirclesDeleteTaskConfirmationModel
    extends FlutterFlowModel<CirclesDeleteTaskConfirmationWidget> {
  ///  Local state fields for this component.

  String? selectedAction;

  List<String> month = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December'
  ];
  void addToMonth(String item) => month.add(item);
  void removeFromMonth(String item) => month.remove(item);
  void removeAtIndexFromMonth(int index) => month.removeAt(index);
  void insertAtIndexInMonth(int index, String item) =>
      month.insert(index, item);
  void updateMonthAtIndex(int index, Function(String) updateFn) =>
      month[index] = updateFn(month[index]);

  List<String> day = [
    '1',
    '2',
    '3',
    '4',
    '5',
    '6',
    '7',
    '8',
    '9',
    '10',
    '11',
    '12',
    '13',
    '14',
    '15',
    '16',
    '17',
    '18',
    '19',
    '20',
    '21',
    '22',
    '23',
    '24',
    '25',
    '26',
    '27',
    '28',
    '29',
    '30',
    '31'
  ];
  void addToDay(String item) => day.add(item);
  void removeFromDay(String item) => day.remove(item);
  void removeAtIndexFromDay(int index) => day.removeAt(index);
  void insertAtIndexInDay(int index, String item) => day.insert(index, item);
  void updateDayAtIndex(int index, Function(String) updateFn) =>
      day[index] = updateFn(day[index]);

  List<String> year = ['2025', '2024', '2023', '2022', '2021', '2020'];
  void addToYear(String item) => year.add(item);
  void removeFromYear(String item) => year.remove(item);
  void removeAtIndexFromYear(int index) => year.removeAt(index);
  void insertAtIndexInYear(int index, String item) => year.insert(index, item);
  void updateYearAtIndex(int index, Function(String) updateFn) =>
      year[index] = updateFn(year[index]);

  String? selectedMonth;

  String? selectedDay;

  String? selectedYear;

  ///  State fields for stateful widgets in this component.

  // State field(s) for Carousel widget.
  CarouselSliderController? carouselController1;
  int carouselCurrentIndex1 = 0;

  // State field(s) for Carousel widget.
  CarouselSliderController? carouselController2;
  int carouselCurrentIndex2 = 0;

  // State field(s) for Carousel widget.
  CarouselSliderController? carouselController3;
  int carouselCurrentIndex3 = 0;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
