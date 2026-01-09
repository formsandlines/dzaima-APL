import java.util.HashSet;
import java.io.UnsupportedEncodingException;
static final Null NULL = Null.NULL;
Scope global;
Main.StdSys sys;
APLP5 thisobj = this;
boolean inSettings = false;
APLGraphics mainGraphics;
P5 p5;
void settings() {
  Main.colorful = false;
  mainGraphics = new APLGraphics();
  inSettings = true;
  if (args == null) args = new String[]{"ma"};
  
  sys = new Main.StdSys();
  global = new Scope(sys);
  String s;
  try {
    s = new String(loadBytes(args[0]), "UTF-8");
  } catch (UnsupportedEncodingException e) {
    throw new DomainError("failed to load file");
  }
  p5 = new P5();
  global.set("P5", p5);
  p5.lm = new MouseButton(LEFT);
  p5.rm = new MouseButton(RIGHT);
  p5.mm = new MouseButton(CENTER);
  //Main.debug = true;
  exec(s);
}
void setup() {
  mainGraphics.g = g;
  inSettings = false;
  call(setup, arr(mouseX, mouseY));
}
void exec(String s) {
  try {
    APL.Main.exec(s, global);
  } catch(APLError e) {
    e.print(sys);
  } catch (Throwable e) {
    e.printStackTrace();
    throw e;
  }
}
void call(Fun f, Value a, Value w) {
  if (f == null) return;
  try {
    f.callObj(a, w);
  } catch (APLError e) {
    e.print(sys);
    e.printStackTrace();
    throw e;
  } catch (Throwable e) {
    new NotErrorError("last known function:", null).print(sys);
    e.printStackTrace();
    throw e;
  }
}
void call(Fun f, Value w) {
  if (f == null) return;
  try {
    f.callObj(w);
  } catch (APLError e) {
    e.print(sys);
    e.printStackTrace();
    throw e;
  } catch (Throwable e) {
    e.printStackTrace();
    throw e;
  }
}
