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
calculateTotal(subtotal: 300);
//Task 4: Student Marks Analyzer
print("Task 4: Student Marks Analyzer");
analyzeMarks([50, 100, 35, 78, 49, 82, 64]);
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
void calculateTotal({required double subtotal}){
  print("your total balance before discount is $subtotal\$");
if (subtotal>=100){
  double discountAmount=(subtotal*5)/100;
  double afterDiscount = subtotal-discountAmount;
  print("your total balance after discount is $afterDiscount\$");

  double tax=(afterDiscount*4)/100;
  double afterTax = afterDiscount+tax;
  print("your total balance after discount and tax is $afterTax\$");
}else{
  double tax=(subtotal*4)/100;
  double afterTax = tax+subtotal;
  print("your total balance after tax is $afterTax\$");
}
}
///Task 4: Student Marks Analyzer
void analyzeMarks(List <int> marks){
if(marks.isNotEmpty){
 print("--- Student Marks Report ---");
 print("total students: ${marks.length}");
 int totalmarks=0;
 double average=0.0;
 int highest=marks.first;
 int lowest=marks.first;
 List <int>passed=[];
 List <int>failed=[];
  for(int i=0;marks.length>i;i++){
  totalmarks+=marks[i];
  if(marks[i]>highest){
  highest=marks[i];
  }
  
  if(marks[i]<lowest){

  lowest=marks[i];
  }
  if(marks[i]>=50){
  passed.add(marks[i]);
  }
  if(marks[i]<50){
  failed.add(marks[i]);
  }
}
average=totalmarks/marks.length;
 print("Average Mark: ${average}");
 print("Highest Mark: ${highest}");
 print("Lowest Mark: ${lowest}");
 print("Passed Students: ${passed.length}");
 print("Failed Students: ${failed.length}");
}
 else{
 print("No marks available to analyze.") ;
 }
 ///Task 5: Number Processor
}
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