import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../../../core/constants/app_colors.dart';
import '../../home/data/tow_provider_model.dart';
import '../../map_selection_location_view.dart';
import '../../orders/logic/orders_cubit.dart';
import '../../orders/model/tow_order_model.dart';
import '../../../root/logic/root_cubit.dart';
import '../../orders/view/orders_view.dart';
import '../logic/tow_cubit.dart';
import '../logic/tow_state.dart';
import '../model/truck_type_model.dart';
import '../widgets/action_card.dart';
import '../widgets/truck_item_card.dart';

class BookingTruckDialog extends StatefulWidget {
  final TowProvider provider;

  const BookingTruckDialog({
    super.key,
    required this.provider,
  });

  @override
  State<BookingTruckDialog> createState() =>
      _BookingTruckDialogState();
}

class _BookingTruckDialogState
    extends State<BookingTruckDialog> {
  bool hasIssue = false;
  bool isUrgent = false;
  String? selectedIssue;
  String? selectedVehicle;
  String paymentMethod = "cash";

  final TextEditingController issueController =
  TextEditingController();

  final List<String> issues = [
    'تعطل المحرك',
    'بنشر إطار',
    'حادث مروري',
    'بطارية فاضية',
    'مشكلة ناقل الحركة',
  ];

  final List<String> vehicleTypes = [
    'سيدان',
    'SUV',
    'بيك أب',
    'فان',
    'دباب',
  ];

  static const List<TruckType> trucks = [
    TruckType('سطحة عادية', Icons.local_shipping_rounded,
        'نقل داخل المدينة'),
    TruckType('سطحة هيدروليك',
        Icons.precision_manufacturing_rounded,
        'للسيارات المنخفضة'),
    TruckType('سحب سيارات',
        Icons.car_crash_rounded, 'للحوادث'),
  ];

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: context.read<TowCubit>(),
      child: Dialog(
        insetPadding: const EdgeInsets.all(16),
        backgroundColor: Colors.transparent,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: Container(
            height: MediaQuery.of(context).size.height * 0.92,
            decoration: BoxDecoration(
              color: const Color(0xFF161A22),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Scaffold(
              backgroundColor: Colors.transparent,
              appBar: AppBar(
                backgroundColor: Colors.transparent,
                elevation: 0,
                centerTitle: true,
                title: const Text(
                  'إتمام الحجز',
                  style:
                  TextStyle(fontWeight: FontWeight.bold),
                ),
                leading: IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () =>
                      Navigator.pop(context),
                ),
              ),

              // ================= BODY =================
              body: BlocBuilder<TowCubit, TowState>(
                builder: (context, state) {
                  final basePrice =
                  (state.price ?? 0).toInt();
                  final urgentFee =
                  isUrgent ? 50 : 0;
                  final total =
                      basePrice + urgentFee;

                  final isFormValid =
                      state.pickupLocation != null &&
                          state.dropoffLocation != null &&
                          state.selectedType != null &&
                          state.selectedDateTime != null &&
                          selectedVehicle != null &&
                          (!hasIssue ||
                              selectedIssue != null);

                  return SingleChildScrollView(
                    padding:
                    const EdgeInsets.all(16),
                    child: Column(
                      children: [

                        /// ================= LOCATIONS =================
                        _sectionCard(
                          "المواقع",
                          Column(
                            children: [
                              ActionCard(
                                icon: Icons.my_location,
                                title:
                                'موقع الاستلام',
                                subtitle: state
                                    .pickupLocation ??
                                    'اختر الموقع',
                                onTap: () async {
                                  final result =
                                  await Navigator
                                      .push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) =>
                                      const MapSelectLocationView(
                                        title:
                                        'حدد موقع الاستلام',
                                      ),
                                    ),
                                  );
                                  if (result != null) {
                                    context
                                        .read<
                                        TowCubit>()
                                        .setPickup(
                                      result['address']
                                      as String,
                                      result['latLng']
                                      as LatLng,
                                    );
                                  }
                                },
                              ),
                              const SizedBox(
                                  height: 10),
                              ActionCard(
                                icon: Icons
                                    .location_on,
                                title:
                                'موقع التسليم',
                                subtitle: state
                                    .dropoffLocation ??
                                    'اختر الموقع',
                                onTap: () async {
                                  final result =
                                  await Navigator
                                      .push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) =>
                                      const MapSelectLocationView(
                                        title:
                                        'حدد موقع التسليم',
                                      ),
                                    ),
                                  );
                                  if (result != null) {
                                    context
                                        .read<
                                        TowCubit>()
                                        .setDropoff(
                                      result['address']
                                      as String,
                                      result['latLng']
                                      as LatLng,
                                    );
                                  }
                                },
                              ),
                            ],
                          ),
                        ),

                        /// ================= VEHICLE =================
                        _sectionCard(
                          "نوع المركبة",
                          DropdownButtonFormField<
                              String>(
                            dropdownColor:
                            const Color(
                                0xFF22262F),
                            decoration:
                            const InputDecoration(
                              hintText:
                              'اختر نوع المركبة',
                              border:
                              OutlineInputBorder(),
                            ),
                            items: vehicleTypes
                                .map(
                                  (e) =>
                                  DropdownMenuItem(
                                    value: e,
                                    child: Text(e),
                                  ),
                            )
                                .toList(),
                            onChanged: (val) =>
                                setState(() {
                                  selectedVehicle =
                                      val;
                                }),
                          ),
                        ),

                        /// ================= TRUCK TYPE =================
                        _sectionCard(
                          "نوع السطحة",
                          Column(
                            children: trucks
                                .map(
                                  (t) =>
                                  TruckItemCard(
                                    truck: t,
                                    isSelected:
                                    state.selectedType ==
                                        t.title,
                                    onTap: () =>
                                        context
                                            .read<
                                            TowCubit>()
                                            .selectType(
                                            t.title),
                                  ),
                            )
                                .toList(),
                          ),
                        ),

                        /// ================= DATE =================
                        _sectionCard(
                          "موعد النقل",
                          ActionCard(
                            icon: Icons
                                .calendar_month,
                            title:
                            "التاريخ والوقت",
                            subtitle: state
                                .selectedDateTime ==
                                null
                                ? "اختر موعد النقل"
                                : DateFormat(
                                'yyyy/MM/dd - hh:mm a')
                                .format(state
                                .selectedDateTime!),
                            onTap: () async {
                              final now =
                              DateTime.now();

                              final date =
                              await showDatePicker(
                                context: context,
                                initialDate:
                                now,
                                firstDate:
                                now,
                                lastDate: now.add(
                                    const Duration(
                                        days:
                                        30)),
                              );

                              if (date ==
                                  null) return;

                              final time =
                              await showTimePicker(
                                context: context,
                                initialTime:
                                TimeOfDay
                                    .now(),
                              );

                              if (time ==
                                  null) return;

                              final selected =
                              DateTime(
                                date.year,
                                date.month,
                                date.day,
                                time.hour,
                                time.minute,
                              );

                              context
                                  .read<
                                  TowCubit>()
                                  .setDateTime(
                                  selected);
                            },
                          ),
                        ),

                        /// ================= ISSUE =================
                        _sectionCard(
                          "تفاصيل العطل",
                          Column(
                            children: [
                              SwitchListTile(
                                value: hasIssue,
                                activeColor:
                                AppColors
                                    .primary,
                                onChanged: (v) {
                                  setState(() {
                                    hasIssue =
                                        v;
                                  });
                                },
                                title: const Text(
                                  'يوجد عطل في السيارة',
                                  style: TextStyle(
                                      color: Colors
                                          .white),
                                ),
                              ),
                              if (hasIssue) ...[
                                const SizedBox(
                                    height: 10),
                                DropdownButtonFormField<
                                    String>(
                                  dropdownColor:
                                  const Color(
                                      0xFF22262F),
                                  decoration:
                                  const InputDecoration(
                                    hintText:
                                    'نوع العطل',
                                    border:
                                    OutlineInputBorder(),
                                  ),
                                  items: issues
                                      .map(
                                        (e) =>
                                        DropdownMenuItem(
                                          value:
                                          e,
                                          child:
                                          Text(
                                              e),
                                        ),
                                  )
                                      .toList(),
                                  onChanged:
                                      (val) =>
                                      setState(
                                            () {
                                          selectedIssue =
                                              val;
                                        },
                                      ),
                                ),
                                const SizedBox(
                                    height: 10),
                                TextField(
                                  controller:
                                  issueController,
                                  maxLines: 3,
                                  decoration:
                                  const InputDecoration(
                                    hintText:
                                    'وصف إضافي',
                                    border:
                                    OutlineInputBorder(),
                                  ),
                                ),
                              ]
                            ],
                          ),
                        ),

                        /// ================= SUMMARY =================
                        _sectionCard(
                          "الملخص",
                          Column(
                            children: [
                              _summaryRow(
                                  "نوع المركبة",
                                  selectedVehicle ??
                                      "-"),
                              _summaryRow(
                                  "نوع السطحة",
                                  state.selectedType ??
                                      "-"),
                              _summaryRow(
                                  "السعر الأساسي",
                                  "$basePrice ر.س"),
                              if (isUrgent)
                                _summaryRow(
                                    "خدمة عاجلة",
                                    "+ 50 ر.س"),
                              const Divider(
                                  color:
                                  Colors
                                      .white24),
                              _summaryRow(
                                  "الإجمالي",
                                  "$total ر.س",
                                  isBold:
                                  true),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),

              // ================= BUTTON =================
              bottomNavigationBar:
              BlocBuilder<TowCubit, TowState>(
                builder: (context, state) {
                  final basePrice =
                  (state.price ?? 0).toInt();
                  final total =
                      basePrice +
                          (isUrgent
                              ? 50
                              : 0);

                  final isFormValid =
                      state.pickupLocation != null &&
                          state.dropoffLocation != null &&
                          state.selectedType != null &&
                          state.selectedDateTime != null &&
                          selectedVehicle != null &&
                          (!hasIssue ||
                              selectedIssue != null);

                  return SafeArea(
                    child: Padding(
                      padding:
                      const EdgeInsets.all(
                          16),
                      child: SizedBox(
                        height: 56,
                        child:
                        ElevatedButton(
                          style:
                          ElevatedButton
                              .styleFrom(
                            backgroundColor:
                            AppColors
                                .primary,
                            shape:
                            RoundedRectangleBorder(
                              borderRadius:
                              BorderRadius
                                  .circular(
                                  14),
                            ),
                          ),
                          onPressed:
                          isFormValid
                              ? () {
                            final order =
                            TowOrder(
                              widget
                                  .provider
                                  .name,
                              id: DateTime.now()
                                  .millisecondsSinceEpoch
                                  .toString(),
                              pickup: state
                                  .pickupLocation!,
                              dropoff: state
                                  .dropoffLocation!,
                              truckType: state
                                  .selectedType!,
                              dateTime: state
                                  .selectedDateTime!,
                              distanceKm:
                              state.distanceKm ??
                                  0,
                              price:
                              total
                                  .toDouble(),
                              status:
                              OrderStatus
                                  .pending,
                              vehicleType:
                              selectedVehicle,
                              hasIssue:
                              hasIssue,
                              issueType:
                              selectedIssue,
                              issueDescription:
                              issueController
                                  .text,
                              isUrgent:
                              isUrgent,
                              paymentMethod:
                              paymentMethod,
                            );

                            context
                                .read<
                                OrdersCubit>()
                                .addOrder(
                                order);

                            Navigator
                                .push(
                              context,
                              MaterialPageRoute(
                                builder:
                                    (_) =>
                                const OrdersView(),
                              ),
                            );

                            context
                                .read<
                                RootCubit>()
                                .changeTab(
                                1);
                          }
                              : null,
                          child:
                          const Text(
                            'تأكيد الطلب',
                            style: TextStyle(
                                fontSize:
                                16,
                                fontWeight:
                                FontWeight
                                    .bold),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _sectionCard(String title, Widget child) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E232D),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 17,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.3,
            ),
          ),
          const SizedBox(height: 8),
          const Divider(
            color: Colors.white12,
            thickness: 1,
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }

  Widget _summaryRow(
      String title,
      String value, {
        bool isBold = false,
      }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 5,
            child: Text(
              title,
              style: TextStyle(
                color: Colors.white60,
                fontSize: 14,
                fontWeight:
                isBold ? FontWeight.bold : FontWeight.w400,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            flex: 5,
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight:
                isBold ? FontWeight.bold : FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

