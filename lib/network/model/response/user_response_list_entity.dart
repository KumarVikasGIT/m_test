import 'package:m_test/generated/json/base/json_field.dart';
import 'package:m_test/generated/json/user_response_list_entity.g.dart';
import 'dart:convert';
export 'package:m_test/generated/json/user_response_list_entity.g.dart';

@JsonSerializable()
class UserResponseListEntity {
	List<UserResponseListUsers>? users = [];
	int? total = 0;
	int? skip = 0;
	int? limit = 0;

	UserResponseListEntity();

	factory UserResponseListEntity.fromJson(Map<String, dynamic> json) => $UserResponseListEntityFromJson(json);

	Map<String, dynamic> toJson() => $UserResponseListEntityToJson(this);

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class UserResponseListUsers {
	int? id = 0;
	String? firstName = '';
	String? lastName = '';
	String? maidenName = '';
	int? age = 0;
	String? gender = '';
	String? email = '';
	String? phone = '';
	String? username = '';
	String? password = '';
	String? birthDate = '';
	String? image = '';
	String? bloodGroup = '';
	double? height = 0.0;
	double? weight = 0.0;
	String? eyeColor = '';
	UserResponseListUsersHair? hair;
	String? ip = '';
	UserResponseListUsersAddress? address;
	String? macAddress = '';
	String? university = '';
	UserResponseListUsersBank? bank;
	UserResponseListUsersCompany? company;
	String? ein = '';
	String? ssn = '';
	String? userAgent = '';
	UserResponseListUsersCrypto? crypto;
	String? role = '';

	UserResponseListUsers();

	factory UserResponseListUsers.fromJson(Map<String, dynamic> json) => $UserResponseListUsersFromJson(json);

	Map<String, dynamic> toJson() => $UserResponseListUsersToJson(this);

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class UserResponseListUsersHair {
	String? color = '';
	String? type = '';

	UserResponseListUsersHair();

	factory UserResponseListUsersHair.fromJson(Map<String, dynamic> json) => $UserResponseListUsersHairFromJson(json);

	Map<String, dynamic> toJson() => $UserResponseListUsersHairToJson(this);

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class UserResponseListUsersAddress {
	String? address = '';
	String? city = '';
	String? state = '';
	String? stateCode = '';
	String? postalCode = '';
	UserResponseListUsersAddressCoordinates? coordinates;
	String? country = '';

	UserResponseListUsersAddress();

	factory UserResponseListUsersAddress.fromJson(Map<String, dynamic> json) => $UserResponseListUsersAddressFromJson(json);

	Map<String, dynamic> toJson() => $UserResponseListUsersAddressToJson(this);

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class UserResponseListUsersAddressCoordinates {
	double? lat = 0.0;
	double? lng = 0.0;

	UserResponseListUsersAddressCoordinates();

	factory UserResponseListUsersAddressCoordinates.fromJson(Map<String, dynamic> json) => $UserResponseListUsersAddressCoordinatesFromJson(json);

	Map<String, dynamic> toJson() => $UserResponseListUsersAddressCoordinatesToJson(this);

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class UserResponseListUsersBank {
	String? cardExpire = '';
	String? cardNumber = '';
	String? cardType = '';
	String? currency = '';
	String? iban = '';

	UserResponseListUsersBank();

	factory UserResponseListUsersBank.fromJson(Map<String, dynamic> json) => $UserResponseListUsersBankFromJson(json);

	Map<String, dynamic> toJson() => $UserResponseListUsersBankToJson(this);

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class UserResponseListUsersCompany {
	String? department = '';
	String? name = '';
	String? title = '';
	UserResponseListUsersCompanyAddress? address;

	UserResponseListUsersCompany();

	factory UserResponseListUsersCompany.fromJson(Map<String, dynamic> json) => $UserResponseListUsersCompanyFromJson(json);

	Map<String, dynamic> toJson() => $UserResponseListUsersCompanyToJson(this);

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class UserResponseListUsersCompanyAddress {
	String? address = '';
	String? city = '';
	String? state = '';
	String? stateCode = '';
	String? postalCode = '';
	UserResponseListUsersCompanyAddressCoordinates? coordinates;
	String? country = '';

	UserResponseListUsersCompanyAddress();

	factory UserResponseListUsersCompanyAddress.fromJson(Map<String, dynamic> json) => $UserResponseListUsersCompanyAddressFromJson(json);

	Map<String, dynamic> toJson() => $UserResponseListUsersCompanyAddressToJson(this);

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class UserResponseListUsersCompanyAddressCoordinates {
	double? lat = 0.0;
	double? lng = 0.0;

	UserResponseListUsersCompanyAddressCoordinates();

	factory UserResponseListUsersCompanyAddressCoordinates.fromJson(Map<String, dynamic> json) => $UserResponseListUsersCompanyAddressCoordinatesFromJson(json);

	Map<String, dynamic> toJson() => $UserResponseListUsersCompanyAddressCoordinatesToJson(this);

	@override
	String toString() {
		return jsonEncode(this);
	}
}

@JsonSerializable()
class UserResponseListUsersCrypto {
	String? coin = '';
	String? wallet = '';
	String? network = '';

	UserResponseListUsersCrypto();

	factory UserResponseListUsersCrypto.fromJson(Map<String, dynamic> json) => $UserResponseListUsersCryptoFromJson(json);

	Map<String, dynamic> toJson() => $UserResponseListUsersCryptoToJson(this);

	@override
	String toString() {
		return jsonEncode(this);
	}
}