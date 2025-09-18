class UserModel {
  String name = "UnKnown";
  String userId = "";
  String gender = "";
  String email = "";
  String password = "";
  String weightUnit = "";
  String heightUnit = "";
  double weight = 0.0;
  double height = 0.0;
  String age = "";
  bool paidUser = false;
  UserModel.empty();

  UserModel(
      {required this.name,
      required this.email,
      required this.password,
      required this.gender,
      required this.weightUnit,
      required this.paidUser,
      required this.weight});

  UserModel copyWith({
    String? name,
    String? email,
    String? password,
    String? userId,
    String? gender,
    String? weightUnit,
    String? heightUnit,
    double? weight,
    double? height,
    bool? paidUser,
    String? age,
  }) {
    return UserModel(
      name: name ?? this.name,
      email: email ?? this.email,
      password: password ?? this.password,
      gender: gender ?? this.gender,
      weight: weight ?? this.weight,
      weightUnit: weightUnit ?? this.weightUnit,
      paidUser: paidUser ?? this.paidUser,
    );
  }

  Map<String, dynamic> toSignUpJson() {
    return {
      "email": email,
      "password": password,
      "name": name,
    };
  }

  UserModel.fromJson(Map<String, dynamic> json) {
    userId = json["_id"] ?? json["id"] ?? userId;
    email = json["email"] ?? email;
    password = json["password"] ?? password;
    name = json["name"] ?? name;
    gender = json["gender"] ?? gender;
    heightUnit = json["heightUnit"] ?? heightUnit;
    weightUnit = json["weightUnit"] ?? weightUnit;
    weight =
        json["weight"] != null ? (json["weight"] as num).toDouble() : weight;
    height =
        json["height"] != null ? (json["height"] as num).toDouble() : height;
    age = json["age"]  ?? age;
    paidUser= json["paidUser"] ?? paidUser;
  }

  Map<String, dynamic> toJson() {
    return {
      "_id": userId,
      "name": name,
      "email": email,
      "gender": gender,
      "heightUnit": heightUnit,
      "weightUnit": weightUnit,
      "password": password,
      "weight": weight,
      "height": height,
      "age": age,
      "paidUser": paidUser
    };
  }

  @override
  String toString() {
    return 'UserModel{'
        'userId: $userId, '
        'name: $name, '
        'email: $email, '
        'gender: $gender, '
        'heightUnit: $heightUnit, '
        'weightUnit: $weightUnit, '
        'password: $password, '
        'weight: $weight, '
        'height: $height, '
        'age: $age, '
        'paidUser: $paidUser'
        '}';
  }
}
