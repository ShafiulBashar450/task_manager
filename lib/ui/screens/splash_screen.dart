import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:tasfk_manager/providers/auth_provider.dart';
import 'package:tasfk_manager/ui/controller/auth_controller.dart';
import 'package:tasfk_manager/ui/screens/login_page.dart';
import 'package:tasfk_manager/ui/utils/asset_paths.dart';
import 'package:tasfk_manager/ui/widgets/screen_background.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {


  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _moveToNextScreen();
  }

  Future<void> _moveToNextScreen() async {
    await Future.delayed(Duration(seconds: 3));
    final authProvider = Provider.of<AuthProvider>(context,listen: false);

    await authProvider.loadUserData();

    if(authProvider.isLoggedIn){
      Navigator.pushReplacementNamed(context, '/NavBar');
    }else{
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>LoginPage()));

    }

  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ScreenBackground(child: Center(
        child: SvgPicture.asset(AssetPaths.logoSVG,
              height: 50,

            ),
      )));
  }
}
