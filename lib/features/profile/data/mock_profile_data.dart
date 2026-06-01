import 'models/profile_model.dart';

final ProfileModel mockProfileData = ProfileModel(
  personalDetails: PersonalDetails(
    email: 'aashifa@gmail.com',
    password: '*************',
  ),
  businessAddress: BusinessAddress(
    pincode: '450116',
    address: '216 St Paul\'s Rd,',
    city: 'London',
    state: 'N1 2LL,',
    country: 'United Kingdom',
  ),
  bankAccountDetails: BankAccountDetails(
    accountNumber: '204356XXXXXXX',
    accountHolderName: 'Abhiraj Sisodiya',
    ifscCode: 'SBIN00428',
  ),
);
