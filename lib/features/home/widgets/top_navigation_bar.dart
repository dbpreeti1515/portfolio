import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_builder/responsive_builder.dart';
import '../../../core/utils/responsive_layout.dart';

class TopNavigationBar extends StatelessWidget {
  final Function(int)? onNavTap;
  
  const TopNavigationBar({super.key, this.onNavTap});

  @override
  Widget build(BuildContext context) {
    return ResponsiveBuilder(
      builder: (context, sizingInformation) {
        if (sizingInformation.deviceScreenType == DeviceScreenType.desktop) {
          return _buildDesktopNav(context);
        }
        return _buildMobileNav(context);
      },
    );
  }

  Widget _buildDesktopNav(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: ResponsiveLayout.horizontalPadding(context),
        vertical: 20,
      ),
      color: Theme.of(context).scaffoldBackgroundColor.withValues(alpha: 0.9),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            '<Preeti />',
            style: GoogleFonts.inter(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Theme.of(context).primaryColor,
            ),
          ),
          Row(
            children: [
              _navItem('About', 0),
              _navItem('Skills', 1),
              _navItem('Experience', 2),
              _navItem('Projects', 3),
              _navItem('Contact', 4),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildMobileNav(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      color: Theme.of(context).scaffoldBackgroundColor.withValues(alpha: 0.9),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () {
              Scaffold.of(context).openDrawer();
            },
          ),
          Text(
            '<Preeti />',
            style: GoogleFonts.inter(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Theme.of(context).primaryColor,
            ),
          )
        ],
      ),
    );
  }

  Widget _navItem(String title, int index) {
    return Padding(
      padding: const EdgeInsets.only(left: 32),
      child: TextButton(
        onPressed: () {
          if (onNavTap != null) onNavTap!(index);
        },
        child: Text(
          title,
          style: GoogleFonts.inter(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
