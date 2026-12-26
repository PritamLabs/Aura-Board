package app.pritam.prism;

import app.morphe.patcher.extensions.InstructionExtensions;
import app.morphe.patcher.patch.*;
import app.morphe.patcher.util.proxy.mutableTypes.MutableMethod;
import dev.jason.gboardpatches.patches.gboard.shared.*;
import dev.jason.gboardpatches.patches.shared.Constants;
import java.util.*;
import kotlin.Unit;

public final class PrismPatch {
  private static final BytecodePatch RGB =
      PatchKt.bytecodePatch(
          "Aura Board RGB Lights",
          "Open Patches > RGB for Aura Studio. Select Custom Theme for automatic skins.",
          true,
          builder -> {
            builder.compatibleWith(Constants.INSTANCE.getCOMPATIBILITY_GBOARD());
            builder.dependsOn(GboardPatchesSettingsPatchKt.getGboardPatchesSettingsPatch());
            builder.execute(PrismPatch::install);
            return Unit.INSTANCE;
          });

  public static BytecodePatch getPrismLightsPatch() {
    return RGB;
  }

  private static Unit install(BytecodePatchContext ctx) {
    GboardPatchesExtensionCarrierPatchKt.mergeBundledExtension(ctx, "extensions/prism.rve");
    Map<String, String> parents = new TreeMap<>();
    ctx.classDefForEach(
        c -> {
          parents.put(c.getType(), c.getSuperclass());
          return Unit.INSTANCE;
        });
    String settings = "Ldev/jason/gboardpatches/extension/settings/GboardPatchesSettingsActivity;";
    boolean attached = false;
    for (MutableMethod m : ctx.mutableClassDefBy(settings).getMethods()) {
      if (m.getName().equals("onResume") && m.getParameterTypes().isEmpty()) {
        InstructionExtensions.INSTANCE.addInstruction(
            m,
            0,
            "invoke-static/range {p0 .. p0},"
                + " Ldev/pritam/prism/Studio;->attach(Landroid/app/Activity;)V");
        attached = true;
      }
    }
    if (!attached) throw new IllegalStateException("Aura Studio settings entry missing");
    int hooks = 0;
    for (String type : parents.keySet()) {
      String parent = parents.get(type);
      for (int depth = 0; parent != null && depth < 64; depth++) {
        if ("Landroid/inputmethodservice/InputMethodService;".equals(parent)) {
          for (MutableMethod m : ctx.mutableClassDefBy(type).getMethods()) {
            if ((m.getAccessFlags() & 0x508) != 0 || !"V".equals(m.getReturnType())) continue;
            int size = m.getParameterTypes().size();
            String n = m.getName();
            if ((size == 0
                    && (n.equals("onCreate")
                        || n.equals("onWindowShown")
                        || n.equals("onInitializeInterface")))
                || (size == 2 && (n.equals("onStartInputView") || n.equals("onStartInput")))) {
              InstructionExtensions.INSTANCE.addInstruction(
                  m,
                  0,
                  "invoke-static/range {p0 .. p0},"
                      + " Ldev/pritam/prism/Prism;->start(Landroid/inputmethodservice/InputMethodService;)V");
              hooks++;
            }
          }
          break;
        }
        parent = parents.get(parent);
      }
    }
    if (hooks == 0)
      throw new IllegalStateException("Aura Board could not find a supported IME lifecycle method");
    return Unit.INSTANCE;
  }
}
