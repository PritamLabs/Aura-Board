"""Compile only the Aura additions. API shapes are compile-only and never packaged."""

from pathlib import Path
import subprocess as sp
import os


def compile_addons():
    api = "app.morphe.patcher."
    m = api + "util.proxy.mutableTypes."
    p = api + "patch."
    d = "com.android.tools.smali.dexlib2.iface."
    defs = {
        d
        + "ClassDef": "interface ClassDef { String getType(); String getSuperclass(); }",
        m
        + "MutableMethod": "abstract class MutableMethod {public abstract int getAccessFlags(); public abstract String getName(); public abstract java.util.List getParameterTypes(); public abstract String getReturnType();}",
        m
        + "MutableClass": "abstract class MutableClass {public abstract java.util.Set<MutableMethod> getMethods();}",
        api
        + "extensions.InstructionExtensions": "abstract class InstructionExtensions {public static InstructionExtensions INSTANCE; public abstract void addInstruction(MutableMethod m,int i,String s);}",
        p + "Patch": "class Patch {}",
        p + "Compatibility": "class Compatibility {}",
        p + "BytecodePatch": "class BytecodePatch extends Patch {}",
        p + "ResourcePatch": "class ResourcePatch extends Patch {}",
        p
        + "PatchKt": "class PatchKt {public static native BytecodePatch bytecodePatch(String n,String d,boolean b,Function1<BytecodePatchBuilder,Unit> f);}",
        p
        + "BytecodePatchBuilder": "abstract class BytecodePatchBuilder {public abstract void compatibleWith(Compatibility... a);public abstract void dependsOn(Patch... p);public abstract void execute(Function1<BytecodePatchContext,Unit> f);}",
        p
        + "BytecodePatchContext": "abstract class BytecodePatchContext {public abstract void classDefForEach(Function1<ClassDef,Unit> f); public abstract MutableClass mutableClassDefBy(String s);}",
    }
    for name, body in defs.items():
        pkg, cls = name.rsplit(".", 1)
        Path("api", cls + ".java").write_text(
            f"package {pkg}; import kotlin.Unit; import kotlin.jvm.functions.Function1; import {d}*; import {m}*; public "
            + body
        )
    cp = os.pathsep.join(
        ["base.mpp", "api", *[str(j) for j in Path("lib").glob("*.jar")]]
    )

    def javac(src, dest):
        sp.run(
            [
                "java",
                "-m",
                "jdk.compiler/com.sun.tools.javac.Main",
                "-source",
                "17",
                "-target",
                "17",
                "-proc:none",
                "-sourcepath",
                "",
                "-cp",
                cp,
                "-d",
                dest,
                *src,
            ],
            check=True,
        )

    javac(Path("api").glob("*.java"), "api")
    javac(Path("../src").glob("*.java"), "tools")
    javac(["../src/Brand.java", "../src/PrismPatch.java"], "cls")
    sp.run(
        [
            "java",
            "-cp",
            "lib/r8.jar",
            "com.android.tools.r8.D8",
            "--min-api",
            "26",
            "--release",
            "--output",
            "dex",
            *Path("cls/app").rglob("*.class"),
        ],
        check=True,
    )
