# FTC Robot Simulator

A Java Swing desktop app that lets you **write FTC OpMode code**, compile it live, and **watch your robot move** on a 2D field — with animated motor/servo indicators.

---

## ✨ Features

| Feature | Details |
|---|---|
| **Syntax-highlighted editor** | Java editor powered by RSyntaxTextArea (dark theme) |
| **Real FTC SDK package names** | Imports match the actual FTC SDK — paste real code directly |
| **Live 2D field** | 144"×144" field with animated robot, heading arrow, and corner wheels |
| **Motor power bars** | Green/red bars show power direction and magnitude in real-time |
| **Servo arcs** | Circular arcs around the robot show servo positions |
| **Encoder ticks** | Simulated encoder values update as the robot moves |
| **Telemetry panel** | Displays all `telemetry.addData()` output |
| **Drive auto-detection** | Mecanum (`frontLeft/frontRight/backLeft/backRight`) or tank (`left/right`) |
| **Gamepad stubs** | `gamepad1` / `gamepad2` fields exist (always zeroed — extend later) |

---

## 🚀 Quick Start

### Prerequisites
- **Java 11+ JDK** (must be JDK, not just JRE — needed for runtime compilation)
- **Apache Maven 3.6+** (or use the Maven wrapper)

Check: `javac -version` and `mvn -version`

### Build & Run

**macOS / Linux:**
```bash
chmod +x run.sh
./run.sh
```

**Windows:**
```
run.bat
```

**Or manually:**
```bash
mvn package -DskipTests
java -jar target/ftc-simulator-1.0-jar-with-dependencies.jar
```

---

## 🎮 Using the Simulator

1. **Write (or paste) your OpMode** in the left editor
2. Press **INIT** (or F5) — this compiles and initialises your OpMode
3. Check the console below the editor for any compile errors
4. Press **START** — the robot begins executing `runOpMode()`
5. Press **STOP** to halt execution
6. Press **RESET** to clear state and start fresh

---

## 📦 Supported FTC SDK Classes

### `com.qualcomm.robotcore.hardware`

| Class | Key Methods Supported |
|---|---|
| `DcMotor` | `setPower`, `getPower`, `setDirection`, `setMode`, `getCurrentPosition`, `setTargetPosition`, `isBusy`, `setZeroPowerBehavior` |
| `DcMotorSimple` | `setPower`, `getPower`, `setDirection`, `getDirection` |
| `Servo` | `setPosition`, `getPosition`, `setDirection`, `scaleRange` |
| `HardwareMap` | `get(Class, String)` for DcMotor and Servo |

### `com.qualcomm.robotcore.eventloop.opmode`

| Class | Key Methods Supported |
|---|---|
| `LinearOpMode` | `runOpMode`, `waitForStart`, `opModeIsActive`, `isStopRequested`, `sleep` |
| `OpMode` | `init`, `loop`, `start`, `stop`, `getRuntime` |

### `org.firstinspires.ftc.robotcore.external`

| Class | Key Methods Supported |
|---|---|
| `Telemetry` | `addData`, `addLine`, `update`, `clear`, `clearAll` |

---

## 🤖 Drive Train Auto-Detection

The simulator auto-detects your drive train from motor names:

| Drive Type | Required Motor Names |
|---|---|
| **Mecanum** | `frontLeft`, `frontRight`, `backLeft`, `backRight` |
| **Tank / Differential** | Any names containing `left` and `right` |
| **Generic** | All other configs — robot moves by average motor power |

---

## 🔧 Extending the Simulator

### Adding Gamepad Support
Edit `LinearOpMode.java` → `Gamepad` inner class. You can wire up a `KeyListener` in `SimulatorApp` to set gamepad fields.

### Adding More Hardware
Edit `HardwareMap.java` → `get()` method. Add cases for new hardware types (e.g. `ColorSensor`, `IMU`).

### Changing Robot Speed
Edit `SimulationEngine.java` → `SPEED_IPS` (inches per second at full power) and `ROT_RADS` (radians per second at full rotation).

---

## 🗂 Project Structure

```
ftc-simulator/
├── pom.xml
├── run.sh / run.bat
└── src/main/java/
    ├── ftcsim/
    │   ├── Main.java              ← Entry point
    │   ├── SimulatorApp.java      ← Main JFrame + UI
    │   ├── FieldPanel.java        ← 2D field renderer (60 fps)
    │   ├── StatusPanel.java       ← Telemetry, motor bars, servo bars
    │   ├── RobotState.java        ← Shared thread-safe state
    │   ├── SimulationEngine.java  ← Physics (50 Hz, Swing Timer)
    │   ├── CodeRunner.java        ← Runtime Java compilation + OpMode runner
    │   └── SimTelemetry.java      ← Telemetry implementation
    ├── com/qualcomm/robotcore/
    │   ├── eventloop/opmode/
    │   │   ├── OpMode.java
    │   │   └── LinearOpMode.java
    │   └── hardware/
    │       ├── DcMotorSimple.java
    │       ├── DcMotor.java
    │       ├── Servo.java
    │       └── HardwareMap.java
    └── org/firstinspires/ftc/robotcore/external/
        └── Telemetry.java
```

---

## ⚠️ Known Limitations

- Gamepad inputs are always zeroed (extend `Gamepad` + `KeyListener` to add keyboard control)
- No collision detection or game elements on the field
- Iterative `OpMode` (non-Linear) runs `init()` only — `loop()` not yet driven by a timer
- No support for `IMU`, `ColorSensor`, or other sensors (stubs easy to add)

---

## 🛠 Troubleshooting

**"No Java compiler found"**  
You're running a JRE, not a JDK. Install the JDK: `sudo apt install openjdk-21-jdk` (Linux) or download from [adoptium.net](https://adoptium.net)

**Compile errors shown in console**  
The error messages include line numbers — they reference the code in the editor.

**Robot doesn't move after Start**  
Make sure your motors are named `frontLeft` / `frontRight` / `backLeft` / `backRight` (or include "left"/"right") for the physics to kick in.
