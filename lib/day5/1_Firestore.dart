import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import '../firebase_options.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {

  final FirebaseFirestore fs = FirebaseFirestore.instance;
  // fs 객체를 통해 collection 접근
  // users 컬렉션에 접근하고자한다면 fs.collection("users")
  // users 컬렉션 삽입 -> fs.collection("users").add()
  // users 컬렉션 읽기 -> fs.collection("users").get()
  // users 컬렉션 수정 -> fs.collection("users").update()
  // users 컬렉션 삭제 -> fs.collection("users").delete()

  Future<void> createUser() async{
    // Map<String, dynamic> user = {
    //   "name" : "홍길동",
    //   "age" : 30,
    //   "addr" : "인천",
    //   "cdate" : Timestamp.now()
    // };

    // 문서 번호(ID)를 자동 생성 - 대부분의 상황에서 권장
    // await fs.collection("users").add(
    //     {
    //       "name" : "홍길동",
    //       "age" : 30,
    //       "addr" : "인천",
    //       "cdate" : Timestamp.now()
    //     }
    // );

    // 문서 ID를 직접 생성 - 문서 ID 중복 위험 조심하기
    await fs.collection("users").doc("abc").set({
          "name" : "박영희",
          "age" : 151,
          "addr" : "서울",
          "cdate" : Timestamp.now()
    });
  }

  Future<void> readUser() async{
    // 기본
    // final snapshot = await fs.collection("users").get();
    
    // 정렬 - 오름차순
    // final snapshot = await fs.collection("users").orderBy("age").get();
    
    // 정렬 - 내림차순
    // final snapshot = await fs.collection("users").orderBy("age", descending: true).get();
    
    // 조건 + 정렬 - age가 20 이상인 데이터 출력 + 오름차순
    // final snapshot = await fs.collection("users").where("age", isGreaterThan: 20).orderBy("age").get();
    
    // 조건 - 이것저것 둘러보기
    final snapshot = await fs.collection("users").where("age", isGreaterThan: 20).orderBy("age").get();
    
    // print(snapshot.docs[0].data());
    for(var doc in snapshot.docs) {
      Map<String, dynamic> data = doc.data();
      print(data);
      print("docId : ${doc.id}, name : ${data["name"]}, age : ${data["age"]}");
    }
  }

  Future<void> updateUser() async{
    await fs.collection("users").doc("documentIDqqq").update({
      // Map<String, dynamic>
      "name" : "김철수",
      "age" : 25
    });
  }

  Future<void> deleteUser() async{
    await fs.collection("users").doc("abc").delete();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: createUser,
                child: Text("삽입")
              ),
              ElevatedButton(
                onPressed: readUser,
                child: Text("목록")
              ),
              ElevatedButton(
                onPressed: updateUser,
                child: Text("수정")
              ),
              ElevatedButton(
                onPressed: deleteUser,
                child: Text("삭제")
              ),
            ],
          ),
        ),
      ),
    );
  }
}
