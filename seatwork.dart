// Part I — OOP Concept Identification
// #	Answer
// 1	Class	- Student is a blueprint that contains attributes such as name, studentId, and course.
// 2	Object -	student1 is an object/instance created from the Student class.
// 3	Method - makeCall() is a method because it is a function defined inside a class.
// 4	Inheritance -	Smartphone extends MobilePhone means Smartphone inherits from MobilePhone.
// 5	Polymorphism -	The subclass provides its own implementation of a method from the parent class.
// 6	Encapsulation -	Data is kept protected/private and accessed or modified through methods.
// 7	Constructor -	A constructor initializes an object's attributes when the object is created.
// 8	Object -	Multiple instances/objects can be created from one class.

// Part II — Coding Exercise 1: Create a Class
// class MobileApp {
//   String appName;
//   String developer;
//   String version;

//   MobileApp(this.appName, this.developer, this.version);

//   void displayInfo() {
//     print("App Name: $appName");
//     print("Developer: $developer");
//     print("Version: $version");
//   }
// }

// void main() {
//   MobileApp app1 = MobileApp("Facebook", "Meta", "2026.1");
//   MobileApp app2 = MobileApp("Instagram", "Meta", "12.0");
//   MobileApp app3 = MobileApp("Spotify", "Spotify Technology", "9.0");

//   app1.displayInfo();
//   print("");

//   app2.displayInfo();
//   print("");

//   app3.displayInfo();
// }

// Part III — Observation 1
// 1. What happens when you create multiple objects from the same class?
// When multiple objects are created from the same class, each object becomes a separate instance of that class. They can have different values for their attributes while using the same methods defined in the class.

// 2. Do the three objects contain the same data? Explain.
// No. The three objects do not contain the same data because each object was created with different values for appName, developer, and version. However, they all follow the same structure defined by the MobileApp class.

// 3. What is the purpose of the constructor?
// The constructor is used to initialize the attributes of an object when the object is created. In this program, it assigns values to appName, developer, and version.

// 4. What would happen if you removed the displayInfo() method?
// The objects could still be created and their attributes could still contain data, but the program would no longer have the displayInfo() method to display the application's information. Calling app1.displayInfo() would result in an error because the method no longer exists.

// Part IV — Coding Exercise 2: Encapsulation

// For this exercise, we will follow the given structure and make _password private.

// class UserAccount {
//   String username;
//   String email;
//   String _password;

//   UserAccount(this.username, this.email, this._password);

//   void setPassword(String newPassword) {
//     _password = newPassword;
//   }

//   bool checkPassword(String password) {
//     return _password == password;
//   }

//   void displayUserInfo() {
//     print("Username: $username");
//     print("Email: $email");
//   }
// }

// void main() {
//   UserAccount account = UserAccount(
//     "student01",
//     "student01@email.com",
//     "Mobile123",
//   );

//   print("User Information");
//   account.displayUserInfo();

//   print("");
//   print("Password Tests");

//   // 1. Correct password
//   print("Correct password: ${account.checkPassword("Mobile123")}");

//   // 2. Incorrect password
//   print("Incorrect password: ${account.checkPassword("Wrong123")}");

//   // 3. Changing the password
//   account.setPassword("NewMobile123");
//   print("Password changed.");

//   // 4. Testing the new password
//   print(
//     "New password correct: ${account.checkPassword("NewMobile123")}",
//   );
// }

// Part V — Observation 2: Encapsulation
// 1. Why should a password not be directly accessible?
// A password should not be directly accessible because it is sensitive information. Keeping it private helps prevent unauthorized access or accidental exposure of the user's password.

// 2. What is the purpose of _password?
// The _password variable stores the user's password while restricting direct access from outside the class. It demonstrates encapsulation by keeping sensitive data inside the UserAccount class.

// 3. What happens when you try to access _password directly from outside the class?
// In Dart, an identifier beginning with _ is library-private. Direct access to _password from another library/file is not allowed. The password should instead be accessed or changed through methods such as setPassword() and checkPassword().
// Important: Since the main() function in the example is in the same Dart file/library, Dart's _password is technically accessible there. So for strict Dart accuracy, _password is library-private, not universally private like private in some other languages.

// 4. How can encapsulation improve the security of a mobile application?
// Encapsulation can improve security by restricting direct access to sensitive information. For example, a mobile application can keep passwords or account information private and provide controlled methods for changing or verifying them.

// Part VI — Coding Exercise 3: Inheritance
// class MobileDevice {
//   String brand;
//   String model;

//   MobileDevice(this.brand, this.model);

//   void displayDeviceInfo() {
//     print("Brand: $brand");
//     print("Model: $model");
//   }
// }

// class AndroidDevice extends MobileDevice {
//   String androidVersion;

//   AndroidDevice(
//     String brand,
//     String model,
//     this.androidVersion,
//   ) : super(brand, model);

//   void displayAndroidInfo() {
//     displayDeviceInfo();
//     print("Android Version: $androidVersion");
//   }
// }

// class IOSDevice extends MobileDevice {
//   String iosVersion;

//   IOSDevice(
//     String brand,
//     String model,
//     this.iosVersion,
//   ) : super(brand, model);

//   void displayIOSInfo() {
//     displayDeviceInfo();
//     print("iOS Version: $iosVersion");
//   }
// }

// void main() {
//   AndroidDevice android = AndroidDevice(
//     "Samsung",
//     "Galaxy S25",
//     "Android 15",
//   );

//   IOSDevice ios = IOSDevice(
//     "Apple",
//     "iPhone 16",
//     "iOS 18",
//   );

//   print("Android Device");
//   android.displayAndroidInfo();

//   print("");

//   print("iOS Device");
//   ios.displayIOSInfo();
// }
// Sample Output
// Android Device
// Brand: Samsung
// Model: Galaxy S25
// Android Version: Android 15

// iOS Device
// Brand: Apple
// Model: iPhone 16
// iOS Version: iOS 18

// Part VII — Observation 3: Inheritance
// 1. Which attributes are inherited by AndroidDevice?
// AndroidDevice inherits the brand and model attributes from the MobileDevice parent class.

// 2. Which attributes are inherited by IOSDevice?
// IOSDevice inherits the brand and model attributes from the MobileDevice parent class.

// 3. What is the purpose of extends?
// The extends keyword is used to create a child class that inherits attributes and methods from a parent class. In this program, AndroidDevice and IOSDevice extend MobileDevice.

// 4. What is the purpose of super()?
// super() is used to call the constructor of the parent class. In this program, super(brand, model) initializes the brand and model inherited from MobileDevice.

// 5. Why is inheritance useful when developing mobile applications?
// Inheritance is useful because it allows developers to reuse existing attributes and methods instead of writing the same code repeatedly. It also makes the program more organized and easier to maintain.


// Part VIII — Coding Exercise 4: Polymorphism

// Here we modify the previous inheritance program by adding showPlatform().

// class MobileDevice {
//   String brand;
//   String model;

//   MobileDevice(this.brand, this.model);

//   void displayDeviceInfo() {
//     print("Brand: $brand");
//     print("Model: $model");
//   }

//   void showPlatform() {
//     print("Generic Mobile Platform");
//   }
// }

// class AndroidDevice extends MobileDevice {
//   String androidVersion;

//   AndroidDevice(
//     String brand,
//     String model,
//     this.androidVersion,
//   ) : super(brand, model);

//   void displayAndroidInfo() {
//     displayDeviceInfo();
//     print("Android Version: $androidVersion");
//   }

//   @override
//   void showPlatform() {
//     print("Android Platform");
//   }
// }

// class IOSDevice extends MobileDevice {
//   String iosVersion;

//   IOSDevice(
//     String brand,
//     String model,
//     this.iosVersion,
//   ) : super(brand, model);

//   void displayIOSInfo() {
//     displayDeviceInfo();
//     print("iOS Version: $iosVersion");
//   }

//   @override
//   void showPlatform() {
//     print("iOS Platform");
//   }
// }

// void main() {
//   MobileDevice device1 = AndroidDevice(
//     "Samsung",
//     "Galaxy S25",
//     "Android 15",
//   );

//   MobileDevice device2 = IOSDevice(
//     "Apple",
//     "iPhone 16",
//     "iOS 18",
//   );

//   device1.showPlatform();
//   device2.showPlatform();
// }

// Part IX — Observation 4: Polymorphism
// 1. What output did you observe?
// The output was:

// Android Platform
// iOS Platform
// 2. Why did device1.showPlatform() execute the Android implementation?
// Although device1 is declared as a MobileDevice, the actual object created is an AndroidDevice. Because AndroidDevice overrides showPlatform(), the Android implementation is executed.

// 3. Why did device2.showPlatform() execute the iOS implementation?
// Although device2 is declared as a MobileDevice, the actual object created is an IOSDevice. Since IOSDevice overrides showPlatform(), the iOS implementation is executed.

// 4. What is method overriding?
// Method overriding happens when a child class provides its own implementation of a method that already exists in its parent class. In this program, both AndroidDevice and IOSDevice override the showPlatform() method.

// Part X — Challenge Exercise: Mobile App Object Model

// This follows the required classes and attributes from the activity.

// class Student {
//   String studentId;
//   String name;
//   String email;

//   Student(this.studentId, this.name, this.email);

//   void displayStudent() {
//     print("ID: $studentId");
//     print("Name: $name");
//     print("Email: $email");
//   }

//   void enrollCourse(Course course) {
//     print("");
//     print("Enrolled Course");
//     print("------------------------------");
//     course.displayCourse();
//   }
// }

// class Course {
//   String courseCode;
//   String courseName;
//   int units;

//   Course(this.courseCode, this.courseName, this.units);

//   void displayCourse() {
//     print("Code: $courseCode");
//     print("Course: $courseName");
//     print("Units: $units");
//   }
// }

// class MobileApp {
//   String appName;
//   String version;

//   MobileApp(this.appName, this.version);

//   void displayAppInfo() {
//     print("==============================");
//     print("STUDENT MOBILE APP");
//     print("==============================");
//     print("Application: $appName");
//     print("Version: $version");
//   }
// }

// void main() {
//   MobileApp app = MobileApp("Student Portal", "1.0");

//   Student student = Student(
//     "2026-001",
//     "Juan Dela Cruz",
//     "juan@email.com",
//   );

//   Course course = Course(
//     "IT101",
//     "Basic Mobile Development",
//     3,
//   );

//   app.displayAppInfo();

//   print("");
//   print("Student Information");
//   print("------------------------------");
//   student.displayStudent();

//   student.enrollCourse(course);
// }
// Output
// ==============================
// STUDENT MOBILE APP
// ==============================
// Application: Student Portal
// Version: 1.0

// Student Information
// ------------------------------
// ID: 2026-001
// Name: Juan Dela Cruz
// Email: juan@email.com

// Enrolled Course
// ------------------------------
// Code: IT101
// Course: Basic Mobile Development
// Units: 3

// This meets the required model:

// Student → studentId, name, email
// Student → displayStudent(), enrollCourse()
// Course → courseCode, courseName, units
// Course → displayCourse()
// MobileApp → appName, version
// MobileApp → displayAppInfo()

// Part XI — Final Observation
// 1. Class vs Object
// A class is a blueprint or template used to define the attributes and methods of an object. For example, Student is a class that defines studentId, name, and email. An object is an actual instance created from that class. For example, Student student = Student("2026-001", "Juan Dela Cruz", "juan@email.com"); creates a Student object.

// 2. Encapsulation
// One example of encapsulation in a mobile application is a user account system. A user's password can be kept private inside a UserAccount class and can only be changed or verified through methods such as setPassword() and checkPassword().

// 3. Inheritance
// Inheritance can be useful in a mobile application when different types of devices share common information. For example, AndroidDevice and IOSDevice can inherit common attributes such as brand and model from a MobileDevice class.

// 4. Polymorphism
// Polymorphism makes mobile application code more flexible because the same method can behave differently depending on the actual object being used. For example, showPlatform() can display "Android Platform" for an Android device and "iOS Platform" for an iOS device.

// 5. OOP and Mobile Development
// Mobile frameworks such as Flutter benefit from object-oriented programming because OOP helps organize applications into classes and objects. It supports code reuse, encapsulation, inheritance, and polymorphism, which can make large mobile applications easier to develop, maintain, and modify.