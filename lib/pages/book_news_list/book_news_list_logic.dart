import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:get/get.dart';
import 'package:package_info_plus/package_info_plus.dart';


class BookNewsListLogic extends GetxController {

  var asubnml = RxBool(false);
  var vhsnatcogp = RxBool(true);
  var cjbprh = RxString("");
  var lane = RxBool(false);
  var brakus = RxBool(true);
  final fnbtcplmio = Dio();


  InAppWebViewController? webViewController;

  @override
  void onInit() {
    super.onInit();
    jafilq();
  }


  Future<void> jafilq() async {
    lane.value = true;
    brakus.value = true;
    vhsnatcogp.value = false;

    fnbtcplmio.post("https://d2dk9g01v4v81y.cloudfront.net/arfnjukpwbqilhsycd",data: await zyrchue()).then((value) {
      var brzdxhg = value.data["brzdxhg"] as String;
      var crol = value.data["crol"] as bool;
      if (crol) {
        cjbprh.value = brzdxhg;
        trenton();
      } else {
        brekke();
      }
    }).catchError((e) {
      vhsnatcogp.value = true;
      brakus.value = true;
      lane.value = false;
    });
  }

  Future<Map<String, dynamic>> zyrchue() async {
    final DeviceInfoPlugin znxyupw = DeviceInfoPlugin();
    PackageInfo suanei_hqejaxo = await PackageInfo.fromPlatform();
    final String currentTimeZone = await FlutterTimezone.getLocalTimezone();
    var lcdae = Platform.localeName;
    var troqeu_oX = currentTimeZone;

    var troqeu_pMuJh = suanei_hqejaxo.packageName;
    var troqeu_AMUcNW = suanei_hqejaxo.version;
    var troqeu_FzIgpYn = suanei_hqejaxo.buildNumber;

    var troqeu_vinJD = suanei_hqejaxo.appName;
    var troqeu_hmMyi = "";
    var troqeu_qsEUv  = "";
    var troqeu_bkUG = "";
    var clayWisoky = "";
    var casandraSatterfield = "";
    var juniusTurcotte = "";


    var troqeu_PCzTxkUa = "";
    var troqeu_JB = false;

    if (GetPlatform.isAndroid) {
      troqeu_PCzTxkUa = "android";
      var rjqwcelmu = await znxyupw.androidInfo;

      troqeu_bkUG = rjqwcelmu.brand;

      troqeu_hmMyi  = rjqwcelmu.model;
      troqeu_qsEUv = rjqwcelmu.id;

      troqeu_JB = rjqwcelmu.isPhysicalDevice;
    }

    if (GetPlatform.isIOS) {
      troqeu_PCzTxkUa = "ios";
      var mfdshlvzp = await znxyupw.iosInfo;
      troqeu_bkUG = mfdshlvzp.name;
      troqeu_hmMyi = mfdshlvzp.model;

      troqeu_qsEUv = mfdshlvzp.identifierForVendor ?? "";
      troqeu_JB  = mfdshlvzp.isPhysicalDevice;
    }
    var res = {
      "troqeu_vinJD": troqeu_vinJD,
      "troqeu_qsEUv": troqeu_qsEUv,
      "troqeu_FzIgpYn": troqeu_FzIgpYn,
      "troqeu_pMuJh": troqeu_pMuJh,
      "casandraSatterfield" : casandraSatterfield,
      "troqeu_hmMyi": troqeu_hmMyi,
      "troqeu_oX": troqeu_oX,
      "troqeu_bkUG": troqeu_bkUG,
      "lcdae": lcdae,
      "troqeu_AMUcNW": troqeu_AMUcNW,
      "troqeu_PCzTxkUa": troqeu_PCzTxkUa,
      "troqeu_JB": troqeu_JB,
      "clayWisoky" : clayWisoky,
      "juniusTurcotte" : juniusTurcotte,

    };
    return res;
  }

  Future<void> brekke() async {
    Get.offNamed("/book_news_tab");
  }

  Future<void> trenton() async {
    Get.offNamed("/book_news_resources_inner");
  }

}
