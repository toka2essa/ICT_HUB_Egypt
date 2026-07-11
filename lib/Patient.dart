void main() {
  HeartPatient patient1 = HeartPatient(
    "Ahmed",
    "Ali",
    "Cairo",
    40,
    "Heart Disease",
    85,
  );

  patient1.diagnosis();

  HeartDoctor doctor1 = HeartDoctor(
    "Mohamed",
    "Hassan",
    "Cardiology",
    15,
  );

  doctor1.hospital = "Cairo Hospital";

  doctor1.displayInfo();
  doctor1.diagnosePatient();
}

// class of Patient
// normal class

class Patient {
  String firstName ;
  String lastName;
  String city;
  int age;

  String _disease; // Encapsulation

  // Getter
  String get disease => _disease;

  // Setter
  set disease(String value) {
    _disease = value;



  }
  void diagnosis() {
    print("General Patient");
  }


  // Constructor
  Patient(this.firstName,this.lastName,this.city,this.age,  this._disease,);
}



//  Inheritance class 1
class HeartPatient  extends Patient {
  HeartPatient(super.firstName, super.lastName, super.city, super.age, super._disease, this.heartRate,);
   int heartRate;
  @override
  void diagnosis() {
    print("Patient has Heart Disease");

  }

}
//  Inheritance class 2

class DiabetesPatient extends Patient {
  DiabetesPatient(super.firstName, super.lastName, super.city, super.age, super._disease, this.bloodSugar,this.levelSugar);
  int bloodSugar;
  String levelSugar;
  @override
  void diagnosis() {
    print("Patient has Diabetes Disease");

}


}


// Abstract Class
abstract class Doctor {
  String firstName;
  String lastName;
  String specialization;
  int yearsOfExperience;

  Doctor(
      this.firstName,
      this.lastName,
      this.specialization,
      this.yearsOfExperience,
      );

  // Encapsulation
  String _hospital = "Unknown";

  String get hospital => _hospital;

  set hospital(String value) {
    _hospital = value;
  }

  // Abstract Method
  void diagnosePatient();

  // Normal Method
  void displayInfo() {
    print("Doctor: Dr. $firstName $lastName");
    print("Specialization: $specialization");
    print("Experience: $yearsOfExperience years");
    print("Hospital: $_hospital");
  }
}

class HeartDoctor extends Doctor {
  HeartDoctor(
      super.firstName,
      super.lastName,
      super.specialization,
      super.yearsOfExperience,
      );

  @override
  void diagnosePatient() {
    print("Diagnoses heart diseases.");
  }
}

class DiabetesDoctor extends Doctor {
  DiabetesDoctor(
      super.firstName,
      super.lastName,
      super.specialization,
      super.yearsOfExperience,
      );

  @override
  void diagnosePatient() {
    print("Diagnoses diabetes patients.");
  }
}

