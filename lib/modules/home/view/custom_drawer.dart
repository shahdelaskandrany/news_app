import 'package:flutter/material.dart';

class CustomDrawer extends StatelessWidget {
  final Function onTap;

  const CustomDrawer({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width * .7,
      color: Colors.black,
      child: Column(
        children: [
          Container(
            alignment: Alignment.center,
            width: double.infinity,
            height: 200,
            color: Colors.white,
            child: Text(
              'NewsApp',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                color: Colors.black,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          GestureDetector(
            onTap: () {
              onTap();
            },
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                spacing: 15,
                children: [
                  Icon(Icons.home_outlined, color: Colors.white, size: 40),
                  Text(
                    'Go To Home',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Divider(color: Colors.white, thickness: 2, endIndent: 20),
        ],
      ),
    );
  }
}
