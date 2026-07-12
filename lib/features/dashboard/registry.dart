import 'package:flutter/widgets.dart';

import '../_shared/module_definitions.dart';
import 'utilities/widget_consumption_trend.dart';
import 'utilities/widget_cost_breakdown.dart';
import 'utilities/widget_ingestion_health.dart';
import 'utilities/widget_meter_summary.dart';

class DashboardModuleRegistration {
  const DashboardModuleRegistration({
    required this.component,
    required this.label,
    required this.order,
    required this.cols,
    required this.section,
  });

  final String component;
  final String label;
  final int order;
  final int cols;
  final String section;
}

class DashboardWidgetRegistration {
  const DashboardWidgetRegistration({
    required this.id,
    required this.component,
    required this.order,
    required this.builder,
    required this.module,
  });

  final String id;
  final String component;
  final int order;
  final Widget Function() builder;
  final HoomiModule module;
}

const utilitiesDashboardModule = DashboardModuleRegistration(
  component: 'Dashboard/Utilities.vue',
  label: 'Energy & Utilities',
  order: 23,
  cols: 4,
  section: 'main',
);

final utilitiesDashboardWidgets = <DashboardWidgetRegistration>[
  DashboardWidgetRegistration(
    id: 'utilities.meterSummary',
    component: 'Dashboard/Utilities/WidgetMeterSummary.vue',
    order: 0,
    builder: () => const WidgetMeterSummary(),
    module: HoomiModule.utilities,
  ),
  DashboardWidgetRegistration(
    id: 'utilities.consumptionTrend',
    component: 'Dashboard/Utilities/WidgetConsumptionTrend.vue',
    order: 1,
    builder: () => const WidgetConsumptionTrend(),
    module: HoomiModule.utilities,
  ),
  DashboardWidgetRegistration(
    id: 'utilities.costBreakdown',
    component: 'Dashboard/Utilities/WidgetCostBreakdown.vue',
    order: 2,
    builder: () => const WidgetCostBreakdown(),
    module: HoomiModule.utilities,
  ),
  DashboardWidgetRegistration(
    id: 'utilities.ingestionHealth',
    component: 'Dashboard/Utilities/WidgetIngestionHealth.vue',
    order: 3,
    builder: () => const WidgetIngestionHealth(),
    module: HoomiModule.utilities,
  ),
];
