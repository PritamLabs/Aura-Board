import app.pritam.brand.Brand;
import java.io.*;
import java.nio.file.*;
import javax.xml.parsers.*;

class Check {
  public static void main(String[] a) throws Exception {
    var f = DocumentBuilderFactory.newInstance();
    f.setNamespaceAware(true);
    var doc =
        f.newDocumentBuilder()
            .parse(
                new ByteArrayInputStream(
                    "<manifest xmlns:android='http://schemas.android.com/apk/res/android'><application android:label='Gboard' android:icon='@mipmap/stock' android:roundIcon='@mipmap/round'><activity android:label='Gboard' android:icon='@mipmap/original'><intent-filter><action android:name='android.intent.action.MAIN'/><category android:name='android.intent.category.LAUNCHER'/></intent-filter></activity></application></manifest>"
                        .getBytes()));
    Brand.labels(doc, "Aura Board");
    var app = (org.w3c.dom.Element) doc.getElementsByTagName("application").item(0);
    assert app.getAttribute("android:icon").equals("@mipmap/stock");
    assert app.getAttribute("android:roundIcon").equals("@mipmap/round");
    var activity = (org.w3c.dom.Element) doc.getElementsByTagName("activity").item(0);
    assert activity.getAttribute("android:icon").equals("@mipmap/original");
    assert activity.getAttribute("android:label").equals("@string/gboard_patches_app_display_name");
    var dir = Files.createTempDirectory("aura");
    var xml = Files.createDirectories(dir.resolve("values")).resolve("strings.xml");
    Files.writeString(xml, "<resources><string name=\"app_name\">Gboard</string></resources>");
    Brand.values(xml.toFile(), "Aura Board");
    assert Files.readString(xml).contains(">Aura Board<");
    assert Files.list(dir).count() == 1;
  }
}
