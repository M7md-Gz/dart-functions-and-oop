void main(){
//Task 1 — Personal Greeting
print("Task 1 — Personal Greeting");
int age = 20;
String name="Ali";
printWelcome(name,age);
print(isAdult(age));
//Task 2 — Mini Calculator
print("Task 2 — Mini Calculator");
print(Add(10, 209));
print( Subtract(100, 2));
print( Multiply(10, 0));
print( Divide(100, 0));
print( Divide(20, 2));
// Task 3 — Shopping Bill Calculator
print("Task 3 — Shopping Bill Calculator");
print(calculateTotal(subtotal: 300));
print(calculateTotal(subtotal: 300, discount: 5, tax: 4));
print(calculateTotal(subtotal: 150, tax: 15));
//Task 4: Student Marks Analyzer
print("Task 4: Student Marks Analyzer");
List<double> marks = [50, 100, 35, 78, 49, 82, 64];
print("Average: ${calculateAverage(marks)}");
print("Highest: ${getHighestMark(marks)}");
print("Lowest: ${getLowestMark(marks)}");
print("Passed (default 50): ${countPassedStudents(marks)}");
print("Passed (custom 75): ${countPassedStudents(marks, passMark: 75)}");
//Task 5: Number Processor
print("Task 5: Number Processor");
print( processNumbers([1, 2, 3, 4, 5],doubleNumber));
//Task 6: Student Class
print("Task 6: Student Class");
var s1 = Student("mohammed", 18, "A");
print( {s1.name,s1.age,s1.grade});
var s2 = Student("kasm", 18, "B");
print( {s2.name,s2.age,s2.grade});
var s3 = Student("hamza", 16, "A");
print( {s3.name,s3.age,s3.grade});
//Task 7: Product Class
print("Task 7: Product Class");
var p1=Product(name:"USB-C Cable" , price: 25.0, quantity: 15);
var p2=Product(name:"Notebook A5" , price: 12.5, quantity: 40);
var p3=Product(name:"Mechanical Keyboard" , price: 249.0, quantity: 6,category: "Electronics");
print("--- Product 1 ---");
print(p1.name);
print(p1.price);
print(p1.quantity);
print(p1.category);
print("--- Product 2 ---");
print(p2.name);
print(p2.price);
print(p2.quantity);
print(p2.category);
print("--- Product 2 ---");
print(p3.name);
print(p3.price);
print(p3.quantity);
print(p3.category);
}
///Task 1 — Personal Greeting
void printWelcome(String? name,[int? age]){
print("Welcome $name,you are $age years old");

}
bool isAdult(int age){
return age >= 18;

}
///Task 2 — Mini Calculator
int Add(int a,int b){
return a+b;
}
int Subtract(int a,int b){
return a-b;
}
int Multiply(int a,int b){
return a*b;
}
double Divide(double a,double b){
if (b==0){
  return 0;
}else{return a/b;}
}
///Task 3 — Shopping Bill Calculator
double calculateTotal({required double subtotal, double discount = 0, double tax = 0}){
double discountAmount = subtotal * (discount / 100);
  double afterDiscount = subtotal - discountAmount;
  double taxAmount = afterDiscount * (tax / 100);
  return afterDiscount + taxAmount;

}
///Task 4: Student Marks Analyzer
double calculateAverage(List<double> marks) {
  if (marks.isEmpty) return 0.0;
  double totalMarks = 0;
  for (int i = 0; i < marks.length; i++) {
    totalMarks += marks[i];
  }
  return totalMarks / marks.length;
}

double getHighestMark(List<double> marks) {
  if (marks.isEmpty) return 0.0;
  double highest = marks.first;
  for (int i = 1; i < marks.length; i++) {
    if (marks[i] > highest) {
      highest = marks[i];
    }
  }
  return highest;
}

double getLowestMark(List<double> marks) {
  if (marks.isEmpty) return 0.0;
  double lowest = marks.first;
  for (int i = 1; i < marks.length; i++) {
    if (marks[i] < lowest) {
      lowest = marks[i];
    }
  }
  return lowest;
}

int countPassedStudents(List<double> marks, {double passMark = 50}) {
  if (marks.isEmpty) return 0;
  int passedCount = 0;
  for (int i = 0; i < marks.length; i++) {
    if (marks[i] >= passMark) {
      passedCount++;
    }
  }
  return passedCount;
}
///Task 5: Number Processor
List <int> processNumbers(List <int>numbers,int Function(int) operation){
  List <int>doubleList=[];
for(int i = 0;i<numbers.length;i++){
  doubleList.add(operation(numbers[i]));

}
return doubleList;
}
int doubleNumber(int doubleNum){
return doubleNum*2;

}
int squareNumber(int squareList){
return squareList*squareList;
}
///Task 6: Student Class
class Student{
 String name;
 int age;
 String grade;
 Student( this.name,this.age,this.grade);
}
///Task 7: Product Class
class Product{
  String name;
  double price;
  int quantity;
  String category;
   
   Product({
    required this.name,
    required this.price,required this.quantity,this.category="General"});
}