import 'package:app_1/core/appimages.dart';
import 'package:app_1/views/pages/home_page/welcome.dart';
import 'package:flutter/material.dart';

class SignIn extends StatelessWidget {
  const SignIn({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.white,
      // appBar: AppBar(
      //   backgroundColor: Colors.amber,
      //   leading: Icon(Icons.arrow_back),

      //   actions: [
      //     Padding(
      //       padding: const EdgeInsets.only(right: 16),
      //       child: Text(
      //         "register",
      //         style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
      //       ),
      //     ),
      //   ],
      // ),
      body: Column(
        children: [
          ClipPath(
            clipper: RPSCustomPainter(),
            child: Container(
              color: Colors.amber,
              height: 200,
              width: double.infinity,
              // child: ,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 20),
            child: Text(
              "Sign in ",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 20),
            child: Text("welcome back ", style: TextStyle(fontSize: 20)),
          ),
          SizedBox(height: 30),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(50),
                  topRight: Radius.circular(50),
                ),
                color: Colors.white,
              ),

              child: Padding(
                padding: const EdgeInsets.only(top: 60, left: 40, right: 40),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    TextFormField(
                      decoration: InputDecoration(
                        fillColor: const Color.fromARGB(255, 235, 233, 233),
                        filled: true,

                        hintText: "Username ",
                        hintStyle: TextStyle(
                          fontSize: 18,
                          color: const Color.fromARGB(255, 151, 151, 151),
                          fontWeight: FontWeight.bold,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 30,
                          vertical: 15,
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                    TextFormField(
                      decoration: InputDecoration(
                        fillColor: const Color.fromARGB(255, 235, 233, 233),
                        filled: true,

                        hintText: "password ",
                        hintStyle: TextStyle(
                          fontSize: 18,
                          color: const Color.fromARGB(255, 151, 151, 151),
                          fontWeight: FontWeight.bold,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 30,
                          vertical: 15,
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                    GestureDetector(
                      child: Text(
                        "forget password",
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          color: const Color.fromARGB(255, 82, 82, 82),
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                    SizedBox(
                      width: 400,
                      height: 50,

                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.black,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.circular(5),
                          ),  
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => Welcome()),
                          );
                        },
                        child: Text(
                          "sign in ",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                    SizedBox(height: 100),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        boxShadow: [
                          BoxShadow(
                            color: const Color.fromARGB(255, 223, 222, 222),
                            spreadRadius: 5,
                            blurRadius: 7,
                            offset: Offset(0, 3),
                          ),
                        ],
                      ),
                      child: TextFormField(
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: Colors.white,
                          prefixIcon: Padding(
                            padding: const EdgeInsets.only(left: 20, right: 10),
                            child: Image.asset(Appimage.logo, width: 40),
                          ),
                          suffixIcon: Icon(
                            Icons.arrow_forward,
                            size: 25,
                            color: Colors.black,
                          ),

                          hintText: "Continue with facebook ",
                          hintStyle: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w900,
                          ),

                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 15),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        boxShadow: [
                          BoxShadow(
                            color: const Color.fromARGB(255, 223, 222, 222),
                            spreadRadius: 5,
                            blurRadius: 6,
                            offset: Offset(0, 3),
                          ),
                        ],
                      ),
                      child: TextFormField(
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: Colors.white,
                          prefixIcon: Padding(
                            padding: const EdgeInsets.only(left: 20, right: 10),
                            child: Image.asset(Appimage.google, width: 40),
                          ),
                          suffixIcon: Icon(
                            Icons.arrow_forward,
                            size: 25,
                            color: Colors.black,
                          ),

                          hintText: "Continue with Google ",
                          hintStyle: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w900,
                          ),

                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class RPSCustomPainter extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Paint paint_fill_0 = Paint()
      ..color = const Color.fromARGB(255, 255, 7, 7)
      ..style = PaintingStyle.fill
      ..strokeWidth = size.width * 0.00
      ..strokeCap = StrokeCap.butt
      ..strokeJoin = StrokeJoin.miter;

    Path path_0 = Path();
    path_0.moveTo(0, size.height * 0.0160000);
    path_0.lineTo(0, size.height * 0.0160000);
    path_0.lineTo(0, size.height * 0.0160000);
    path_0.lineTo(0, size.height * 1.0020000);
    path_0.lineTo(size.width * 0.0062500, size.height * 1.0060000);
    path_0.lineTo(size.width * 0.0600000, size.height * 0.8960000);
    path_0.lineTo(size.width * 0.1212500, size.height * 0.8100000);
    path_0.lineTo(size.width * 0.1850000, size.height * 0.7220000);
    path_0.lineTo(size.width * 0.2495875, size.height * 0.6953400);
    path_0.lineTo(size.width * 0.3845625, size.height * 0.6499000);
    path_0.lineTo(size.width * 0.5095750, size.height * 0.6618600);
    path_0.lineTo(size.width * 0.5716625, size.height * 0.6899600);
    path_0.lineTo(size.width * 0.6250000, size.height * 0.7433000);
    path_0.lineTo(size.width * 0.6887500, size.height * 0.8080000);
    path_0.lineTo(size.width * 0.7965375, size.height * 0.8401600);
    path_0.lineTo(size.width * 1.0112500, size.height * 0.9980000);
    path_0.lineTo(size.width * 0.9950000, size.height * 0.0160000);

    // Layer 1

    Paint paint_stroke_0 = Paint()
      ..color = const Color.fromARGB(255, 33, 150, 243)
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.00
      ..strokeCap = StrokeCap.butt
      ..strokeJoin = StrokeJoin.miter;

    return path_0;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) {
    // TODO: implement shouldReclip
    return true;
  }
}

class TsClip1 extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    var path = Path();
    path.lineTo(0, size.height);
    path.quadraticBezierTo(
      size.width / 2,
      size.height - 200,
      size.width,
      size.height,
    );
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) {
    throw UnimplementedError();
  }
}
