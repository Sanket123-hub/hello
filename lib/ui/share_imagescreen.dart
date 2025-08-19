import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';


class ShareImagescreen extends StatefulWidget {
  const ShareImagescreen({super.key});

  @override
  State<ShareImagescreen> createState() => _ShareImagescreenState();
}

class _ShareImagescreenState extends State<ShareImagescreen> {

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }


  Future<void> onShareXFileFromAssets(
      BuildContext context,
      String imageAssetPath,
      String staticLink,
      ) async {
    final scaffoldMessenger = ScaffoldMessenger.of(context);

    try {
      final ByteData data = await rootBundle.load(imageAssetPath);
      final Uint8List bytes = data.buffer.asUint8List();

      final tempDir = await getTemporaryDirectory();
      final file = await File('${tempDir.path}/shared_image.png').create();
      await file.writeAsBytes(bytes);

      await Share.shareXFiles(
        [XFile(file.path)],
        text: staticLink,
      );
    } catch (e) {
      scaffoldMessenger.showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("GetX Bottom Sheet")),
      body: Column(
        children: [
          Container(
            // color: Colors.red,
            height: 200,
            width: 200,
            child: Image.asset(
              'images/sanket.jpg',
            ),
          ),
          SizedBox(height: 20),
          Center(
            child: Container(
              height: 50,
              width: 120,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () {
                  onShareXFileFromAssets(
                      context ,
                      'images/sanket.jpg' ,
                      'Hey! Now use our app to share with your family or friends. User will get ₹50 wallet amount on your register.\n\nUse Referral Code:241007371\n\nhttps://admin.sarthibus.com?referral_code=241007371');
                },
                child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        'Share',
                        style: TextStyle(color: Colors.white),
                      ),
                      SizedBox(width: 5),
                      Icon(Icons.share)
                    ]
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}