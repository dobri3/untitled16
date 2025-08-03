import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:untitled16/model/tea_model.dart';
import 'package:untitled16/widget/main_drawer.dart';
import 'package:untitled16/widget/tea_widget.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.black,
        leading: Builder(builder: (context) => IconButton(onPressed: (){
          Scaffold.of(context).openDrawer();
        }, icon: const Icon(Icons.notes, color: Colors.orange,)),)
      ),
      drawer: const MainDrawer(),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              margin: const EdgeInsets.all(8),
              height: 300,
              decoration: const BoxDecoration(
                image: DecorationImage(image: AssetImage('assets/images/чай черный.jpg'), fit: BoxFit.cover)
              ),
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomRight,
                    colors: [
                      Colors.black.withOpacity(0.8),
                      Colors.black.withOpacity(0.2)
                    ]
                  )
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    const Text(
                      'Почти все можно найти', style: TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.bold
                    ),
                    ),
                    const SizedBox(height: 30,),
                    Container(
                      padding: const EdgeInsets.symmetric(vertical: 3),
                      margin: const EdgeInsets.symmetric(horizontal: 50),
                      height: 50,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(50)
                      ),
                      child: const TextField(
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          prefixIcon: Icon(Icons.search, color: Colors.grey,),
                          hintStyle: TextStyle(color: Colors.grey, fontSize: 16),
                          hintText: 'Найти чай...'
                        ),
                      ),
                    ),
                    const SizedBox(height: 30,)
                  ],
                ),
              ),
            ),
            const SizedBox(height: 30,),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Часто выбирают', style: TextStyle(
                    color: Colors.grey[800],
                    fontWeight: FontWeight.bold,
                    fontSize: 20
                  ),),
                  const SizedBox(height: 20,),
                  Container(height: 220,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: teaModels.length,
                    itemBuilder: ((context, position) {
                      return TeaWidget(teaModel: teaModels[position]);
                    }
                    ),
                  ),
                  ),
                  const SizedBox(height: 30,),
                  Container(
                    height: 80,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        AspectRatio(aspectRatio: 1.5/1,
                        child: Container(
                          margin: const EdgeInsets.only(right: 15),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: Colors.blue.withOpacity(0.2)
                          ),
                          child: const Icon(Icons.beach_access, color: Colors.blue,),
                        ),
                        ),
                        AspectRatio(aspectRatio: 1.5/1,
                          child: Container(
                            margin: const EdgeInsets.only(right: 15),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: Colors.white
                            ),
                            child: const Icon(Icons.flight, color: Colors.red,),
                          ),
                        ),
                        AspectRatio(aspectRatio: 1.5/1,
                          child: Container(
                            margin: const EdgeInsets.only(right: 15),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: Colors.white
                            ),
                            child: const Icon(Icons.event, color: Colors.green,),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20,),
                  Text('Часто выберают зеленй', style: TextStyle(
                    color: Colors.green[800],
                    fontSize: 20,
                    fontWeight: FontWeight.bold
                  ),),
                  const SizedBox(height: 20,),
                  Container(
                    height: 220,
                    child:  ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: teaModels.length,
                      itemBuilder: ((context, position) {
                        return TeaWidget(teaModel: teaModels[position]);
                      }
                      ),
                    ),
                  )
                ],
              ),
            )
          ],

        ),

          // Container(
          //   height: 400,
          //   child: Expanded(
          //
          //     child: ListView.builder(
          //       itemCount: teaModels.length,
          //       itemBuilder: ((context, position) {
          //         return TeaWidget(teaModel: teaModels[position]);
          //       }
          //       ),
          //     ),
          //   ),
          // )
      ),
    );
  }
}