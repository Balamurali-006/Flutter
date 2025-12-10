import 'dart:io';

// question - 1
// 1. You are building a digital welcome screen for a college fest
// ask the visitor to enter their name and print welcome message and enjoy the event


// void main(){
//   stdout.write("-----------------------\n");
//   stdout.write("Coimbatore Institue of Technology\n");
//   stdout.write("-----------------------\n");

//   stdout.write("Enter Your name: ");
//   String name = stdin.readLineSync()!;

//   stdout.write("Hello $name CIT weclomes you");
//   stdout.write("\nEnjoy the fest");
// }



// question - 2
//2. A students enters marks for 5 subjects the system should calculate total and 
// average constraint  , if the average is greater than 90 grade "A"
// 			  the average is between 75 - 89 grade "B"
// 			  below 75 grade "C"



// void main(){
//   stdout.write("-----------------------\n");
//   stdout.write("Enter your marks for 5 subjects :\n");
//   stdout.write("\nEnter your marks for subject 1 :");
//   int sub2 = int.parse(stdin.readLineSync()!);
//   stdout.write("\nEnter your marks for subject 2 :");
//   int sub3 = int.parse(stdin.readLineSync()!);
//   stdout.write("\nEnter your marks for subject 3 :");
//   int sub4 = int.parse(stdin.readLineSync()!);
//   stdout.write("\nEnter your marks for subject 4 :");
//   int sub5 = int.parse(stdin.readLineSync()!);
//   stdout.write("\nEnter your marks for subject 5 :");
//   int sub1 = int.parse(stdin.readLineSync()!);


//    int total = sub1 + sub2 + sub3 + sub4 + sub5;
//    double avg = total/5;
//    stdout.write("\ntotal marks for 5 subjects :");
//    stdout.write(total);
//    stdout.write("\nGRADE : ");
//     if(avg>=90){
//       print("The grade is 'A'");
//     }
//     else if(75<=avg && avg<=89){
//       print("The grade is 'B'");
//     }
//     else{
//       print("The grade is 'C'");
//     }

// }



   
   
// }




//Question - 3
//3. A canteen sells three item sandwich for  $50 and juice for $30 and coffee for $50
// and now ask the user how many of each item they bought calculate and display the total bill

// void main(){

//   stdout.write("---MENU---");
//   stdout.write("\n1.Sandwiches - 50 \n2.Juices     - 30\n3.Coffee     - 50 \n");

//   stdout.write("How many sandwiches ordered ");
//   int sandwiches = int.parse(stdin.readLineSync()!);

//   stdout.write("How many juices ordered ");
//   int juices = int.parse(stdin.readLineSync()!);

//   stdout.write("How many coffees ordered ");
//   int coffees = int.parse(stdin.readLineSync()!);

//   int totalcost=(sandwiches*50)+(juices*30) +(coffees*50);
//   print("The total cost is Rs.$totalcost");
// }




// Question - 4
//4. Display the list of 7 grocery items using a map with their prizes  print each item 
// and its prize at the end show the total cost



// void main(){
//   Map<String,int> products={
//     "Rice":100,
//     "oil":150,
//     "egg":10,
//     "Milk":60,
//     "Coffee_powder":200,
//     "Sugar":100
//     };

//   int totalcost=0;
//     products.forEach((i,j){
//     print("$i:$j");
//     totalcost=totalcost+j;
    
//   });
//   print("The total cost of each items is $totalcost");
// }


// Question - 5
//5. Ask the user to enter a password if it has less than 6 character print weak password 
// else print strong password

// void main(){
//   stdout.write("Enter the password\t");
//   String? password=stdin.readLineSync();
//   if(password!.length<6){
//     print("The password $password is weak password");
//     print("\ntry again with strong password");
//   }
//   else{
//     print("The password ******* is strong password");
//   }
// }



//Question - 6,7

// void greetUser([int age =18,String name = "Guest"]) {
//   print("Hello, $name!");
//   print("your age is $age !");
// }

// void main() {
//   greetUser();
//   greetUser(20,"Lenin");
// }


// void greetUser({int age =18,String name = "Guest"}) {
//   print("Hello, $name!");
//   print("your age is $age !");
// }

// void main() {
//   greetUser();
//   greetUser(age: 20, name:"Lenin");
// }





// Question - 8
//List of fruits and printing using for-in loop
// void main() {
//   List<String> fruits = ["Apple", "Mango", "Banana", "Grapes", "Orange"];
  
//   print("My favorite fruits are:");
//   for (String fruit in fruits) {
//     print(fruit);
//   }
// }