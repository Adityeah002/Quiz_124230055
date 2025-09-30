  import 'package:flutter/material.dart';
  import 'package:kuis/models/animal_list.dart';
  import 'package:kuis/screens/detail_page.dart';
  import 'package:kuis/screens/login_page.dart';
  import 'package:kuis/screens/profile_page.dart';


  class HomePage extends StatelessWidget {
    final String username;
    final String? alamat;
    const HomePage({super.key, required this.username, this.alamat});

    @override
    Widget build(BuildContext context) {
      return Scaffold(
        appBar: AppBar(
          title: Text("Animal List Page"),
          actions: [
            IconButton(
              onPressed: (){
                Navigator.push(
                  context, 
                  MaterialPageRoute(
                    builder: (context){
              return ProfilePage();
            }));
            }, icon: Icon(Icons.person)),
            IconButton(
              onPressed: (){
                Navigator.pushAndRemoveUntil(
                  context, 
                  MaterialPageRoute(builder: (context){
                    return LoginPage();
                  }),
              (route) => false);
              }, icon: Icon(Icons.logout_outlined,color: Colors.red)),
          ],
        ),
        body: Column(
          children: [
            Text("Selamat datang Kakak $username",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),),
          Expanded(
            child: Padding(
            padding: EdgeInsets.all(20),
            child: GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount:2, mainAxisSpacing: 16, crossAxisSpacing: 16,
              ), 
              itemBuilder: (context, index){
                return _animalCard(context, index);
              },
              itemCount: dummyAnimals.length,
            ),
          ),
              ),
          ],
        ),
      );
      }
  }
      Widget _animalCard(context, int index) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) {
            return DetailPage(index: index);
          }),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.blueAccent.shade100,
          borderRadius: BorderRadius.all(
            Radius.circular(15)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              flex: 3, 
              child: ClipRRect(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(15),
                  topRight: Radius.circular(15),
                ),
                child: Image.network(
                  dummyAnimals[index].image, 
                  fit: BoxFit.contain,
                ),
              ),
            ),
            Expanded(
              flex: 1,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4.0, vertical: 2.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      dummyAnimals[index].name,
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text("Tipe: ${dummyAnimals[index].type}", style: TextStyle(fontSize: 12)),
                    Text("Habitat: ${dummyAnimals[index].habitat[0]}", style: TextStyle(fontSize: 12)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }