Java 21 upgrade notes

This repository has been updated to target Java 21 (latest LTS as of 2025-10-26).

What changed
- Both root `pom.xml` and `EventManagementSystem/pom.xml` set maven.compiler.source/target to 21 and include `<release>21</release>` in compiler-plugin configuration.
- The Maven Enforcer plugin was added to both POMs to fail the build if Java < 21 is used: `maven-enforcer-plugin:3.3.0` with `requireJavaVersion` rule.

Developer steps to use Java 21 locally
1. Install a JDK 21 distribution.
   - Homebrew (macOS):
     brew install liberica-jdk21 or brew install temurin@21
   - SDKMAN (recommended):
     curl -s "https://get.sdkman.io" | bash
     sdk install java 21.0.0-tem
   - Or download from Adoptium/Eclipse Temurin, BellSoft Liberica, or Oracle.

2. Point your shell to JDK 21 (example for zsh):

   # set JAVA_HOME for current session (example path may differ)
   export JAVA_HOME="/Library/Java/JavaVirtualMachines/temurin-21.jdk/Contents/Home"
   export PATH="$JAVA_HOME/bin:$PATH"

   # verify
   java -version
   javac -version

3. Build the project with Maven (recommended to skip tests first on initial run):

   mvn -U -DskipTests clean package

   The Enforcer plugin will fail the build if your `java` is not Java 21 or higher.

CI / Docker / Deployment notes
- Ensure CI runners use JDK 21 images (e.g., `azul/zulu-openjdk:21-jdk` or `temurin:21-jdk`).
- For containers, use a multi-stage Dockerfile with `eclipse-temurin:21-jdk` for build and a suitable runtime image for the final artifact.

If you want, I can:
- Add a `.sdkmanrc` or `.java-version` to pin JDK 21 for developers.
- Add a CI workflow to run builds with JDK 21.
- Create a Dockerfile that builds and packages the WAR using JDK 21.

If the automated Java upgrade tool is required, note that the specialized Copilot upgrade tool is restricted to certain plans — I attempted to run it and it returned an authorization error. I implemented the safe manual changes above so the project now enforces Java 21 at build time.