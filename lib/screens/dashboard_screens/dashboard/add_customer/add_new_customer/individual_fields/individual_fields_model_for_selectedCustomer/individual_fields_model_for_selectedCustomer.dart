import 'package:hive/hive.dart';
part 'individual_fields_model_for_selectedCustomer.g.dart'; // Run build_runner command to generate this file

@HiveType(typeId: 8)
class IndividualFieldsModelForSelectedCustomer extends HiveObject {

  @HiveField(0)
  String name;

  @HiveField(1)
  String phone;

  @HiveField(2)
  String email;

  @HiveField(3)
  String city;

  @HiveField(4)
  String state;

  @HiveField(5)
  String pinCode;

  @HiveField(6)
  String altPhone;

  @HiveField(7)
  String address;

  IndividualFieldsModelForSelectedCustomer({
    required this.name,
    required this.phone,
    required this.email ,
    required this.city ,
    required this.state ,
    required this.pinCode ,
    required this.altPhone ,
    required this.address ,
  });

}