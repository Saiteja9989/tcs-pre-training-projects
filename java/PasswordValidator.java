import java.util.Scanner;

public class PasswordValidator {

    public static void main(String[] args) {

        Scanner input = new Scanner(System.in);
        String pass = "";
        boolean done = false;

        System.out.println("Welcome to SafeLog Password Checker");
        System.out.println("Password must be 8+ characters, have a uppercase letter and a number.");

        while (!done) {

            System.out.print("\nEnter your password: ");
            pass = input.nextLine();

            if (pass.length() < 8) {
                System.out.println("Too short. Please use at least 8 characters.");
                continue;
            }

            boolean hasUpper = false;
            boolean hasNumber = false;

            for (int i = 0; i < pass.length(); i++) {
                char ch = pass.charAt(i);

                if (Character.isUpperCase(ch)) {
                    hasUpper = true;
                }
                if (Character.isDigit(ch)) {
                    hasNumber = true;
                }
            }

            if (!hasUpper && !hasNumber) {
                System.out.println("Missing an uppercase letter and a digit.");
            } else if (!hasUpper) {
                System.out.println("Missing an uppercase letter.");
            } else if (!hasNumber) {
                System.out.println("Missing a digit.");
            } else {
                done = true;
                System.out.println("Password accepted!");
            }
        }

        input.close();
    }
}
