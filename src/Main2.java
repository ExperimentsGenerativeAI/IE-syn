import org.antlr.v4.gui.TreeViewer;
import org.antlr.v4.runtime.CharStream;
import org.antlr.v4.runtime.CharStreams;
import org.antlr.v4.runtime.CommonTokenStream;
import org.antlr.v4.runtime.tree.ParseTree;

import javax.swing.*;
import java.util.Arrays;

//input: problem   output: program
public class Main2 {
    private static void show_tree(Anasint2 anasint,ParseTree tree){
        JFrame frame = new JFrame("Antlr ParseTree (Intexp)");
        TreeViewer v = new TreeViewer(Arrays.asList(anasint.getRuleNames()),tree);
        JScrollPane panel = new JScrollPane(v);
        frame.add(panel);
        frame.setDefaultCloseOperation(JFrame.EXIT_ON_CLOSE);
        frame.pack();
        frame.setSize(1000,300);
        frame.setVisible(true);

    }

    public static void main(String[] args) throws Exception{
        CharStream f = CharStreams.fromFileName(args[0]);
        Analex2 analex = new Analex2(f);
        CommonTokenStream ts = new CommonTokenStream(analex);
        Anasint2 anasint = new Anasint2(ts);
        ParseTree tree = anasint.program();
        show_tree(anasint,tree);
    }
}
