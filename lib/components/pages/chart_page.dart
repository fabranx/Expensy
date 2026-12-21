import 'package:expensy/utils/isar_service.dart';
import 'package:graphic/graphic.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:intl/intl.dart';
import 'package:expensy/l10n/app_localizations.dart';

import '../../entities/expense.dart';

const ALL_YEARS = 'Allyears';
const YEAR = 'Annual';
const MONTH = 'Monthly';
const DATE_VISUALIZATION = {
  YEAR: 'y',
  MONTH:'MMMM',
  ALL_YEARS: 'all'
};

enum ChartViewMode {annual, monthly, allYears}


class _ChartEntry {
  final String label;
  final double amount;

  const _ChartEntry({required this.label, required this.amount});
}

class ChartPage extends StatefulWidget {
  final IsarService isarService;
  const ChartPage({super.key, required this.isarService});

  @override
  State<StatefulWidget> createState() => ChartPageState();
}

class ChartPageState extends State<ChartPage> {

  DateTime? stateDate = DateTime.now(); // state for Date field
  String formatVisualization = DATE_VISUALIZATION[YEAR]!;
  ChartViewMode viewMode = ChartViewMode.annual;

  GlobalKey<FormBuilderState> formKey = GlobalKey<FormBuilderState>();

  DateTime startDate = DateTime(DateTime.now().year, 1, 1);
  DateTime endDate = DateTime(DateTime.now().year + 1, 1, 1).subtract(const Duration(days: 1));
  late Stream<List<Expense>> streamExpenses = widget.isarService.streamExpensesDateOldToNew(start: startDate, end: endDate);


  void _updateDateRange(DateTime selectedDate, ChartViewMode mode) {
    if (mode == ChartViewMode.allYears) {
      streamExpenses = widget.isarService.streamExpensesDateOldToNew();
      return;
    }

    if (mode == ChartViewMode.annual) {
      startDate = DateTime(selectedDate.year, 1, 1);
      endDate = DateTime(selectedDate.year + 1, 1, 1)
          .subtract(const Duration(days: 1));
    } else if (mode == ChartViewMode.monthly) {
      startDate = DateTime(selectedDate.year, selectedDate.month, 1);
      endDate = DateTime(selectedDate.year, selectedDate.month + 1, 1)
          .subtract(const Duration(days: 1));
    }
    streamExpenses = widget.isarService.streamExpensesDateOldToNew(start: startDate, end: endDate);
  }

  String _formatLocalizedMonth(DateTime? date, String locale) {
    if (date == null) return '';
    final monthName = DateFormat('MMMM', locale).format(date);
    if (monthName.isEmpty) return monthName;
    return monthName[0].toUpperCase() + monthName.substring(1);
  }


  List<_ChartEntry> _buildEntries(
      List<Expense>? expenses,
      String locale,
      ) {
    late final List<String> labels;
    late final List<double> totals;

    if (viewMode == ChartViewMode.allYears) {
      final Map<int, double> yearlyTotals = {};
      if (expenses != null) {
        for (final exp in expenses) {
          yearlyTotals[exp.date.year] =
              (yearlyTotals[exp.date.year] ?? 0.0) + exp.totalTransaction;
        }
      }
      final sortedYears = yearlyTotals.keys.toList()..sort();
      labels = sortedYears.map((y) => y.toString()).toList();
      totals = sortedYears.map((y) => yearlyTotals[y]!).toList();
    } else {
      final count = viewMode == ChartViewMode.annual ? 12 : endDate.day;
      totals = List<double>.filled(count, 0.0);

      if (expenses != null) {
        for (final exp in expenses) {
          if (viewMode == ChartViewMode.annual) {
            final monthIdx = exp.date.month - 1;
            if (monthIdx >= 0 && monthIdx < count) {
              totals[monthIdx] += exp.totalTransaction;
            }
          } else {
            final dayIdx = exp.date.day - 1;
            if (dayIdx >= 0 && dayIdx < count) {
              totals[dayIdx] += exp.totalTransaction;
            }
          }
        }
      }

      labels = List.generate(count, (index) {
        return viewMode == ChartViewMode.annual
            ? DateFormat.MMM(locale).format(DateTime(stateDate?.year ?? DateTime.now().year, index + 1, 1))
            : (index + 1).toString();
      });
    }

    return List.generate(labels.length, (index) {
      return _ChartEntry(label: labels[index], amount: totals[index]);
    }).reversed.toList();
  }


  @override
  Widget build(BuildContext context,) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.chart),
      ),
      body: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              constraints: const BoxConstraints(maxWidth: 300),
              margin: const EdgeInsets.only(top: 10, bottom: 4),
              padding: const EdgeInsets.only(top: 10, bottom: 10, left: 8, right: 8),
              decoration: BoxDecoration(
                color: Theme.of(context).scaffoldBackgroundColor.withValues(alpha: 0.9),
                borderRadius: const BorderRadius.all(Radius.circular(20)),
                border: Border.all(color: Theme.of(context).colorScheme.inversePrimary),
                boxShadow: [
                  BoxShadow(
                      blurRadius: 2,
                      blurStyle: BlurStyle.normal,
                      color: Theme.of(context).shadowColor.withValues(alpha: 0.3),
                      offset: const Offset(0, 2),
                      spreadRadius: 2
                  ),
                ],
              ),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 8, right: 8, bottom: 0),
                    child: FormBuilderDropdown(
                      decoration: InputDecoration(
                        label: Text(AppLocalizations.of(context)!.graphicView),
                      ),
                      onChanged: (val) {
                        if (val == null || stateDate == null) return;
                        setState(() {
                          viewMode = val;
                          formKey = GlobalKey<FormBuilderState>();
                          _updateDateRange(stateDate!, viewMode);
                        });
                      },
                      name: 'DateVisualization',
                      items: [
                        DropdownMenuItem(
                          value: ChartViewMode.annual,
                          child: Text(AppLocalizations.of(context)!.year),
                        ),
                        DropdownMenuItem(
                          value: ChartViewMode.monthly,
                          child: Text(AppLocalizations.of(context)!.month),
                        ),
                        DropdownMenuItem(
                          value: ChartViewMode.allYears,
                          child: Text(AppLocalizations.of(context)!.allYears),
                        ),
                      ],
                      initialValue: viewMode,
                    ),
                  ),

                  if (viewMode != ChartViewMode.allYears)
                    Padding(
                      padding: const EdgeInsets.only(left: 8, right: 8, top: 5, bottom: 10),
                      child: FormBuilderDateTimePicker(
                        key: formKey,
                        format: DateFormat(viewMode == ChartViewMode.monthly ? 'MMMM' : 'y', Localizations.localeOf(context).languageCode),
                        inputType: InputType.date,
                        name: 'Date',
                        initialDatePickerMode: viewMode == ChartViewMode.monthly
                            ? DatePickerMode.day
                            : DatePickerMode.year,
                        initialValue: stateDate,
                        onChanged: (date) {
                          if (date == null) return;
                          setState(() {
                            stateDate = date;
                            _updateDateRange(stateDate!, viewMode);
                          });
                        },
                        decoration: InputDecoration(
                          labelText: AppLocalizations.of(context)!.dateLabel,
                          suffixIcon: const Icon(Icons.calendar_month),
                        ),
                        validator: FormBuilderValidators.compose([
                          FormBuilderValidators.required(),
                          FormBuilderValidators.dateTime(errorText: AppLocalizations.of(context)!.dateErrorMessage),
                        ]),
                      ),
                    ),

                ],
              ),
            ),

            StreamBuilder(
              stream: streamExpenses,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(
                    child: SpinKitDoubleBounce(
                      size: 20,
                      color: Colors.blueGrey,
                    ),
                  );
                } else if (snapshot.hasError) {
                  return Center(
                      child: Text(AppLocalizations.of(context)!.genericError)
                  );
                } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return Center(
                    child: Text(AppLocalizations.of(context)!.noData),
                  );
                } else {
                  final expensesList = snapshot.data;
                  Map<String, List<Expense>> currenciesExpenses = {};
                  for(Expense expense in expensesList!) {
                    if (currenciesExpenses.containsKey(expense.currency)) {
                      currenciesExpenses[expense.currency]?.add(expense);
                    } else {
                      currenciesExpenses[expense.currency] = [expense];
                    }
                  }

                  return ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: currenciesExpenses.keys.length,
                    itemBuilder: (BuildContext context, int index) {
                      String keyCurrency = currenciesExpenses.keys.elementAt(index);
                      List<Expense>? expensePerCurrency = currenciesExpenses[keyCurrency];
                      final entries = _buildEntries(expensePerCurrency, Localizations.localeOf(context).languageCode);
                      final totalForPeriod = entries.fold<double>(0.0, (sum, entry) => sum + entry.amount);
                      final formattedTotal = NumberFormat.simpleCurrency(locale: Localizations.localeOf(context).languageCode, name: keyCurrency).format(totalForPeriod);
                      final formattedMonth = _formatLocalizedMonth(stateDate, Localizations.localeOf(context).languageCode);

                      final double chartHeight = (entries.length * 36.0 + 48.0).clamp(240.0, 1300.0);

                      final String headerText = switch (viewMode) {
                        ChartViewMode.annual => "${AppLocalizations.of(context)!.expensesIn} $keyCurrency ${AppLocalizations.of(context)!.year} ${stateDate?.year ?? ''}",
                        ChartViewMode.monthly => "${AppLocalizations.of(context)!.expensesIn} $keyCurrency - $formattedMonth ${stateDate?.year ?? ''}",
                        ChartViewMode.allYears => "${AppLocalizations.of(context)!.expensesIn} $keyCurrency",
                      };


                      return Padding(
                        padding: const EdgeInsets.only(top: 10, bottom: 10, left: 4, right: 4),

                        child: Align(
                          alignment: Alignment.center,
                          child: Container(
                            constraints: const BoxConstraints(maxWidth: 450),
                            decoration: BoxDecoration(
                              color: Theme.of(context).scaffoldBackgroundColor.withValues(alpha: 0.9),
                              borderRadius: const BorderRadius.all(Radius.circular(20)),
                              boxShadow: [
                                BoxShadow(
                                    blurRadius: 2,
                                    blurStyle: BlurStyle.normal,
                                    color: Theme.of(context).shadowColor.withValues(alpha: 0.3),
                                    offset: const Offset(0, 2),
                                    spreadRadius: 2
                                ),
                              ],
                            ),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(top: 12, left: 16, right: 16, bottom: 4),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        headerText,
                                        style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
                                      ),
                                      Text(
                                        formattedTotal,
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 15,
                                          color: Theme.of(context).colorScheme.primary,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  height: chartHeight,
                                  width: double.infinity,
                                  child: _buildHorizontalBarChart(
                                    entries: entries,
                                    currency: keyCurrency,
                                    locale: Localizations.localeOf(context).languageCode,
                                  ),
                                ),
                              ],
                            )
                          ),
                        )
                      );
                    }
                  );
                }
              }
            )
          ],
        ),
      ),
    );
  }

  Widget _buildHorizontalBarChart({
    required List<_ChartEntry> entries,
    required String currency,
    required String locale,
  }) {
    final currencyFormatter = NumberFormat.simpleCurrency(locale: locale, name: currency);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryColor = Theme.of(context).colorScheme.primary;
    final labelColor = Theme.of(context).colorScheme.tertiary;

    // Background bar color
    final trackColor = isDark
        ? Colors.black.withValues(alpha: 0.45)
        : Colors.grey.shade200;

    final maxAmount = entries.fold<double>(0.0, (maxVal, item) => item.amount > maxVal ? item.amount : maxVal,);
    final trackCeiling = maxAmount > 0 ? maxAmount : 1.0;

    final barShape = ShapeEncode(
      value: RectShape(
        borderRadius: BorderRadius.circular(6)
      )
    );

    return Padding(
      padding: const EdgeInsets.only(left: 12, right: 16, top: 8, bottom: 8),
      child: Chart(
        data: entries,
        variables: {
          'label': Variable(
            accessor: (_ChartEntry d) => d.label,
          ),
          'amount': Variable(
            accessor: (_ChartEntry d) => d.amount,
            scale: LinearScale(min: 0, max: trackCeiling),
          ),
          'track': Variable(
            accessor: (_ChartEntry _) => trackCeiling,
            scale: LinearScale(min: 0, max: trackCeiling),
          ),
        },
        coord: RectCoord(transposed: true),
        marks: [
          IntervalMark(
            position: Varset('label') * Varset('track'),
            color: ColorEncode(
              value: trackColor,
            ),
            size: SizeEncode(value: 14),
            shape: barShape
          ),

          // Main Bar
          IntervalMark(
            position: Varset('label') * Varset('amount'),
            color: ColorEncode(
              value: primaryColor,
              updaters: {
                'tap': {
                  true: (color) => primaryColor.withValues(alpha: 0.8),
                },
              },
            ),
            size: SizeEncode(value: 14),
            shape: barShape,
            transition: Transition(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeOut,
            ),
          ),
        ],
        axes: [
          AxisGuide(
            label: LabelStyle(
              offset: const Offset(-10, 0),
              textStyle: TextStyle(
                color: labelColor,
                fontWeight: FontWeight.w600,
                fontSize: 12,
              ),
            ),
          ),
          AxisGuide(
            label: null,
            line: null,
            tickLine: null,
          ),
        ],
        selections: {
          'tap': PointSelection(dim: Dim.x),
        },
        tooltip: TooltipGuide(
          followPointer: [true, true],
          renderer: (size, anchor, selectedTuples) {
            if (selectedTuples.isEmpty) return [];
            final tuple = selectedTuples.values.first;
            final labelText = tuple['label']?.toString() ?? '';
            final amountNum = (tuple['amount'] as num?)?.toDouble() ?? 0.0;
            final formatted = currencyFormatter.format(amountNum);
            final text = '$labelText: $formatted';

            // Tooltip
            const horizontalPadding = 12.0;
            const boxHeight = 28.0;
            final estimatedWidth = (text.length * 7.2 + horizontalPadding * 2).clamp(70.0, size.width - 16.0);

            final left = (anchor.dx - estimatedWidth / 2).clamp(4.0, (size.width - estimatedWidth - 4.0).clamp(4.0, size.width));
            final top = (anchor.dy - boxHeight - 10).clamp(4.0, (size.height - boxHeight - 4.0).clamp(4.0, size.height));

            return [
              RectElement(
                rect: Rect.fromLTWH(left, top, estimatedWidth, boxHeight),
                borderRadius: const BorderRadius.all(Radius.circular(6)),
                style: PaintStyle(
                  fillColor: const Color(0xFF14171A).withValues(alpha: 0.95),
                ),
              ),
              LabelElement(
                text: text,
                anchor: Offset(left + horizontalPadding, top + boxHeight / 2),
                style: LabelStyle(
                  align: Alignment.centerRight,
                  textStyle: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ];
          },
        ),
      ),
    );
  }
}