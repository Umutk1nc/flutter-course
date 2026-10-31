import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class JsonAPiFutureBuilder extends StatelessWidget{
  const JsonAPiFutureBuilder({super.key});
  
  Future<List<Person>> _loadJson()async{
    try {var jsonString = await rootBundle.loadString('assets/data/people.json');//load json file from assets
      await Future.delayed(Duration(seconds:2));

      Map<String, dynamic> jsonMap = json.decode(jsonString);//decode json string to map
      List<dynamic> peopleList=jsonMap['people'];
      List<Person> people=peopleList.map((element)=>Person.fromJson(element)).toList();
      for(var person in people) {
        debugPrint('ID: ${person.id}');
        debugPrint('Name: ${person.name}');
        debugPrint('Is Male: ${person.isMale}');
        debugPrint('Age: ${person.age}');
        debugPrint('Likes Color: ${person.likesColor.join(', ')}');
        debugPrint('Email: ${person.email}');
        debugPrint('-------------------');
      }
      return people;
    } catch (e) {
        debugPrint('Error loading JSON: $e');
        return [];
    }
  }
  
  
  @override
  Widget build(BuildContext context) {
    return FutureBuilder(future:_loadJson(),builder:(context,snapshot){//snapshot is the result of the future
      if (snapshot.hasData){
        var myPersonList=snapshot.data!;
        return ListView.builder(itemBuilder: (context, index) {
          var oneRowPerson=myPersonList[index];
          return ListTile(
              title: Text(oneRowPerson.name),
              leading: CircleAvatar(child: Text(oneRowPerson.name[0]),),
              tileColor: oneRowPerson.isMale?Colors.blue:Colors.pink,
              subtitle: Text(oneRowPerson.email)

          );
        },
        itemCount: myPersonList.length,
        );
      }
      else if (snapshot.hasError){
        return Center(child: Text("ERROR"),);
      }
      else{
        return Center(child: CircularProgressIndicator(),);//show loading indicator while waiting for the future to complete

      }
    });
  }
}
class Welcome {
    final List<Person> people;

    Welcome({
        required this.people,
    });

    factory Welcome.fromJson(Map<String, dynamic> json) => Welcome(//factory constructor to create a Welcome object from a JSON map
        people: List<Person>.from(json["people"].map((x) => Person.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "people": List<dynamic>.from(people.map((x) => x.toJson())),
    };
}

class Person {
    final int id;
    final String name;
    final bool isMale;
    final int age;
    final List<String> likesColor;
    final String email;

    Person({
        required this.id,
        required this.name,
        required this.isMale,
        required this.age,
        required this.likesColor,
        required this.email,
    });

    factory Person.fromJson(Map<String, dynamic> json) => Person(
        id: json["id"],
        name: json["name"],
        isMale: json["is_male"],
        age: json["age"],
        likesColor: List<String>.from(json["likes_color"].map((x) => x)),
        email: json["email"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "is_male": isMale,
        "age": age,
        "likes_color": List<dynamic>.from(likesColor.map((x) => x)),
        "email": email,
    };
}