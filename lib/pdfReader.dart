import 'pdf_viewer.dart';
import 'package:flutter/material.dart';

class Booklist extends StatefulWidget {
  const Booklist({super.key});

  @override
  State<Booklist> createState() => _BooklistState();
}

class _BooklistState extends State<Booklist> {
  final List<Map<String, String>>books=[
    {
      'name': 'Dart Programming',
      'url': 'https://onlinetestcase.com/wp-content/uploads/2023/06/500-KB.pdf'
    },
    {
      'name': 'Flutter Development',
      'url': 'https://onlinetestcase.com/wp-content/uploads/2023/06/500-KB.pdf'
    },
  ];
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: ListView.builder(
          itemCount: books.length,
          itemBuilder: (context, index){
            return ListTile(
              trailing: Icon(Icons.picture_as_pdf, color: Colors.green, size: 30,),
              title: Text('${books[index]['name']}'),
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context)=>PdfViewer(url: books[index]['url'].toString()))),
            );
          }
      ),
    );
  }
}
