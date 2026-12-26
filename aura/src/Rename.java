import java.nio.file.*;
import java.util.zip.*;
import org.objectweb.asm.*;
import org.objectweb.asm.tree.*;

// Insert branding calls without touching launcher artwork or package identifiers.
class Rename implements Opcodes {
  public static void main(String[] args) throws Exception {
    String path =
        "dev/jason/gboardpatches/patches/gboard/features/packagerename/GboardPackageRenameResourcePatchKt.class";
    ClassNode c = new ClassNode();
    try (ZipFile z = new ZipFile("base.mpp")) {
      new ClassReader(z.getInputStream(z.getEntry(path))).accept(c, 0);
    }
    int count = 0;
    for (MethodNode m : c.methods) {
      if (!m.desc.equals("(Lapp/morphe/patcher/patch/ResourcePatchContext;Ljava/lang/String;)V")
          || !m.name.startsWith("applyGboardApplicationDisplayName")) continue;
      for (AbstractInsnNode i : m.instructions.toArray()) {
        boolean xml =
            i instanceof TypeInsnNode t
                && t.getOpcode() == CHECKCAST
                && t.desc.equals("org/w3c/dom/Document");
        boolean file =
            i instanceof MethodInsnNode call
                && call.name.equals("get")
                && call.desc.endsWith(")Ljava/io/File;");
        if (file && count > 0) continue;
        if (!xml && !file) continue;
        InsnList extra = new InsnList();
        extra.add(new InsnNode(DUP));
        extra.add(new VarInsnNode(ALOAD, 1));
        extra.add(
            new MethodInsnNode(
                INVOKESTATIC,
                "app/pritam/brand/Brand",
                xml ? "labels" : "values",
                xml
                    ? "(Lorg/w3c/dom/Document;Ljava/lang/String;)V"
                    : "(Ljava/io/File;Ljava/lang/String;)V",
                false));
        m.instructions.insert(i, extra);
        count++;
      }
    }
    if (count != 2) throw new AssertionError("Unexpected rename hooks: " + count);
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
    c.accept(cw);
    Path dest = Path.of("cls", path);
    Files.createDirectories(dest.getParent());
    Files.write(dest, cw.toByteArray());
  }
}
