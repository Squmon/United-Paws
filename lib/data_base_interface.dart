List<AppUser> USERS = [];
List<Post> POSTS = [];

late AppUser currentUserInfo;

int lastId = 0;

class AppUser {
  final String name;
  final String email;
  final String phoneNumber;
  final int id;
  final int userType = 0;
  final List<AppUser> contacts = [];
  String password;
  AppUser(this.name, this.email, this.phoneNumber, this.password, this.id);
}

class Post {
  final AppUser author;
  String head;
  String content;
  Post(this.head, this.content, this.author);
}

dynamic getUserByEmail(String email) {
  for (var u in USERS) {
    if (u.email == email) {
      return u;
    }
  }
  return null;
}

dynamic getUserById(int id) {
  for (var u in USERS) {
    if (u.id == id) {
      return u;
    }
  }
  return null;
}

bool correctPasswords(int userId, String password){
  return getUserById(userId).password == password;
}

AppUser registerUser(name, email, phoneNumber, password) {
  if (getUserByEmail(email) == null) {
    AppUser A = AppUser(name, email, phoneNumber, password, lastId);
    lastId += 1;
    USERS.add(A);
    return A;
  } else {
    throw Exception("EQUALUSERS");
  }
}

AppUser authorisation(email, password) {
  AppUser k = getUserByEmail(email);
  if (k.email != "NONEUSER" && k.password == password) {
    return k;
  } else {
    throw Exception("UNCORRECTDATA");
  }
}
