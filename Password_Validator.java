import java.util.*;

public class Password_Validator {
  
  public static int check(String password) {

    // Password Length Checker...
    if (password.length() < 8) {
      System.out.println("Too Short");
      return 1;
    }
    Boolean hasdigit = false;
    Boolean hasupper = false;
    Boolean haslower = false;
    Boolean hasspl   = false;
    
    for(int i = 0  ; i < password.length(); i++) {
    char ch = password.charAt(i);
      if (Character.isDigit(ch)) {
        hasdigit = true;
      }
      if(Character.isUpperCase(ch)) {
        hasupper = true;
      }
      if(Character.isLowerCase(ch)) {
          haslower = true;
      }
      if(!Character.isLetterOrDigit(ch)) {
        hasspl = true;
      }
    }
      if(!hasdigit) { // digit logic...
        System.out.println("Password Should contain atleast one digit");
        return 1;
      }
        
      if (!hasupper) { // upper logic...
        System.out.println("Password Should contain atleast one uppercase");
        return 1;
      }
      
      if(!haslower) { // lower logic...
          System.out.println("Password should contain atleast one lowercase");
      }
      if(!hasspl) { // spl logic...
        System.out.println("Password Should contain atleast one special Character");
        return 1;
      }
    return 0;
  }
  
  public static void main(String[]args) {
    Scanner sc = new Scanner(System.in);
    String password = sc.nextLine();
    //Asking password till a valid one is entered...
    while(check(password) == 1) {
      password = sc.nextLine();
    }
     System.out.println("Valid Password");
    
    }
    
}
