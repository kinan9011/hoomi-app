// ToDO: Not needed now
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:go_router/go_router.dart';
//
// import '../../../core/routing/app_router.dart';
// import '../../../core/theme/hoomi_colors.dart';
// import '../../../core/theme/hoomi_spacing.dart';
// import '../../../core/widgets/empty_state_view.dart';
// import '../../../core/widgets/error_view.dart';
// import '../../../core/widgets/loading_view.dart';
// import '../data/food_by_location_provider.dart';
//
// class FoodByLocationScreen extends ConsumerWidget {
//   const FoodByLocationScreen({super.key});
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final async = ref.watch(foodByLocationProvider);
//     final colors = Theme.of(context).extension<HoomiColors>()!;
//
//     return Scaffold(
//       appBar: AppBar(title: const Text('Items by location')),
//       body: async.when(
//         loading: () => const LoadingView(message: 'Loading locations...'),
//         error: (_, __) => ErrorView(
//           message: 'Could not load locations.',
//           onRetry: () => ref.invalidate(foodByLocationProvider),
//         ),
//         data: (groups) {
//           if (groups.isEmpty) {
//             return const EmptyStateView(
//               icon: Icons.place_outlined,
//               title: 'No locations in use yet.',
//             );
//           }
//           return RefreshIndicator(
//             onRefresh: () async => ref.invalidate(foodByLocationProvider),
//             child: ListView.separated(
//               padding: const EdgeInsets.all(HoomiSpacing.md),
//               itemCount: groups.length,
//               separatorBuilder: (_, __) =>
//                   Divider(height: 1, color: colors.hairlineSoft),
//               itemBuilder: (_, i) {
//                 final group = groups[i];
//                 final hasLocation = group.locationName.isNotEmpty;
//                 return ListTile(
//                   leading: const Icon(Icons.place_outlined),
//                   title: Text(
//                     hasLocation ? group.locationName : 'No Location',
//                   ),
//                   trailing: Text('${group.count} items'),
//                   onTap: () {
//                     final qs = hasLocation
//                         ? {'locationId': group.locationId}
//                         : {'noLocation': 'true'};
//                     context.push(
//                       '${Routes.pantryFood_}?${Uri(queryParameters: qs).query}',
//                     );
//                   },
//                 );
//               },
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
