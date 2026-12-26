package app.pritam.brand;

import java.io.*;
import java.nio.file.Files;
import java.util.regex.*;
import org.w3c.dom.*;

public final class Brand {
  static final String NAME = "Aura Board";
  static final String NS = "http://schemas.android.com/apk/res/android";
  static final Pattern WORD =
      Pattern.compile("(?<![a-zA-Z0-9_])(?:GboardWu|Gboard|GBOARD)(?![a-zA-Z0-9_])");
  static final Pattern TEXT =
      Pattern.compile("(<string\\s+[^>]*?\\bname=\"([^\"]+)\"[^>]*>)([^<>]*)(</string>)");

  public static void values(File strings, String name) throws IOException {
    if (!NAME.equals(name) || !strings.isFile()) return;
    File[] dirs = strings.getParentFile().getParentFile().listFiles();
    if (dirs == null) return;
    for (File dir : dirs) {
      File file = new File(dir, "strings.xml");
      if (!dir.getName().matches("values(-[a-zA-Z0-9+_-]+)?")
          || !file.isFile()
          || file.length() > 20000000) continue;
      String original = Files.readString(file.toPath());
      Matcher m = TEXT.matcher(original);
      StringBuffer output = new StringBuffer();
      while (m.find()) {
        String text = m.group(3);
        if (text.contains("://")
            || text.contains("@")
            || m.group(1).contains("translatable=\"false\"")
            || m.group(2)
                .matches(
                    ".*(package|provider|authorit|license|copyright|privacy|legal|terms|url|intent|pref_key|class_name|analytics|internal_id).*"))
          continue;
        m.appendReplacement(
            output,
            Matcher.quoteReplacement(
                m.group(1) + WORD.matcher(text).replaceAll(NAME) + m.group(4)));
      }
      String result = m.appendTail(output).toString();
      if (!result.equals(original)) Files.writeString(file.toPath(), result);
    }
  }

  public static void labels(Document doc, String name) {
    if (!NAME.equals(name)) return;
    NodeList actions = doc.getElementsByTagName("action");
    for (int i = 0; i < actions.getLength(); i++) {
      Element action = (Element) actions.item(i);
      Element filter = (Element) action.getParentNode();
      Element component = (Element) filter.getParentNode();
      String type = action.getAttributeNS(NS, "name");
      boolean eligible =
          "android.view.InputMethod".equals(type) && "service".equals(component.getTagName());
      if ("android.intent.action.MAIN".equals(type)) {
        NodeList cats = filter.getElementsByTagName("category");
        for (int j = 0; j < cats.getLength(); j++)
          eligible |=
              "android.intent.category.LAUNCHER"
                  .equals(((Element) cats.item(j)).getAttributeNS(NS, "name"));
      }
      if (!eligible) continue;
      component.setAttributeNS(NS, "android:label", "@string/gboard_patches_app_display_name");
      if (filter.hasAttributeNS(NS, "label"))
        filter.setAttributeNS(NS, "android:label", "@string/gboard_patches_app_display_name");
    }
  }
}
