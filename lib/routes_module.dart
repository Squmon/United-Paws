import 'dart:async';

import 'package:flutter/material.dart';
import 'package:united_paws/data_base_interface.dart';
import 'package:united_paws/global_module.dart';
import 'package:yandex_mapkit/yandex_mapkit.dart';
import 'map_interface.dart';

//начальные окна
class MainWindow extends StatelessWidget {
  const MainWindow({super.key});

  @override
  Widget build(BuildContext context) => Material(
          child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text("Добро пожаловать!"),
          ActionTextButton("регистрация", () {
            Navigator.pushNamed(context, "/registration");
          }),
          ActionTextButton("авторизация", () {
            Navigator.pushNamed(context, "/authorization");
          })
        ],
      ));
}

class AuthorizationWindow extends StatelessWidget {
  late String email;
  late String password;
  AuthorizationWindow({super.key});

  @override
  Widget build(BuildContext context) => Material(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
              const Text("Авторизация", textScaleFactor: 3),
            TextFormField(
              decoration: const InputDecoration(hintText: "почта"),
              onChanged: (String value) {
                email = value;
              },
            ),
            TextFormField(
              decoration: const InputDecoration(hintText: "пароль"),
              obscureText: true,
              onChanged: (String value) {
                password = value;
              },
            ),
            ActionTextButton("войти", () {
              var k = getUserByEmail(email);
              if (k != null) {
                if (correctPasswords(k.id, password)) {
                  currentUserInfo = k;
                  Navigator.pushNamed(context, "/home");
                } else {
                  print("неверный пароль");
                }
              } else {
                print("такого пользователя не существует");
              }
            })
                  ],
                ),
          ));
}

class RegistrationWindow extends StatelessWidget {
  late String email;
  late String name;
  late String phoneNumber;
  late String password;
  RegistrationWindow({super.key});

  @override
  Widget build(BuildContext context) => Material(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("Регистрация", textScaleFactor: 3,),
            TextFormField(
              decoration: const InputDecoration(hintText: "Имя"),
              onChanged: (String value) {
                name = value;
              },
            ),
            TextFormField(
              decoration: const InputDecoration(hintText: "Почта"),
              onChanged: (String value) {
                email = value;
              },
            ),
            TextFormField(
              decoration: const InputDecoration(hintText: "Номер телефона"),
              keyboardType: TextInputType.number,
              onChanged: (String value) {
                phoneNumber = value;
              },
            ),
            TextFormField(
              decoration: const InputDecoration(hintText: "Пароль"),
              obscureText: true,
              onChanged: (String value) {
                password = value;
              },
            ),
            ActionTextButton("зарегистрироваться", () {
              try {
                currentUserInfo =
                    registerUser(name, email, phoneNumber, password);
                Navigator.pushNamed(context, "/home");
              } catch (EQUALUSERS) {
                print("error");
              }
            })
                  ],
                ),
          ));
}

abstract class WindowPage {
  AppBar? getAppBar() {
    return null;
  }

  FloatingActionButtonsArray? getActionButtons(context){
    return null;
  }
  
}

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<StatefulWidget> createState() => _Home();
}

class FloatingActionButtonsArray extends StatelessWidget{

  List<Widget>childrens;

  FloatingActionButtonsArray(this.childrens, {super.key});

  @override
  Widget build(BuildContext context) {
    List<Widget> a = [];
    for (var c in childrens){
      a.add(c);
      if (c != childrens.last){
        a.add(const SizedBox(height: 10,));
      }
    }

    return Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: a); 
  }

}

class _Home extends State<Home> {
  int currentPage = 0;

  final List _allPages = [
    ProfileWindow(currentUserInfo),
    MapWindow(currentUserInfo),
    PostsWindow(POSTS),
    ContactsWindow(currentUserInfo)
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _allPages[currentPage].getAppBar(),
      floatingActionButton: _allPages[currentPage].getActionButtons(context),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      body: _allPages[currentPage],
      bottomNavigationBar: BottomNavigationBar(
        onTap: (value) {
          setState(() {
            currentPage = value;
          });
        },
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.account_circle), label: "Аккаунт"),
          BottomNavigationBarItem(icon: Icon(Icons.map), label: "Карта"),
          BottomNavigationBarItem(icon: Icon(Icons.newspaper), label: "Посты"),
          BottomNavigationBarItem(
              icon: Icon(Icons.contacts), label: "Контакты"),
        ],
        currentIndex: currentPage,
        selectedItemColor: Colors.amber[700],
      ),
    );
  }
}

//функциональные окна

class ProfileWindow extends StatelessWidget implements WindowPage {
  final AppUser userInfo;
  const ProfileWindow(this.userInfo, {super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.symmetric(
                horizontal: 10, vertical: 20),
            child: Center(
              child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    const Icon(
                      Icons.account_box,
                      size: 200,
                    ),
                    Text(
                      "Имя пользователя: ${userInfo.name}",
                      style: const TextStyle(fontSize: 20),
                    ),
                    Text("email: ${userInfo.email}",
                        style: const TextStyle(fontSize: 20)),
                    Text("номер телефона: ${userInfo.phoneNumber}",
                        style: const TextStyle(fontSize: 20)),
                    ActionTextButton("выйти", () {
                      Navigator.pushNamed(context, "/");
                    })
                  ]),
            ),
          )
        ],
      ),
    );
  }

  @override
  AppBar? getAppBar() {
    return AppBar(
      title: Text("Профиль"),
      leading: Icon(Icons.account_box),
    );
  }
  
  @override
  FloatingActionButtonsArray? getActionButtons(context) {
    return FloatingActionButtonsArray([FloatingActionButton(child: Icon(Icons.chat), onPressed: () {})]);
  }
}

class ContactsWindow extends StatefulWidget implements WindowPage {
  final AppUser userInfo;
  const ContactsWindow(this.userInfo, {super.key});

  @override
  AppBar? getAppBar() {
    return AppBar(
      title: Text("Контакты"),
      leading: Icon(Icons.phone),
    );
  }
  
  @override
  FloatingActionButtonsArray? getActionButtons(context) {
    return null;
  }
  
  @override
  State<StatefulWidget> createState() => _ContactsWindow();
}

class _ContactsWindow extends State<ContactsWindow>{

  ListView getContactslist() {
    List<Widget> l = [];
    for (var p in USERS) {
      l.add(Card(child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [Icon(Icons.account_circle), SizedBox(width: 10.0,), Text(p.name)]),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(p.phoneNumber),
            )
          ],
        ),
      ),));
      l.add(const SizedBox(
        height: 10.0,
      ));
    }
    return ListView(
        children: l,
        scrollDirection: Axis.vertical,
        padding: EdgeInsets.symmetric(horizontal: 10.0));
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(child: getContactslist())
        ],
      ),
    );
  }

}

class MapWindow extends StatelessWidget implements WindowPage {
  final AppUser userInfo;
  const MapWindow(this.userInfo, {super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      child:MapWidget()
      /*child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [Text("map")],
      ),*/
    );
  }

  @override
  AppBar? getAppBar() {
    return AppBar(
      title: Text("Карта"),
      leading: Icon(Icons.map),
    );
  }
  
  @override
  FloatingActionButtonsArray? getActionButtons(context) => null;
}

class _PostWidget extends StatelessWidget {
  final Post p;
  _PostWidget(this.p);
  @override
  Widget build(BuildContext context) => Container(
    padding: EdgeInsets.all(10.0),
    decoration: BoxDecoration(color: Colors.black38, borderRadius: BorderRadius.circular(10)),
    child:Column(
      crossAxisAlignment: CrossAxisAlignment.start,
        children: [Text(p.head, textScaleFactor: 3.0), Text("автор: ${p.author.name}"), Text(p.content)],
      ));
}

class PostsWindow extends StatefulWidget implements WindowPage {
  List<Post> postsList = [];
  PostsWindow(this.postsList, {super.key});
  @override
  State<StatefulWidget> createState() => _PostsWindow(postsList);
  @override
  AppBar? getAppBar() {
    return AppBar(leading: Icon(Icons.newspaper), title: Text("Посты"));
  }
  
  @override
  FloatingActionButtonsArray? getActionButtons(context) {
    return FloatingActionButtonsArray([
      FloatingActionButton(child: Icon(Icons.add), onPressed: () {Navigator.pushNamed(context, "/newpost");}),
    ]);
  }
}

class _PostsWindow extends State<PostsWindow> {
  List<Post> postsList = [];
  late ListView wl;
  _PostsWindow(this.postsList);

  ListView getPostWidgetlist() {
    List<Widget> l = [];
    for (var p in postsList) {
      l.add(_PostWidget(p));
      l.add(const SizedBox(height: 10.0,));
    }
    return ListView(children: l, scrollDirection: Axis.vertical, padding: EdgeInsets.symmetric(horizontal: 10.0));
  }

  void update_posts() {
    setState(() {
      wl = getPostWidgetlist();
    });
  }

  @override
  Widget build(BuildContext context) {
    wl = getPostWidgetlist();
    return Material(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(vertical: 20.0),
            child: Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 10.0),
                  child: FloatingActionButton.extended(onPressed: update_posts, label: Text("обновить"), icon: const Icon(Icons.update)),
                ),
              ],
            ),
          ),
          Expanded(child: wl)
        ],
      ),
    );
  }
}

class CreateNewPostWindow extends StatelessWidget {
  String content = "";
  String name = '';

  CreateNewPostWindow({super.key});
  @override
  Widget build(BuildContext context) {
    return Material(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        verticalDirection: VerticalDirection.down,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(vertical: 50.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextFormField(
                  decoration: const InputDecoration(labelText: "Заголовок"),
                  onChanged: (String value) {
                    name = value;
                  },
                ),
                TextFormField(
                  decoration: const InputDecoration(hintText: "Содержание"),
                  onChanged: (String value) {
                    content = value;
                  },
                  minLines: 2,
                  maxLines: 10,
                ),
                ActionTextButton("Опубликовать", () {
                  Future(() {POSTS.add(Post(name, content, currentUserInfo));});
                })
              ],
            ),
          )
        ],
      ),
    );
  }
}

class MapWidget extends StatefulWidget{
  @override
  State<StatefulWidget> createState() => _MapWidget();
}
class _MapWidget extends State<MapWidget>{
  final mapControllerCompleter = Completer<YandexMapController>();
  @override
  Widget build(BuildContext context) {
    return Material(child: 
      YandexMap(onMapCreated: (controller) {
        
        mapControllerCompleter.complete(controller);
      },)
    ,);
  }

}