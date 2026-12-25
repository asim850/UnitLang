import java.io.*;

public class Main {
    public static void main(String[] args) {
        try {
            Myclass l = new Myclass(new FileReader(args[0]));
            parser p = new parser(l);
            Object result = p.parse();
            
        } catch(Exception e) {
            e.printStackTrace();
        }
    }
}