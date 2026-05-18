import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'style/app_color.dart';
import 'style/app_typography.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  TextEditingController fieldEditingController = TextEditingController();
  FocusNode fieldFocusNode = FocusNode();

  String originalNum = "",
      reverseNum = "",
      diffNum = "",
      fizzBuzz2 = "",
      fibonancciOriginal = "",
      fibonancciResult = "";
  bool showResult = false;

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    fieldEditingController.dispose();
    fieldFocusNode.dispose();
    super.dispose();
  }

  void _calculateDifference() {
    String input = fieldEditingController.text;

    if (input.isEmpty) {
      setState(() {
        showResult = false;
      });
      return;
    }
    int num1 = int.parse(input);
    String reversedStr = num1.toString().split('').reversed.join();
    int num2 = int.parse(reversedStr);

    int difference = (num1 - num2).abs();
    String resultFizzBuzz = "";

    if (difference % 3 == 0 && difference % 5 == 0) {
      if (difference > 3 || difference > 5) {
        resultFizzBuzz = 'FizzBuzz';
      }
    } else if (difference % 3 == 0) {
      if (difference < 3) {
        resultFizzBuzz = 'Fizz';
      }
    } else if (difference % 5 == 0) {
      if (difference < 5) {
        resultFizzBuzz = 'Buzz';
      }
    }

    List<dynamic> data = [0, 1];
    List dataOriginal = [0, 1];
    for (int b = 2; b < difference; b++) {
      int nextData = dataOriginal[b - 1] + dataOriginal[b - 2];
      dataOriginal.add(nextData);
      if (nextData % 3 == 0 && nextData % 5 == 0) {
        if (nextData < 3 || nextData < 5) {
          data.add(nextData);
        } else {
          data.add('FizzBuzz($nextData)');
        }
      } else if (nextData % 3 == 0) {
        if (nextData < 3) {
          data.add(nextData);
        } else {
          data.add('Fizz($nextData)');
        }
      } else if (nextData % 5 == 0) {
        if (nextData < 5) {
          data.add(nextData);
        } else {
          data.add('Buzz($nextData)');
        }
      } else {
        data.add(nextData);
      }
    }

    setState(() {
      showResult = true;
      originalNum = num1.toString();
      reverseNum = num2.toString();
      diffNum = difference.toString();
      fizzBuzz2 = resultFizzBuzz.toString();
      if (difference < 1) {
        dataOriginal = [];
      } else if (difference == 1) {
        dataOriginal = [0];
      } else {
        fibonancciOriginal = dataOriginal.join(', ');
        fibonancciResult = data.join(', ');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        title: Text(
          'Home',
          style: AppTypography.title1(),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
          child: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              color: AppColors.greywhite,
              child: Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      textInputAction: TextInputAction.send,
                      textCapitalization: TextCapitalization.none,
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      focusNode: fieldFocusNode,
                      onFieldSubmitted: (value) {
                        _calculateDifference();
                        fieldEditingController.clear();
                        fieldFocusNode.requestFocus();
                      },
                      decoration: const InputDecoration(
                        hintText: "Masukkkan Angka...",
                        border: InputBorder.none,
                        hintStyle: TextStyle(color: AppColors.grey),
                      ),
                      style: const TextStyle(
                          color: AppColors.eerieblack, fontSize: 16.0),
                      controller: fieldEditingController,
                    ),
                  ),
                  Container(
                      margin: const EdgeInsets.symmetric(horizontal: 10),
                      child: InkWell(
                        onTap: () {
                          fieldEditingController.clear();
                          fieldFocusNode.requestFocus();
                          setState(() {
                            showResult = false;
                          });
                        },
                        child: const Icon(
                          Icons.clear,
                          size: 28,
                          color: Colors.red,
                        ),
                      )),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Visibility(
              visible: showResult,
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: const BorderRadius.all(Radius.circular((8))),
                  boxShadow: <BoxShadow>[
                    BoxShadow(
                        color: Colors.grey.withOpacity(0.2),
                        offset: const Offset(1.1, 1.1),
                        blurRadius: 10.0),
                  ],
                  // border: Border(
                  //   bottom: BorderSide(width: 1.5, color: Colors.grey[300]!),
                  // ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      decoration: const BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                              color: AppColors.greywhite,
                              style: BorderStyle.solid),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Original Number",
                            style: AppTypography.subtitle1(),
                          ),
                          Container(
                            height: 24,
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            decoration: BoxDecoration(
                                color: AppColors.blueDark,
                                borderRadius: BorderRadius.circular(20)),
                            child: Text(
                              originalNum,
                              textAlign: TextAlign.center,
                              style: AppTypography.body1(color: AppColors.white)
                                  .copyWith(fontWeight: FontWeight.bold),
                            ),
                          )
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      decoration: const BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                              color: AppColors.greywhite,
                              style: BorderStyle.solid),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Reverse",
                            style: AppTypography.subtitle1(),
                          ),
                          Container(
                            height: 24,
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            decoration: BoxDecoration(
                                color: AppColors.blueDark,
                                borderRadius: BorderRadius.circular(20)),
                            child: Text(
                              reverseNum,
                              textAlign: TextAlign.center,
                              style: AppTypography.body1(color: AppColors.white)
                                  .copyWith(fontWeight: FontWeight.bold),
                            ),
                          )
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      decoration: const BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                              color: AppColors.greywhite,
                              style: BorderStyle.solid),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Difference",
                            style: AppTypography.subtitle1(),
                          ),
                          Container(
                            height: 24,
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            decoration: BoxDecoration(
                                color: AppColors.blueDark,
                                borderRadius: BorderRadius.circular(20)),
                            child: Text(
                              diffNum,
                              textAlign: TextAlign.center,
                              style: AppTypography.body1(color: AppColors.white)
                                  .copyWith(fontWeight: FontWeight.bold),
                            ),
                          )
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      decoration: const BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                              color: AppColors.greywhite,
                              style: BorderStyle.solid),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Fizz Buzz",
                            style: AppTypography.subtitle1(),
                          ),
                          Container(
                            height: 24,
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            decoration: BoxDecoration(
                                color: AppColors.blueDark,
                                borderRadius: BorderRadius.circular(20)),
                            child: Text(
                              fizzBuzz2,
                              textAlign: TextAlign.center,
                              style: AppTypography.body1(color: AppColors.white)
                                  .copyWith(fontWeight: FontWeight.bold),
                            ),
                          )
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      decoration: const BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                              color: AppColors.greywhite,
                              style: BorderStyle.solid),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(
                            "Fib Result",
                            style: AppTypography.subtitle1(),
                          ),
                          Expanded(
                            child: Container(
                              width: double.infinity,
                              margin: const EdgeInsets.symmetric(horizontal: 4),
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 8),
                              decoration: BoxDecoration(
                                  color: AppColors.blueDark,
                                  borderRadius: BorderRadius.circular(20)),
                              child: Text(
                                fibonancciResult,
                                softWrap: true,
                                textAlign: TextAlign.center,
                                style:
                                    AppTypography.body1(color: AppColors.white)
                                        .copyWith(fontWeight: FontWeight.bold),
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      decoration: const BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                              color: AppColors.greywhite,
                              style: BorderStyle.solid),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(
                            "Fib Original",
                            style: AppTypography.subtitle1(),
                          ),
                          Expanded(
                            child: Container(
                              width: double.infinity,
                              margin: const EdgeInsets.symmetric(horizontal: 4),
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 8),
                              decoration: BoxDecoration(
                                  color: AppColors.blueDark,
                                  borderRadius: BorderRadius.circular(20)),
                              child: Text(
                                fibonancciOriginal,
                                softWrap: true,
                                textAlign: TextAlign.center,
                                style:
                                    AppTypography.body1(color: AppColors.white)
                                        .copyWith(fontWeight: FontWeight.bold),
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      )),
    );
  }
}
