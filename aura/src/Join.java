import java.io.*;
import java.util.*;
import org.jf.dexlib2.*;
import org.jf.dexlib2.iface.*;
import org.jf.dexlib2.writer.pool.*;

public class Join {
  public static void main(String[] a) throws Exception {
    Opcodes op = Opcodes.forApi(26);
    Map<String, ClassDef> classes = new LinkedHashMap<>();
    for (int i = 1; i < a.length; i++)
      for (ClassDef d : DexFileFactory.loadDexFile(new File(a[i]), op).getClasses())
        classes.put(d.getType(), d);
    DexPool pool = new DexPool(op);
    for (ClassDef d : classes.values()) pool.internClass(d);
    System.out.println(classes.size());
    pool.writeTo(new org.jf.dexlib2.writer.io.FileDataStore(new File(a[0])));
  }
}
