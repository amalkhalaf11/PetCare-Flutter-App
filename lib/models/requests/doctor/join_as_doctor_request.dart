//
//
//

import 'dart:io';

class JoinAsDoctorRequest {
  ///
  String? details;
  int? experience;

  ///
  JoinAsDoctorRequest({
    this.details,
    this.experience,
  });

  ///
  Map<String, dynamic> toJson() {
    return {'details': details, 'experience': experience};
  }
}
