import java.nio.file.*;
import java.util.*;
import java.util.zip.*;
import org.objectweb.asm.*;
import org.objectweb.asm.tree.*;

class Select implements Opcodes {
  public static void main(String[] args) throws Exception {
    Set<String> fields = new LinkedHashSet<>(), gets = new LinkedHashSet<>();
    for (String getter : Files.readAllLines(Paths.get("keep"))) {
      fields.add("g" + getter.substring(4));
      gets.add(getter);
    }
    try (ZipFile z = new ZipFile("base.mpp")) {
      for (String suffix : new String[] {"GboardPatchRegistryKt", "GboardPublishedPatchCatalog"}) {
        String n = "dev/jason/gboardpatches/patches/gboard/registry/" + suffix + ".class";
        ClassNode c = new ClassNode();
        new ClassReader(z.getInputStream(z.getEntry(n))).accept(c, 0);
        boolean reg = suffix.endsWith("Kt");
        if (reg) {
          c.fields.removeIf(f -> f.name.endsWith("Patch") && !fields.contains(f.name));
          c.methods.removeIf(
              m ->
                  (m.name.startsWith("getGboard") && !gets.contains(m.name.split("[$]")[0]))
                      || (m.name.startsWith("gboard")
                          && m.name.contains("Patch$lambda")
                          && !m.name.startsWith("gboardPublic")
                          && !fields.contains(m.name.split("[$]")[0])));
          if (c.visibleAnnotations != null)
            c.visibleAnnotations.removeIf(x -> x.desc.equals("Lkotlin/Metadata;"));
        }
        for (MethodNode m : c.methods)
          for (AbstractInsnNode i : m.instructions.toArray())
            if (i instanceof LdcInsnNode && "GboardWu".equals(((LdcInsnNode) i).cst))
              ((LdcInsnNode) i).cst = "Aura Board";
        for (MethodNode m : c.methods)
          if (m.name.equals("<clinit>")) {
            AbstractInsnNode[] code = m.instructions.toArray();
            if (reg) {
              int start = 0;
              for (int i = 0; i < code.length; i++)
                if (code[i].getOpcode() == PUTSTATIC) {
                  if (!fields.contains(((FieldInsnNode) code[i]).name)) {
                    System.out.println(((FieldInsnNode) code[i]).name);
                    for (int j = start; j <= i; j++) m.instructions.remove(code[j]);
                  }
                  start = i + 1;
                }
              m.localVariables = null;
            } else {
              int start = 0, end = 0;
              for (int i = 0; i < code.length; i++) {
                if (code[i].getOpcode() == ANEWARRAY) {
                  start = i - 1;
                  break;
                }
              }
              for (int i = start; i < code.length; i++) if (code[i].getOpcode() == AASTORE) end = i;
              if (start <= 0 || end <= start) throw new Error();
              InsnList input = new InsnList();
              AbstractInsnNode load = code[start + 2];
              if (load.getOpcode() != ASTORE) throw new Error();
              int v = ((VarInsnNode) load).var;
              input.add(new IntInsnNode(BIPUSH, gets.size()));
              input.add(new TypeInsnNode(ANEWARRAY, "app/morphe/patcher/patch/ResourcePatch"));
              input.add(new VarInsnNode(ASTORE, v));
              int ix = 0;
              for (String getter : gets) {
                input.add(new VarInsnNode(ALOAD, v));
                input.add(new IntInsnNode(BIPUSH, ix++));
                input.add(
                    new MethodInsnNode(
                        INVOKESTATIC,
                        c.name.replace("GboardPublishedPatchCatalog", "GboardPatchRegistryKt"),
                        getter,
                        "()Lapp/morphe/patcher/patch/ResourcePatch;",
                        false));
                input.add(new InsnNode(AASTORE));
              }
              m.instructions.insertBefore(code[start], input);
              for (int j = start; j <= end; j++) m.instructions.remove(code[j]);
              m.localVariables = null;
            }
          }
        ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
        c.accept(cw);
        Path f = Paths.get("cls", n);
        Files.createDirectories(f.getParent());
        Files.write(f, cw.toByteArray());
      }
    }
  }
}
