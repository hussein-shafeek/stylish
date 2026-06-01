class ProfileModel {
  final PersonalDetails personalDetails;
  final BusinessAddress businessAddress;
  final BankAccountDetails bankAccountDetails;

  ProfileModel({
    required this.personalDetails,
    required this.businessAddress,
    required this.bankAccountDetails,
  });
}

class PersonalDetails {
  final String email;
  final String password;

  PersonalDetails({
    required this.email,
    required this.password,
  });
}

class BusinessAddress {
  final String pincode;
  final String address;
  final String city;
  final String state;
  final String country;

  BusinessAddress({
    required this.pincode,
    required this.address,
    required this.city,
    required this.state,
    required this.country,
  });
}

class BankAccountDetails {
  final String accountNumber;
  final String accountHolderName;
  final String ifscCode;

  BankAccountDetails({
    required this.accountNumber,
    required this.accountHolderName,
    required this.ifscCode,
  });
}
