import 'package:m_test/generated/json/base/json_convert_content.dart';
import 'package:m_test/network/model/response/user_response_list_entity.dart';

UserResponseListEntity $UserResponseListEntityFromJson(
    Map<String, dynamic> json) {
  final UserResponseListEntity userResponseListEntity = UserResponseListEntity();
  final List<UserResponseListUsers>? users = (json['users'] as List<dynamic>?)
      ?.map(
          (e) =>
      jsonConvert.convert<UserResponseListUsers>(e) as UserResponseListUsers)
      .toList();
  if (users != null) {
    userResponseListEntity.users = users;
  }
  final int? total = jsonConvert.convert<int>(json['total']);
  if (total != null) {
    userResponseListEntity.total = total;
  }
  final int? skip = jsonConvert.convert<int>(json['skip']);
  if (skip != null) {
    userResponseListEntity.skip = skip;
  }
  final int? limit = jsonConvert.convert<int>(json['limit']);
  if (limit != null) {
    userResponseListEntity.limit = limit;
  }
  return userResponseListEntity;
}

Map<String, dynamic> $UserResponseListEntityToJson(
    UserResponseListEntity entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['users'] = entity.users?.map((v) => v.toJson()).toList();
  data['total'] = entity.total;
  data['skip'] = entity.skip;
  data['limit'] = entity.limit;
  return data;
}

extension UserResponseListEntityExtension on UserResponseListEntity {
  UserResponseListEntity copyWith({
    List<UserResponseListUsers>? users,
    int? total,
    int? skip,
    int? limit,
  }) {
    return UserResponseListEntity()
      ..users = users ?? this.users
      ..total = total ?? this.total
      ..skip = skip ?? this.skip
      ..limit = limit ?? this.limit;
  }
}

UserResponseListUsers $UserResponseListUsersFromJson(
    Map<String, dynamic> json) {
  final UserResponseListUsers userResponseListUsers = UserResponseListUsers();
  final int? id = jsonConvert.convert<int>(json['id']);
  if (id != null) {
    userResponseListUsers.id = id;
  }
  final String? firstName = jsonConvert.convert<String>(json['firstName']);
  if (firstName != null) {
    userResponseListUsers.firstName = firstName;
  }
  final String? lastName = jsonConvert.convert<String>(json['lastName']);
  if (lastName != null) {
    userResponseListUsers.lastName = lastName;
  }
  final String? maidenName = jsonConvert.convert<String>(json['maidenName']);
  if (maidenName != null) {
    userResponseListUsers.maidenName = maidenName;
  }
  final int? age = jsonConvert.convert<int>(json['age']);
  if (age != null) {
    userResponseListUsers.age = age;
  }
  final String? gender = jsonConvert.convert<String>(json['gender']);
  if (gender != null) {
    userResponseListUsers.gender = gender;
  }
  final String? email = jsonConvert.convert<String>(json['email']);
  if (email != null) {
    userResponseListUsers.email = email;
  }
  final String? phone = jsonConvert.convert<String>(json['phone']);
  if (phone != null) {
    userResponseListUsers.phone = phone;
  }
  final String? username = jsonConvert.convert<String>(json['username']);
  if (username != null) {
    userResponseListUsers.username = username;
  }
  final String? password = jsonConvert.convert<String>(json['password']);
  if (password != null) {
    userResponseListUsers.password = password;
  }
  final String? birthDate = jsonConvert.convert<String>(json['birthDate']);
  if (birthDate != null) {
    userResponseListUsers.birthDate = birthDate;
  }
  final String? image = jsonConvert.convert<String>(json['image']);
  if (image != null) {
    userResponseListUsers.image = image;
  }
  final String? bloodGroup = jsonConvert.convert<String>(json['bloodGroup']);
  if (bloodGroup != null) {
    userResponseListUsers.bloodGroup = bloodGroup;
  }
  final double? height = jsonConvert.convert<double>(json['height']);
  if (height != null) {
    userResponseListUsers.height = height;
  }
  final double? weight = jsonConvert.convert<double>(json['weight']);
  if (weight != null) {
    userResponseListUsers.weight = weight;
  }
  final String? eyeColor = jsonConvert.convert<String>(json['eyeColor']);
  if (eyeColor != null) {
    userResponseListUsers.eyeColor = eyeColor;
  }
  final UserResponseListUsersHair? hair = jsonConvert.convert<
      UserResponseListUsersHair>(json['hair']);
  if (hair != null) {
    userResponseListUsers.hair = hair;
  }
  final String? ip = jsonConvert.convert<String>(json['ip']);
  if (ip != null) {
    userResponseListUsers.ip = ip;
  }
  final UserResponseListUsersAddress? address = jsonConvert.convert<
      UserResponseListUsersAddress>(json['address']);
  if (address != null) {
    userResponseListUsers.address = address;
  }
  final String? macAddress = jsonConvert.convert<String>(json['macAddress']);
  if (macAddress != null) {
    userResponseListUsers.macAddress = macAddress;
  }
  final String? university = jsonConvert.convert<String>(json['university']);
  if (university != null) {
    userResponseListUsers.university = university;
  }
  final UserResponseListUsersBank? bank = jsonConvert.convert<
      UserResponseListUsersBank>(json['bank']);
  if (bank != null) {
    userResponseListUsers.bank = bank;
  }
  final UserResponseListUsersCompany? company = jsonConvert.convert<
      UserResponseListUsersCompany>(json['company']);
  if (company != null) {
    userResponseListUsers.company = company;
  }
  final String? ein = jsonConvert.convert<String>(json['ein']);
  if (ein != null) {
    userResponseListUsers.ein = ein;
  }
  final String? ssn = jsonConvert.convert<String>(json['ssn']);
  if (ssn != null) {
    userResponseListUsers.ssn = ssn;
  }
  final String? userAgent = jsonConvert.convert<String>(json['userAgent']);
  if (userAgent != null) {
    userResponseListUsers.userAgent = userAgent;
  }
  final UserResponseListUsersCrypto? crypto = jsonConvert.convert<
      UserResponseListUsersCrypto>(json['crypto']);
  if (crypto != null) {
    userResponseListUsers.crypto = crypto;
  }
  final String? role = jsonConvert.convert<String>(json['role']);
  if (role != null) {
    userResponseListUsers.role = role;
  }
  return userResponseListUsers;
}

Map<String, dynamic> $UserResponseListUsersToJson(
    UserResponseListUsers entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['id'] = entity.id;
  data['firstName'] = entity.firstName;
  data['lastName'] = entity.lastName;
  data['maidenName'] = entity.maidenName;
  data['age'] = entity.age;
  data['gender'] = entity.gender;
  data['email'] = entity.email;
  data['phone'] = entity.phone;
  data['username'] = entity.username;
  data['password'] = entity.password;
  data['birthDate'] = entity.birthDate;
  data['image'] = entity.image;
  data['bloodGroup'] = entity.bloodGroup;
  data['height'] = entity.height;
  data['weight'] = entity.weight;
  data['eyeColor'] = entity.eyeColor;
  data['hair'] = entity.hair?.toJson();
  data['ip'] = entity.ip;
  data['address'] = entity.address?.toJson();
  data['macAddress'] = entity.macAddress;
  data['university'] = entity.university;
  data['bank'] = entity.bank?.toJson();
  data['company'] = entity.company?.toJson();
  data['ein'] = entity.ein;
  data['ssn'] = entity.ssn;
  data['userAgent'] = entity.userAgent;
  data['crypto'] = entity.crypto?.toJson();
  data['role'] = entity.role;
  return data;
}

extension UserResponseListUsersExtension on UserResponseListUsers {
  UserResponseListUsers copyWith({
    int? id,
    String? firstName,
    String? lastName,
    String? maidenName,
    int? age,
    String? gender,
    String? email,
    String? phone,
    String? username,
    String? password,
    String? birthDate,
    String? image,
    String? bloodGroup,
    double? height,
    double? weight,
    String? eyeColor,
    UserResponseListUsersHair? hair,
    String? ip,
    UserResponseListUsersAddress? address,
    String? macAddress,
    String? university,
    UserResponseListUsersBank? bank,
    UserResponseListUsersCompany? company,
    String? ein,
    String? ssn,
    String? userAgent,
    UserResponseListUsersCrypto? crypto,
    String? role,
  }) {
    return UserResponseListUsers()
      ..id = id ?? this.id
      ..firstName = firstName ?? this.firstName
      ..lastName = lastName ?? this.lastName
      ..maidenName = maidenName ?? this.maidenName
      ..age = age ?? this.age
      ..gender = gender ?? this.gender
      ..email = email ?? this.email
      ..phone = phone ?? this.phone
      ..username = username ?? this.username
      ..password = password ?? this.password
      ..birthDate = birthDate ?? this.birthDate
      ..image = image ?? this.image
      ..bloodGroup = bloodGroup ?? this.bloodGroup
      ..height = height ?? this.height
      ..weight = weight ?? this.weight
      ..eyeColor = eyeColor ?? this.eyeColor
      ..hair = hair ?? this.hair
      ..ip = ip ?? this.ip
      ..address = address ?? this.address
      ..macAddress = macAddress ?? this.macAddress
      ..university = university ?? this.university
      ..bank = bank ?? this.bank
      ..company = company ?? this.company
      ..ein = ein ?? this.ein
      ..ssn = ssn ?? this.ssn
      ..userAgent = userAgent ?? this.userAgent
      ..crypto = crypto ?? this.crypto
      ..role = role ?? this.role;
  }
}

UserResponseListUsersHair $UserResponseListUsersHairFromJson(
    Map<String, dynamic> json) {
  final UserResponseListUsersHair userResponseListUsersHair = UserResponseListUsersHair();
  final String? color = jsonConvert.convert<String>(json['color']);
  if (color != null) {
    userResponseListUsersHair.color = color;
  }
  final String? type = jsonConvert.convert<String>(json['type']);
  if (type != null) {
    userResponseListUsersHair.type = type;
  }
  return userResponseListUsersHair;
}

Map<String, dynamic> $UserResponseListUsersHairToJson(
    UserResponseListUsersHair entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['color'] = entity.color;
  data['type'] = entity.type;
  return data;
}

extension UserResponseListUsersHairExtension on UserResponseListUsersHair {
  UserResponseListUsersHair copyWith({
    String? color,
    String? type,
  }) {
    return UserResponseListUsersHair()
      ..color = color ?? this.color
      ..type = type ?? this.type;
  }
}

UserResponseListUsersAddress $UserResponseListUsersAddressFromJson(
    Map<String, dynamic> json) {
  final UserResponseListUsersAddress userResponseListUsersAddress = UserResponseListUsersAddress();
  final String? address = jsonConvert.convert<String>(json['address']);
  if (address != null) {
    userResponseListUsersAddress.address = address;
  }
  final String? city = jsonConvert.convert<String>(json['city']);
  if (city != null) {
    userResponseListUsersAddress.city = city;
  }
  final String? state = jsonConvert.convert<String>(json['state']);
  if (state != null) {
    userResponseListUsersAddress.state = state;
  }
  final String? stateCode = jsonConvert.convert<String>(json['stateCode']);
  if (stateCode != null) {
    userResponseListUsersAddress.stateCode = stateCode;
  }
  final String? postalCode = jsonConvert.convert<String>(json['postalCode']);
  if (postalCode != null) {
    userResponseListUsersAddress.postalCode = postalCode;
  }
  final UserResponseListUsersAddressCoordinates? coordinates = jsonConvert
      .convert<UserResponseListUsersAddressCoordinates>(json['coordinates']);
  if (coordinates != null) {
    userResponseListUsersAddress.coordinates = coordinates;
  }
  final String? country = jsonConvert.convert<String>(json['country']);
  if (country != null) {
    userResponseListUsersAddress.country = country;
  }
  return userResponseListUsersAddress;
}

Map<String, dynamic> $UserResponseListUsersAddressToJson(
    UserResponseListUsersAddress entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['address'] = entity.address;
  data['city'] = entity.city;
  data['state'] = entity.state;
  data['stateCode'] = entity.stateCode;
  data['postalCode'] = entity.postalCode;
  data['coordinates'] = entity.coordinates?.toJson();
  data['country'] = entity.country;
  return data;
}

extension UserResponseListUsersAddressExtension on UserResponseListUsersAddress {
  UserResponseListUsersAddress copyWith({
    String? address,
    String? city,
    String? state,
    String? stateCode,
    String? postalCode,
    UserResponseListUsersAddressCoordinates? coordinates,
    String? country,
  }) {
    return UserResponseListUsersAddress()
      ..address = address ?? this.address
      ..city = city ?? this.city
      ..state = state ?? this.state
      ..stateCode = stateCode ?? this.stateCode
      ..postalCode = postalCode ?? this.postalCode
      ..coordinates = coordinates ?? this.coordinates
      ..country = country ?? this.country;
  }
}

UserResponseListUsersAddressCoordinates $UserResponseListUsersAddressCoordinatesFromJson(
    Map<String, dynamic> json) {
  final UserResponseListUsersAddressCoordinates userResponseListUsersAddressCoordinates = UserResponseListUsersAddressCoordinates();
  final double? lat = jsonConvert.convert<double>(json['lat']);
  if (lat != null) {
    userResponseListUsersAddressCoordinates.lat = lat;
  }
  final double? lng = jsonConvert.convert<double>(json['lng']);
  if (lng != null) {
    userResponseListUsersAddressCoordinates.lng = lng;
  }
  return userResponseListUsersAddressCoordinates;
}

Map<String, dynamic> $UserResponseListUsersAddressCoordinatesToJson(
    UserResponseListUsersAddressCoordinates entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['lat'] = entity.lat;
  data['lng'] = entity.lng;
  return data;
}

extension UserResponseListUsersAddressCoordinatesExtension on UserResponseListUsersAddressCoordinates {
  UserResponseListUsersAddressCoordinates copyWith({
    double? lat,
    double? lng,
  }) {
    return UserResponseListUsersAddressCoordinates()
      ..lat = lat ?? this.lat
      ..lng = lng ?? this.lng;
  }
}

UserResponseListUsersBank $UserResponseListUsersBankFromJson(
    Map<String, dynamic> json) {
  final UserResponseListUsersBank userResponseListUsersBank = UserResponseListUsersBank();
  final String? cardExpire = jsonConvert.convert<String>(json['cardExpire']);
  if (cardExpire != null) {
    userResponseListUsersBank.cardExpire = cardExpire;
  }
  final String? cardNumber = jsonConvert.convert<String>(json['cardNumber']);
  if (cardNumber != null) {
    userResponseListUsersBank.cardNumber = cardNumber;
  }
  final String? cardType = jsonConvert.convert<String>(json['cardType']);
  if (cardType != null) {
    userResponseListUsersBank.cardType = cardType;
  }
  final String? currency = jsonConvert.convert<String>(json['currency']);
  if (currency != null) {
    userResponseListUsersBank.currency = currency;
  }
  final String? iban = jsonConvert.convert<String>(json['iban']);
  if (iban != null) {
    userResponseListUsersBank.iban = iban;
  }
  return userResponseListUsersBank;
}

Map<String, dynamic> $UserResponseListUsersBankToJson(
    UserResponseListUsersBank entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['cardExpire'] = entity.cardExpire;
  data['cardNumber'] = entity.cardNumber;
  data['cardType'] = entity.cardType;
  data['currency'] = entity.currency;
  data['iban'] = entity.iban;
  return data;
}

extension UserResponseListUsersBankExtension on UserResponseListUsersBank {
  UserResponseListUsersBank copyWith({
    String? cardExpire,
    String? cardNumber,
    String? cardType,
    String? currency,
    String? iban,
  }) {
    return UserResponseListUsersBank()
      ..cardExpire = cardExpire ?? this.cardExpire
      ..cardNumber = cardNumber ?? this.cardNumber
      ..cardType = cardType ?? this.cardType
      ..currency = currency ?? this.currency
      ..iban = iban ?? this.iban;
  }
}

UserResponseListUsersCompany $UserResponseListUsersCompanyFromJson(
    Map<String, dynamic> json) {
  final UserResponseListUsersCompany userResponseListUsersCompany = UserResponseListUsersCompany();
  final String? department = jsonConvert.convert<String>(json['department']);
  if (department != null) {
    userResponseListUsersCompany.department = department;
  }
  final String? name = jsonConvert.convert<String>(json['name']);
  if (name != null) {
    userResponseListUsersCompany.name = name;
  }
  final String? title = jsonConvert.convert<String>(json['title']);
  if (title != null) {
    userResponseListUsersCompany.title = title;
  }
  final UserResponseListUsersCompanyAddress? address = jsonConvert.convert<
      UserResponseListUsersCompanyAddress>(json['address']);
  if (address != null) {
    userResponseListUsersCompany.address = address;
  }
  return userResponseListUsersCompany;
}

Map<String, dynamic> $UserResponseListUsersCompanyToJson(
    UserResponseListUsersCompany entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['department'] = entity.department;
  data['name'] = entity.name;
  data['title'] = entity.title;
  data['address'] = entity.address?.toJson();
  return data;
}

extension UserResponseListUsersCompanyExtension on UserResponseListUsersCompany {
  UserResponseListUsersCompany copyWith({
    String? department,
    String? name,
    String? title,
    UserResponseListUsersCompanyAddress? address,
  }) {
    return UserResponseListUsersCompany()
      ..department = department ?? this.department
      ..name = name ?? this.name
      ..title = title ?? this.title
      ..address = address ?? this.address;
  }
}

UserResponseListUsersCompanyAddress $UserResponseListUsersCompanyAddressFromJson(
    Map<String, dynamic> json) {
  final UserResponseListUsersCompanyAddress userResponseListUsersCompanyAddress = UserResponseListUsersCompanyAddress();
  final String? address = jsonConvert.convert<String>(json['address']);
  if (address != null) {
    userResponseListUsersCompanyAddress.address = address;
  }
  final String? city = jsonConvert.convert<String>(json['city']);
  if (city != null) {
    userResponseListUsersCompanyAddress.city = city;
  }
  final String? state = jsonConvert.convert<String>(json['state']);
  if (state != null) {
    userResponseListUsersCompanyAddress.state = state;
  }
  final String? stateCode = jsonConvert.convert<String>(json['stateCode']);
  if (stateCode != null) {
    userResponseListUsersCompanyAddress.stateCode = stateCode;
  }
  final String? postalCode = jsonConvert.convert<String>(json['postalCode']);
  if (postalCode != null) {
    userResponseListUsersCompanyAddress.postalCode = postalCode;
  }
  final UserResponseListUsersCompanyAddressCoordinates? coordinates = jsonConvert
      .convert<UserResponseListUsersCompanyAddressCoordinates>(
      json['coordinates']);
  if (coordinates != null) {
    userResponseListUsersCompanyAddress.coordinates = coordinates;
  }
  final String? country = jsonConvert.convert<String>(json['country']);
  if (country != null) {
    userResponseListUsersCompanyAddress.country = country;
  }
  return userResponseListUsersCompanyAddress;
}

Map<String, dynamic> $UserResponseListUsersCompanyAddressToJson(
    UserResponseListUsersCompanyAddress entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['address'] = entity.address;
  data['city'] = entity.city;
  data['state'] = entity.state;
  data['stateCode'] = entity.stateCode;
  data['postalCode'] = entity.postalCode;
  data['coordinates'] = entity.coordinates?.toJson();
  data['country'] = entity.country;
  return data;
}

extension UserResponseListUsersCompanyAddressExtension on UserResponseListUsersCompanyAddress {
  UserResponseListUsersCompanyAddress copyWith({
    String? address,
    String? city,
    String? state,
    String? stateCode,
    String? postalCode,
    UserResponseListUsersCompanyAddressCoordinates? coordinates,
    String? country,
  }) {
    return UserResponseListUsersCompanyAddress()
      ..address = address ?? this.address
      ..city = city ?? this.city
      ..state = state ?? this.state
      ..stateCode = stateCode ?? this.stateCode
      ..postalCode = postalCode ?? this.postalCode
      ..coordinates = coordinates ?? this.coordinates
      ..country = country ?? this.country;
  }
}

UserResponseListUsersCompanyAddressCoordinates $UserResponseListUsersCompanyAddressCoordinatesFromJson(
    Map<String, dynamic> json) {
  final UserResponseListUsersCompanyAddressCoordinates userResponseListUsersCompanyAddressCoordinates = UserResponseListUsersCompanyAddressCoordinates();
  final double? lat = jsonConvert.convert<double>(json['lat']);
  if (lat != null) {
    userResponseListUsersCompanyAddressCoordinates.lat = lat;
  }
  final double? lng = jsonConvert.convert<double>(json['lng']);
  if (lng != null) {
    userResponseListUsersCompanyAddressCoordinates.lng = lng;
  }
  return userResponseListUsersCompanyAddressCoordinates;
}

Map<String, dynamic> $UserResponseListUsersCompanyAddressCoordinatesToJson(
    UserResponseListUsersCompanyAddressCoordinates entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['lat'] = entity.lat;
  data['lng'] = entity.lng;
  return data;
}

extension UserResponseListUsersCompanyAddressCoordinatesExtension on UserResponseListUsersCompanyAddressCoordinates {
  UserResponseListUsersCompanyAddressCoordinates copyWith({
    double? lat,
    double? lng,
  }) {
    return UserResponseListUsersCompanyAddressCoordinates()
      ..lat = lat ?? this.lat
      ..lng = lng ?? this.lng;
  }
}

UserResponseListUsersCrypto $UserResponseListUsersCryptoFromJson(
    Map<String, dynamic> json) {
  final UserResponseListUsersCrypto userResponseListUsersCrypto = UserResponseListUsersCrypto();
  final String? coin = jsonConvert.convert<String>(json['coin']);
  if (coin != null) {
    userResponseListUsersCrypto.coin = coin;
  }
  final String? wallet = jsonConvert.convert<String>(json['wallet']);
  if (wallet != null) {
    userResponseListUsersCrypto.wallet = wallet;
  }
  final String? network = jsonConvert.convert<String>(json['network']);
  if (network != null) {
    userResponseListUsersCrypto.network = network;
  }
  return userResponseListUsersCrypto;
}

Map<String, dynamic> $UserResponseListUsersCryptoToJson(
    UserResponseListUsersCrypto entity) {
  final Map<String, dynamic> data = <String, dynamic>{};
  data['coin'] = entity.coin;
  data['wallet'] = entity.wallet;
  data['network'] = entity.network;
  return data;
}

extension UserResponseListUsersCryptoExtension on UserResponseListUsersCrypto {
  UserResponseListUsersCrypto copyWith({
    String? coin,
    String? wallet,
    String? network,
  }) {
    return UserResponseListUsersCrypto()
      ..coin = coin ?? this.coin
      ..wallet = wallet ?? this.wallet
      ..network = network ?? this.network;
  }
}