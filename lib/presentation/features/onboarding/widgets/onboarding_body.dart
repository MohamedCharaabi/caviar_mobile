import 'package:caviar/core/constants/string_constants.dart';
import 'package:caviar/core/extensions/context.dart';
import 'package:caviar/presentation/features/onboarding/widgets/next_button_shape.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

class OnBoardingBody extends HookWidget {
  OnBoardingBody({super.key});

  final List<Map<String, String>> data = [
    {
      'title': 'Title 1',
      'description': 'Lorem ipsum dolor sit amet consectetur adipisicing elit.',
      'image': 'assets/images/onboarding_1.png',
    },
    {
      'title': 'Title 2',
      'description': 'Lorem ipsum dolor sit amet consectetur adipisicing elit.',
      'image': 'assets/images/onboarding_2.png',
    },
    {
      'title': 'Title 3',
      'description': 'Lorem ipsum dolor sit amet consectetur adipisicing elit.',
      'image': 'assets/images/onboarding_3.png',
    }
  ];

  final List<CustomPainter> pagesPainters = [
    FirstPageCustomPaint(),
    SecondPageCustomPainter(),
    FirstPageCustomPaint(),
  ];

  @override
  Widget build(BuildContext context) {
    final height = context.height;
    final width = context.width;

    final pageController = usePageController();
    final currentPageIndex = useState(0);

    return DecoratedBox(
      decoration: BoxDecoration(
        color: context.theme.colorScheme.primary,
      ),
      child: Stack(
        children: [
          PageView.builder(
            controller: pageController,
            itemCount: data.length,
            onPageChanged: (value) {
              currentPageIndex.value = value;
            },
            itemBuilder: (context, index) {
              return Padding(
                padding: EdgeInsets.only(top: height * .1),
                child: SizedBox(
                  height: height * 0.5,
                  child: Stack(
                    children: [
                      CustomPaint(
                        size: Size(width, width * 0.9492957746478873),
                        painter: pagesPainters[index],
                      ),
                      Positioned(
                        top: height * 0.1,
                        left: 0,
                        right: 0,
                        child: Image.asset(
                          data[index]['image']!,
                          height: height * 0.3,
                          width: width * 0.8,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
          Column(
            children: <Widget>[
              SizedBox(
                height: height * 0.5,
                width: width,
              ),
              SizedBox(
                height: height * .1,
              ),
              Text(
                data[currentPageIndex.value]['title']!,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 25,
                  fontFamily: StringConstants.robotoCondenced,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(
                height: height * .05,
              ),
              Text(
                data[currentPageIndex.value]['description']!,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontFamily: StringConstants.roboto,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
          Positioned(
            bottom: width * 0.1,
            right: width * 0.1,
            child: CustomPaint(
              size: Size(
                width,
                width,
              ),
              painter: NextButtonCustomPainter(),
              child: Center(
                child: InkWell(
                  onTap: () {
                    if (pageController.hasClients &&
                        currentPageIndex.value < data.length - 1) {
                      pageController.nextPage(
                        duration: const Duration(milliseconds: 700),
                        curve: Curves.easeInOut,
                      );
                      currentPageIndex.value++;
                    }
                  },
                  child: const Padding(
                    padding: EdgeInsets.all(20),
                    child: Icon(
                      Icons.arrow_forward_outlined,
                      size: 33,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

//Copy this CustomPainter code to the Bottom of the File
class FirstPageCustomPaint extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(size.width, size.height * 0.0007286261)
      ..lineTo(size.width, size.height * 0.6976795)
      ..cubicTo(
        size.width,
        size.height * 0.6976795,
        size.width * 0.8079549,
        size.height * 0.7359970,
        size.width * 0.6981070,
        size.height * 0.8046795,
      )
      ..cubicTo(
        size.width * 0.5882563,
        size.height * 0.8733620,
        size.width * 0.5252676,
        size.height * 0.9608427,
        size.width * 0.4400000,
        size.height * 0.9745816,
      )
      ..cubicTo(
        size.width * 0.3547324,
        size.height * 0.9883175,
        size.width * 0.2141552,
        size.height * 0.9138516,
        size.width * 0.1734420,
        size.height * 0.8964985,
      )
      ..cubicTo(
        size.width * 0.1327285,
        size.height * 0.8791484,
        size.width * 0.03593803,
        size.height * 0.8010653,
        size.width * 0.01596558,
        size.height * 0.7135846,
      )
      ..cubicTo(
        size.width * -0.004007014,
        size.height * 0.6261039,
        size.width * 0.04362000,
        size.height * 0.4511454,
        size.width * 0.08510141,
        size.height * 0.3687240,
      )
      ..cubicTo(
        size.width * 0.1265831,
        size.height * 0.2863050,
        size.width * 0.2855944,
        size.height * 0.1829193,
        size.width * 0.3455127,
        size.height * 0.1446012,
      )
      ..cubicTo(
        size.width * 0.4054310,
        size.height * 0.1062834,
        size.width * 0.5237296,
        size.height * 0.05567507,
        size.width * 0.6704535,
        size.height * 0.02458691,
      )
      ..cubicTo(
        size.width * 0.8171746,
        size.height * -0.006501157,
        size.width,
        size.height * 0.0007286261,
        size.width,
        size.height * 0.0007286261,
      )
      ..close();

    final paint = Paint()
      ..style = PaintingStyle.fill
      ..color = const Color(0xffFCBD12);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}

// CustomPaint(
//     size: Size(WIDTH, (WIDTH*0.7455470737913485).toDouble()), //You can Replace [WIDTH] with your desired width for Custom Paint and height will be calculated automatically
//     painter: RPSCustomPainter(),
// )

class SecondPageCustomPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final path_0 = Path()
      ..moveTo(size.width * -0.001272265, size.height * 0.8003413)
      ..lineTo(size.width * -0.001272265, size.height * 0.003413208)
      ..cubicTo(
        size.width * -0.001272265,
        size.height * 0.003413208,
        size.width * 0.1145038,
        size.height * 0.02310952,
        size.width * -0.01272265,
        size.height * 0.3293515,
      )
      // ..cubicTo(size.width*0.02544555,size.height*NaN,size.width*NaN,size.height*NaN,size.width*NaN,size.height*NaN)
      ..cubicTo(
        size.width * 0.3765903,
        size.height * 0.06825973,
        size.width * 0.3715013,
        size.height * 0.07829147,
        size.width * 0.4885496,
        size.height * 0.1092154,
      )
      ..cubicTo(
        size.width * 0.6055980,
        size.height * 0.1401389,
        size.width * 0.6412214,
        size.height * 0.1587034,
        size.width * 0.7366412,
        size.height * 0.1706488,
      )
      ..cubicTo(
        size.width * 0.8320611,
        size.height * 0.1825939,
        size.width * 0.9987277,
        size.height * 0.1348126,
        size.width * 0.9987277,
        size.height * 0.1348126,
      )
      ..lineTo(size.width * 0.9987277, size.height * 0.9317406)
      ..cubicTo(
        size.width * 0.9987277,
        size.height * 0.9317406,
        size.width * 0.8155216,
        size.height * 0.9675768,
        size.width * 0.7366412,
        size.height * 0.9692833,
      )
      ..cubicTo(
        size.width * 0.6577608,
        size.height * 0.9709898,
        size.width * 0.5839695,
        size.height * 0.9522184,
        size.width * 0.4796438,
        size.height * 0.9129693,
      )
      ..cubicTo(
        size.width * 0.3753181,
        size.height * 0.8737201,
        size.width * 0.3969466,
        size.height * 0.8737201,
        size.width * 0.2366412,
        size.height * 0.8276451,
      )
      ..cubicTo(
        size.width * 0.07633588,
        size.height * 0.7815700,
        size.width * -0.001272265,
        size.height * 0.8003413,
        size.width * -0.001272265,
        size.height * 0.8003413,
      )
      ..close();

    final paint = Paint()
      ..style = PaintingStyle.fill
      ..color = const Color(0xffFCBD12);
    canvas.drawPath(path_0, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}
