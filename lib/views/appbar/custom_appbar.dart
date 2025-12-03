import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String city;
  final String airport;
  final Widget fetchIcon; // <—— store fetch icon

  const CustomAppBar({
    super.key,
    required this.city,
    required this.airport,
    required this.fetchIcon,   // <—— receive it
  });

  @override
  Size get preferredSize => const Size.fromHeight(70);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      automaticallyImplyLeading: false,
      titleSpacing: 0,

      // LEFT MENU ICON
      leadingWidth: 50,
      leading: Builder(
        builder: (context) {
          return Padding(
            padding: const EdgeInsets.only(left: 12),
            child: GestureDetector(
              onTap: () {
                Scaffold.of(context).openDrawer();
              },
              child: const Icon(Icons.menu, color: Colors.black, size: 28),
            ),
          );
        },
      ),

      // 🔥 RIGHT SIDE ICONS + LOCATION BLOCK
      actions: [
        // FIRST: FETCH ICON
        Padding(
          padding: const EdgeInsets.only(right: 10),
          child: fetchIcon,   // <—— SHOW FETCH ICON HERE
        ),

        // THEN LOCATION BLOCK
        Padding(
          padding: const EdgeInsets.only(right: 10),
          child: Row(
            children: [
              const Icon(Icons.location_on,
                  color: Color(0xFF8D8D8D), size: 28),

              const SizedBox(width: 6),

              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    city.toUpperCase(),
                    style: const TextStyle(
                      fontSize: 10,
                      color: Color(0xFF8D8D8D),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(
                    width: 110,
                    child: Text(
                      airport,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 13,
                        color: Colors.black87,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
