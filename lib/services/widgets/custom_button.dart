import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final VoidCallback onTap;
  final String text;
  final double radius;
  final bool enable;
  const CustomButton(
      {super.key,
      required this.onTap,
      required this.text,
      this.radius = 7.0,
      this.enable = true});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Container(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF000000),
            blurRadius: radius == 7 ? 5 : 30 + radius,
            spreadRadius: 0,
          )
        ],
      ),
      child: ElevatedButton(
        onPressed: enable ? onTap : null,
        style: ElevatedButton.styleFrom(
            minimumSize: Size(
              width,
              50,
            ),
            foregroundColor: const Color(0xFFFFFFFF),
            backgroundColor: enable
                ? const Color(0xFF111111)
                : Color.fromARGB(255, 255, 255, 255),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(radius),
            )),
        child: Text(
          text,
          style: const TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}

class HighLightButton extends StatefulWidget {
  int? _selectedIndex = -1;
  int? get selectedIndex => _selectedIndex;

  @override
  _HighLightButtonState createState() => _HighLightButtonState();
}

class _HighLightButtonState extends State<HighLightButton> {
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: 3,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: GestureDetector(
              onTap: () {
                setState(() {
                  widget._selectedIndex = index;
                });
              },
              child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8.0),
                    border: Border.all(
                      color: widget._selectedIndex == index
                          ? Colors.green
                          : Colors.transparent,
                      width: 4.0,
                    ),
                  ),
                  child: switch (index) {
                    0 => Image.asset("assets/images/play_as_w_icon.png"),
                    1 => Image.asset("assets/images/play_as_random_icon.png"),
                    2 => Image.asset("assets/images/play_as_b_icon.png"),
                    int() => throw UnimplementedError(),
                  }),
            ),
          );
        },
      ),
    );
  }
}
