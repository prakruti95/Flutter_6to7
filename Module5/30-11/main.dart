import 'dart:io';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';

void main()
{
  runApp(MaterialApp(home:MyApp()));
}
class MyApp extends StatefulWidget
{
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp>
{
  TextEditingController cname = TextEditingController();
  TextEditingController cprice = TextEditingController();
  TextEditingController cfinalDiscountedPrice = TextEditingController();
  TextEditingController cfeatures = TextEditingController();
  TextEditingController cratings = TextEditingController();
  TextEditingController cquantity = TextEditingController();

  File _imageFile = File("");
  
  @override
  Widget build(BuildContext context)
  {
    return Scaffold
      (
        appBar: AppBar(title: Text("Upload Data"),),
        body: Center
          (
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column
                (
                  children:
                  [
                    TextField
                      (
                      controller: cname,
                      decoration: InputDecoration(
                        labelText: 'Enter Product Name',
                      ),),
                    TextField(
                      controller: cprice,
                      decoration: InputDecoration(labelText: 'Enter Product Price'),
                      keyboardType: TextInputType.number,
                    ),
                    TextField(
                      controller: cfinalDiscountedPrice,
                      decoration: InputDecoration(labelText: 'Enter Final Discounted Price'),
                      keyboardType: TextInputType.number,
                    ),
                    TextField(
                      controller: cfeatures,
                      decoration: InputDecoration(labelText: 'Enter Features'),
                    ),
                    TextField(
                      controller: cratings,
                      decoration: InputDecoration(labelText: 'Enter Ratings'),
                      keyboardType: TextInputType.number,
                    ),
                    TextField(
                      controller: cquantity,
                      decoration: InputDecoration(labelText: 'Enter Quantity'),
                      keyboardType: TextInputType.number,
                    ),

                    SizedBox(height: 10,),
                    ElevatedButton(onPressed: ()
                    {
                      _pickImage();

                    }, child: Text("Choose Image")),
                    SizedBox(height: 10,),
                    ElevatedButton(onPressed: ()
                    {
                      uploadimage();
                    }, child: Text("Upload Image")),


                  ],
                ),
            ),
          ),
      );
  }

  void _pickImage() async
  {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);

    if(pickedFile!=null)
    {
      setState(()
      {
        _imageFile = File(pickedFile.path);
      });
    }
  }

  void uploadimage()async
  {
    var url = Uri.parse('https://shivaay.us.cc/MiniProject/insert_product.php');

    var resp = http.MultipartRequest('POST', url)
      ..fields['product_name'] = cname.text.toString()
      ..fields['product_price'] = cprice.text.toString()
      ..fields['final_discounted_price'] = cfinalDiscountedPrice.text.toString()
      ..fields['features'] = cfeatures.text.toString()
      ..fields['ratings'] = cratings.text.toString()
      ..fields['quantity'] = cquantity.text.toString()
      ..files.add(await http.MultipartFile.fromPath('product_image', _imageFile.path));

    var response = await resp.send();
    if(response.statusCode==200)
    {
      print('Data uploaded successfully');
    }
    else
    {
      print('Failed to upload data. Error: ${response.statusCode}');
    }
  }
}
