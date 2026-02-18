import 'package:url_launcher/url_launcher.dart';

class LauncherUrll {
  Future<void> openLink(String type, String value) async {
    //value is string of link
    // type is whats/phone/face/insta....
    Uri uri;
    // link  contains 2 part : schema like https/htttp... and host : باقي الرابط
    switch (type.toLowerCase().trim()) {
      case "phone":
        uri = Uri(
          scheme: 'tel',
          path: value,
        ); // وقت يشوف ال tel  لحاله بييعرف يعني لوحة الاتصال
        print('tell');
        break;

      case "whatsapp":
    String number = value.trim().replaceAll(" ", "");

    // إذا الرقم بيبدأ بـ 0 نحوله لكود دولة (مثال سوريا)
    if (number.startsWith("0")) {
      number = "963${number.substring(1)}";
    }

    uri = Uri.parse("https://wa.me/$number");
    break;

      case "facebook":
        uri = Uri.parse("https://www.facebook.com/$value");
        break;

      case "instagram":
        uri = Uri.parse("https://www.instagram.com/$value");
        break;

      default:
        uri = Uri.parse(value); // رابط عادي
    }

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      print('error');
      throw 'Could not launch $value';
    }
  }
}
