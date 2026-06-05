import 'package:flutter/material.dart';

class ResponsiveLayout extends StatelessWidget{
  final Widget mobileBody;
  final Widget? tabletBody; //Opcional
  final Widget desktopBody;

  const ResponsiveLayout({
    super.key,
    required this.mobileBody,
    required this.desktopBody,
    this.tabletBody,
  });

  static bool isMobile(BuildContext context) => MediaQuery.sizeOf(context).width < 640;
  static bool isTablet(BuildContext context) => MediaQuery.sizeOf(context).width >= 640 && MediaQuery.sizeOf(context).width< 1024;
  static bool isDesktop(BuildContext context) => MediaQuery.sizeOf(context).width >= 1024;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints){
        if (constraints.maxWidth >= 1024){
          return desktopBody;
        } else if (constraints.maxWidth >=640 && tabletBody != null){
          return tabletBody!;
        } else{
          return mobileBody;
        }
      }
      );
  }
}