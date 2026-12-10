import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:loading_overlay/loading_overlay.dart';
import 'package:http/http.dart' as http;

class UploadFile extends StatefulWidget {
  @override
  State<UploadFile> createState() => _UploadFileState();
}

class _UploadFileState extends State<UploadFile> {
  File? image;
  final _picker = ImagePicker();
  bool showSpinner = false;

  Future getImage() async {
    final pickFile =
        await _picker.pickImage(source: ImageSource.gallery, imageQuality: 80);
    if (pickFile != null) {
      image = File(pickFile.path);
      setState(() {});
    } else {
      print("No Image Selected");
    }
  }

  Future<void> uploadImage() async {
    showSpinner = true;
    setState(() {});
    var stream = new http.ByteStream(image!.openRead());
    //openRead() read kry ga img file ko as a stream of byte
    //http.ByteStream() ye wraps kry ga in bytes ko is format ky andr  jo hum
    //img ko internet ky oper upload krny ky liy use krty hyn
    stream.cast();
    var length = await image!.length();
    var uri = Uri.parse("https://fakestoreapi.com/products");
    var request = new http.MultipartRequest('POST', uri);
    request.fields['title'] = 'Static Fields';
    var multiport = new http.MultipartFile('image', stream, length);
    request.files.add(multiport);
    var response = await request.send();
    if (response.statusCode == 200) {
      showSpinner = true;
      setState(() {});
      print("Upload Successfully");
    } else {
      showSpinner = true;
      setState(() {});
      print("Error");
    }
  }

  @override
  Widget build(BuildContext context) {
    return LoadingOverlay(
      isLoading: showSpinner,
      child: Scaffold(
        appBar: AppBar(
          title: Text("Upload Image"),
          centerTitle: true,
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            InkWell(
              onTap: () {
                getImage();
              },
              child: image == null
                  ? Container(
                      child: Text("Pick Image"),
                    )
                  : Container(
                      child: Image.file(
                      File(image!.path).absolute,
                    )),
            ),
            SizedBox(
              height: 30,
            ),
            ElevatedButton(
                onPressed: () {
                  uploadImage();
                },
                child: Text("Upload")),
          ],
        ),
      ),
    );
  }
}
