import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import 'package:material_symbols_icons/symbols.dart';

void main() async {
  await initializeDateFormatting('ko');
  runApp(MaterialApp(home: SvgSymbolsIntl()));
}

class SvgSymbolsIntl extends StatefulWidget {
  const SvgSymbolsIntl({super.key});

  @override
  State<SvgSymbolsIntl> createState() => _SvgSymbolsIntlState();
}

class _SvgSymbolsIntlState extends State<SvgSymbolsIntl> {
  bool selected = false;
  int number = 1000;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('SVG, Symbols, intl')),
      body: Center(
        child: Column(
          children: [
            SvgPicture.asset(
              'assets/apple.svg',
              width: 100,
              height: 100,
              colorFilter: ColorFilter.mode(
                selected ? Colors.red : Colors.blue,
                BlendMode.srcIn,
              ),
            ),
            Icon(Symbols.favorite, size: 100, fill: selected ? 1 : 0),
            Text(NumberFormat('#,###원').format(number)),
            Text(DateFormat('yyyy년 M월 d일 (E)', 'ko').format(DateTime.now())),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  selected = !selected;
                });
              },
              child: Text('색이랑 채우기 바꾸기'),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  number *= 10;
                });
              },
              child: Text('숫자 키우기'),
            ),
          ],
        ),
      ),
    );
  }
}