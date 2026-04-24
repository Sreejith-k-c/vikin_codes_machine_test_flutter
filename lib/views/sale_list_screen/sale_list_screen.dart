import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:vikin_codes_machine_test_flutter/common/constants/app_constants.dart';
import 'package:vikin_codes_machine_test_flutter/common/constants/asset_constants.dart';
import 'package:vikin_codes_machine_test_flutter/common/constants/nav_key.dart';
import 'package:vikin_codes_machine_test_flutter/common/constants/route_names.dart';
import 'package:vikin_codes_machine_test_flutter/common/themes/color_constants.dart';
import 'package:vikin_codes_machine_test_flutter/models/sales_model/sales_items_model.dart'; // 👈 import your model

class SalesListScreen extends StatefulWidget {
  static const String routeName = RouteNames.salelistScreen;

  const SalesListScreen({super.key});

  @override
  State<SalesListScreen> createState() => _SalesListScreenState();
}

class _SalesListScreenState extends State<SalesListScreen> {
  List<Map<String, dynamic>> _allSales = [];
  List<Map<String, dynamic>> _filteredSales = [];

  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _allSales = List.from(SalesItemsModel.salesList);
    _filteredSales = List.from(_allSales);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String query) {
    setState(() {
      if (query.trim().isEmpty) {
        _filteredSales = List.from(_allSales);
      } else {
        final lower = query.toLowerCase();
        _filteredSales = _allSales.where((sale) {
          final voucher = (sale['VoucherNo'] ?? '').toString().toLowerCase();
          final customer = (sale['CustomerName'] ?? '')
              .toString()
              .toLowerCase();
          final status = (sale['Status'] ?? '').toString().toLowerCase();
          return voucher.contains(lower) ||
              customer.contains(lower) ||
              status.contains(lower);
        }).toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: ColorTheme.black,
      appBar: AppBar(
        backgroundColor: ColorTheme.black,
        elevation: 0,
        leading: InkWell(
          onTap: Navigator.of(context).pop,
          child: Icon(Icons.arrow_back_rounded, color: ColorTheme.white),
        ),
        title: Text(
          AppConstants.invoices,
          style: GoogleFonts.poppins(
            color: ColorTheme.white,
            fontSize: AppConstants.fontSize_16,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      body: Column(
        children: [
          Divider(
            color: ColorTheme.blueLine,
            height: AppConstants.height_1,
            thickness: 1,
          ),

          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: AppConstants.padding_15,
              vertical: AppConstants.padding_10,
            ),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    height: screenHeight * 0.06,
                    padding: EdgeInsets.symmetric(
                      horizontal: AppConstants.padding_15,
                    ),
                    decoration: BoxDecoration(
                      color: ColorTheme.textfieldBlue,
                      borderRadius: BorderRadius.circular(
                        AppConstants.borderRadius_8,
                      ),
                      border: Border.all(color: ColorTheme.blueLine),
                    ),
                    child: Row(
                      children: [
                        Image.asset(
                          AssetConstants.searchIcon,
                          height: AppConstants.height_20,
                          width: AppConstants.width_20,
                        ),
                        SizedBox(width: AppConstants.width_10),
                        Expanded(
                          child: TextField(
                            controller: _searchController,
                            onChanged: _onSearchChanged,
                            textAlignVertical: TextAlignVertical.center,
                            style: GoogleFonts.poppins(
                              color: ColorTheme.white,
                              fontSize: AppConstants.fontSize_15,
                              fontWeight: FontWeight.w400,
                            ),
                            decoration: InputDecoration(
                              hintText: AppConstants.search,
                              hintStyle: GoogleFonts.poppins(
                                color: ColorTheme.greyFive,
                                fontSize: AppConstants.fontSize_15,
                                fontWeight: FontWeight.w400,
                              ),
                              border: InputBorder.none,
                              isDense: true,
                              contentPadding: EdgeInsets.symmetric(vertical: 0),
                              suffixIcon: _searchController.text.isNotEmpty
                                  ? GestureDetector(
                                      onTap: () {
                                        _searchController.clear();
                                        _onSearchChanged('');
                                      },
                                      child: Icon(
                                        Icons.close,
                                        color: ColorTheme.greyFive,
                                        size: AppConstants.size_20,
                                      ),
                                    )
                                  : null,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                SizedBox(width: AppConstants.width_10),

                GestureDetector(
                  onTap: () {
                    navigatorKey.currentState?.pushNamed(
                      RouteNames.filterScreen,
                    );
                  },
                  child: Container(
                    height: screenHeight * 0.06,
                    padding: EdgeInsets.symmetric(
                      horizontal: AppConstants.padding_15,
                    ),
                    decoration: BoxDecoration(
                      color: ColorTheme.bluefilterBox,
                      borderRadius: BorderRadius.circular(
                        AppConstants.borderRadius_8,
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.filter_list,
                          color: ColorTheme.blueFilter,
                          size: AppConstants.size_20,
                        ),
                        SizedBox(width: AppConstants.width_6),
                        Text(
                          AppConstants.addFilters,
                          style: GoogleFonts.poppins(
                            color: ColorTheme.white,
                            fontSize: AppConstants.fontSize_15,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          Divider(
            color: ColorTheme.blueLine,
            height: AppConstants.height_1,
            thickness: 1,
          ),

          SizedBox(height: AppConstants.height_4),

          Expanded(
            child: _filteredSales.isEmpty
                ? Center(
                    child: Text(
                      AppConstants.nodataFound,
                      style: GoogleFonts.poppins(
                        color: ColorTheme.greyFive,
                        fontSize: AppConstants.fontSize_14,
                      ),
                    ),
                  )
                : ListView.builder(
                    padding: EdgeInsets.symmetric(
                      horizontal: AppConstants.padding_15,
                    ),
                    itemCount: _filteredSales.length,
                    itemBuilder: (context, index) {
                      final sale = _filteredSales[index];
                      return Column(
                        children: [
                          _invoiceItem(
                            invoiceNo: sale['VoucherNo'] ?? '',
                            customerName: sale['CustomerName'] ?? '',
                            amount:
                                sale['GrandTotal_Rounded']?.toStringAsFixed(
                                  2,
                                ) ??
                                '0.00',
                            status: sale['Status'] ?? '',
                          ),
                          _fadeDivider(),
                        ],
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _fadeDivider() {
    return Container(
      height: 1,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            ColorTheme.transparent,
            ColorTheme.blueLine,
            ColorTheme.transparent,
          ],
          stops: [0.0, 0.5, 1.0],
        ),
      ),
    );
  }

  Widget _invoiceItem({
    required String invoiceNo,
    required String customerName,
    required String amount,
    required String status,
  }) {
    Color statusColor;

    switch (status) {
      case AppConstants.pending:
        statusColor = ColorTheme.red;
        break;
      case AppConstants.invoiced:
        statusColor = ColorTheme.textBlueTwo;
        break;
      case AppConstants.cancelled:
        statusColor = ColorTheme.greySix;
        break;
      default:
        statusColor = ColorTheme.white;
    }

    return Padding(
      padding: EdgeInsets.symmetric(vertical: AppConstants.padding_15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    AppConstants.hash,
                    style: GoogleFonts.poppins(
                      color: ColorTheme.greyFive,
                      fontSize: AppConstants.fontSize_13,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  Text(
                    invoiceNo,
                    style: GoogleFonts.poppins(
                      color: ColorTheme.white,
                      fontSize: AppConstants.fontSize_13,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
              SizedBox(height: AppConstants.height_4),
              Text(
                customerName,
                style: GoogleFonts.poppins(
                  color: ColorTheme.white,
                  fontSize: AppConstants.fontSize_14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),

          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                status,
                style: GoogleFonts.poppins(
                  color: statusColor,
                  fontSize: AppConstants.fontSize_13,
                  fontWeight: FontWeight.w400,
                ),
              ),
              SizedBox(height: AppConstants.height_4),
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: AppConstants.sarDot,
                      style: GoogleFonts.poppins(
                        color: ColorTheme.greySeven,
                        fontSize: AppConstants.fontSize_12,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    TextSpan(
                      text: amount,
                      style: GoogleFonts.poppins(
                        color: ColorTheme.white,
                        fontSize: AppConstants.fontSize_14,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
