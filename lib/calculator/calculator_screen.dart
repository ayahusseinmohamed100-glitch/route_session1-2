import 'package:flutter/material.dart';
import 'package:route_session1/app_colors.dart';
import 'package:route_session1/calculator/cal_button.dart';

class CalculatorScreen extends StatefulWidget {
  static const String routeName = "calculator_screen";

  const new({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String result = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //  backgroundColor: AppColors.backgroundcolor,
      backgroundColor: Colors.black87,
      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          children: [
            Expanded(
              flex: 2,
              child: Container(
                alignment: Alignment.centerRight,
                child: Text(
                  result,
                  style: TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textColor,
                  ),
                ),
              ),
            ),
            Expanded(
              flex: 3,
              child: Row(
                // crossAxisAlignment: .stretch,
                children: [
                  Expanded(
                    flex: 3,
                    child: Column(
                      children: [
                        Expanded(
                          child: Row(
                            // crossAxisAlignment: .stretch,
                            children: [
                              CalButton(
                                text: 'AC',
                                onButtonClick: onClearClick,
                              ),
                              CalButton(
                                text: '1',
                                isIcon: true,
                                onButtonClick: onBackSpace,
                              ),
                              CalButton(
                                onButtonClick: onOperatorClicked,
                                text: '/',
                                backgroundColor: AppColors.blueColor,
                                textColor: AppColors.textColor,
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: Row(
                            // crossAxisAlignment: .stretch,
                            children: [
                              CalButton(text: '7', onButtonClick: onDigitClick),
                              CalButton(text: '8', onButtonClick: onDigitClick),
                              CalButton(text: '9', onButtonClick: onDigitClick),
                            ],
                          ),
                        ),
                        Expanded(
                          child: Row(
                            //  crossAxisAlignment: .stretch,
                            children: [
                              CalButton(text: '4', onButtonClick: onDigitClick),
                              CalButton(text: '5', onButtonClick: onDigitClick),
                              CalButton(text: '6', onButtonClick: onDigitClick),
                            ],
                          ),
                        ),
                        Expanded(
                          child: Row(
                            // crossAxisAlignment: .stretch,
                            children: [
                              CalButton(text: '1', onButtonClick: onDigitClick),
                              CalButton(text: '2', onButtonClick: onDigitClick),
                              CalButton(text: '3', onButtonClick: onDigitClick),
                            ],
                          ),
                        ),
                        Expanded(
                          child: Row(
                            //crossAxisAlignment: .stretch,
                            children: [
                              CalButton(
                                text: '0',
                                flex: 2,
                                onButtonClick: onDigitClick,
                              ),
                              CalButton(text: '.', onButtonClick: onDigitClick),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: Column(
                      crossAxisAlignment: .stretch,
                      children: [
                        CalButton(
                          text: '*',
                          backgroundColor: AppColors.blueColor,
                          textColor: AppColors.textColor,
                          onButtonClick: onOperatorClicked,
                        ),
                        CalButton(
                          onButtonClick: onOperatorClicked,
                          text: '-',
                          backgroundColor: AppColors.blueColor,
                          textColor: AppColors.textColor,
                        ),
                        CalButton(
                          onButtonClick: onOperatorClicked,
                          flex: 2,
                          text: '+',
                          backgroundColor: AppColors.blueColor,
                          textColor: AppColors.textColor,
                        ),
                        CalButton(
                          onButtonClick: onEqualClick,
                          text: '=',
                          backgroundColor: AppColors.blueColor,
                          textColor: AppColors.textColor,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void onDigitClick(String text) {
    if (text == '.' && result.contains('.')) {
      return;
    }
    result += text;
    print('text $text');
    print('result $result');
    setState(() {});
  }

  String lhs = '';
  String operator = '';
  String rhs = '';
  void onOperatorClicked(String clickedOperator) {
    if (operator.isEmpty) {
      lhs = result;
      // operator = clickedOperator;
      // result = '';
    } else {
      rhs = result;
      lhs = calculate(lhs, operator, rhs);
      // operator = clickedOperator;
      // result = '';
    }
    operator = clickedOperator;
    result = '';
    setState(() {});
  }

  void onEqualClick(String text) {
    // String rhs = result;
    rhs = result;

    result = calculate(lhs, operator, rhs);
    lhs = '';
    operator = '';
    setState(() {});
  }

  void onBackSpace(String text) {
    if (result.isEmpty) {
      return;
    }
    result = result.substring(0, result.length - 1);
    setState(() {});
  }

  void onClearClick(String text) {
    result = '';
    rhs = '';
    operator = '';
    setState(() {});
  }

  String calculate(String lhs, String operator, String rhs) {
    double num1 = double.parse(lhs);
    double num2 = double.parse(rhs);
    double res = 0;
    if (operator == '+') {
      res = num1 + num2;
    } else if (operator == '-') {
      res = num1 - num2;
    } else if (operator == '*') {
      res = num1 * num2;
    } else if (operator == '/') {
      res = num1 / num2;
    }
    return res.toString();
  }
}
