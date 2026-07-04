import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

const paddingDefault30 = 30.0;
const paddingDefault25 = 25.0;
const paddingDefault20 = 20.0;
const paddingDefault15 = 15.0;
const paddingDefault13 = 13.0;
const paddingDefault12 = 12.0;
const paddingDefault10 = 10.0;
const paddingDefault8 = 8.0;
const paddingDefault5 = 5.0;
const paddingDefault4 = 4.0;
const paddingDefault3 = 3.0;
const paddingDefault2 = 2.0;

class CommonSizedBox {
  sizedBoxHeight3() => SizedBox(height: 3.h);
  sizedBoxHeight5() => SizedBox(height: 5.h);
  sizedBoxHeight8() => SizedBox(height: 8.h);
  sizedBoxHeight10() => SizedBox(height: 10.h);
  sizedBoxHeight15() => SizedBox(height: 15.h);
  sizedBoxHeight20() => SizedBox(height: 20.h);
  sizedBoxHeight25() => SizedBox(height: 25.h);
  sizedBoxHeight30() => SizedBox(height: 30.h);
  sizedBoxHeight35() => SizedBox(height: 35.h);

  sizedBoxwidth3() => SizedBox(width: 3.w);
  sizedBoxwidth5() => SizedBox(width: 5.w);
  sizedBoxwidth8() => SizedBox(width: 8.w);
  sizedBoxwidth10() => SizedBox(width: 10.w);
  sizedBoxwidth15() => SizedBox(width: 15.w);
  sizedBoxwidth20() => SizedBox(width: 20.w);

  sizedBoxall5() => SizedBox(height: 5.h, width: 5.w);
  sizedBoxall8() => SizedBox(height: 8.h, width: 8.w);
  sizedBoxall10() => SizedBox(height: 10.h, width: 10.w);
}
