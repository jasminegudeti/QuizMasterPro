# QuizMaster Pro

A complete Java web application (JSP + Servlets + JDBC + Oracle Database XE)
for taking timed multiple-choice quizzes across seven subjects: **HTML, CSS,
JavaScript, Java, SQL, C, and DSA**. Built as a classic **Eclipse Dynamic Web
Project** — no Maven, no Spring Boot, no Hibernate.

---

## 1. Technology Stack

| Layer            | Technology                          |
|-------------------|--------------------------------------|
| UI                 | JSP, HTML5, CSS3 (glassmorphism), vanilla JavaScript |
| Controller         | Java Servlets (javax.servlet 3.1)   |
| Data Access        | JDBC (DAO pattern)                  |
| Database           | Oracle Database XE                  |
| Application Server | Apache Tomcat 9                     |
| IDE                | Eclipse IDE for Enterprise Java Developers |
| Build              | Plain Dynamic Web Project (no Maven/Gradle) |

---

## 2. Project Structure

```
QuizMasterPro/
├── WebContent/
│   ├── css/style.css
│   ├── js/login.js, register.js, quiz.js
│   ├── images/
│   ├── WEB-INF/
│   │   ├── web.xml
│   │   └── lib/                 <- put ojdbc8.jar here
│   ├── index.jsp
│   ├── register.jsp
│   ├── login.jsp
│   ├── dashboard.jsp
│   ├── quiz.jsp
│   ├── result.jsp
│   └── profile.jsp
├── src/
│   ├── controller/
│   │   ├── LoginServlet.java
│   │   ├── RegisterServlet.java
│   │   ├── LogoutServlet.java
│   │   ├── DashboardServlet.java   (extra: guards /dashboard route)
│   │   ├── QuizServlet.java        (extra: loads questions for a subject)
│   │   ├── SubmitQuizServlet.java  (extra: grades & saves the attempt)
│   │   ├── ProfileServlet.java     (extra: loads profile statistics)
│   │   └── AuthFilter.java         (extra: blocks direct .jsp access when logged out)
│   ├── dao/
│   │   ├── LoginDAO.java
│   │   ├── RegisterDAO.java
│   │   └── QuizDAO.java
│   ├── model/
│   │   ├── User.java
│   │   ├── Question.java
│   │   └── Result.java             (extra: represents a RESULTS row)
│   └── util/
│       └── DBConnection.java
├── sql/
│   ├── 00_create_user.sql
│   ├── 01_create_schema.sql
│   ├── 02_insert_questions.sql
│   └── 03_sample_users.sql
├── lib/
│   └── servlet-api.jar            <- compile-time only, put here (NOT in WEB-INF/lib)
├── .vscode/
│   ├── settings.json              <- Java source/library paths for VS Code
│   └── extensions.json            <- recommended VS Code extensions
├── .project / .classpath / .settings/   <- Eclipse project metadata
└── README.md
```

> **Note on extra files:** the brief listed `LoginServlet`, `RegisterServlet`
> and `LogoutServlet` explicitly. To make the quiz, results, and profile
> screens actually function end-to-end (and to enforce the "no direct access
> without login" requirement robustly), a few additional classes were added:
> `DashboardServlet`, `QuizServlet`, `SubmitQuizServlet`, `ProfileServlet`
> and `AuthFilter`. Every file listed in the original structure is present
> and unmodified in purpose — these are additive, not substitutions.

---

## 3. Database Setup (Oracle Database XE)

### 3.1 Install Oracle XE
Download and install Oracle Database XE (18c or 21c) from the official
Oracle site if you don't already have it running, and make sure the
listener is running on port **1521** with service name **xe**.

### 3.2 Create the application schema/user
Connect as `SYSTEM` (SQL*Plus, SQLcl, or SQL Developer) and run:

```
sql/00_create_user.sql
```

This creates a `quizmaster` / `quizmaster` schema user with the privileges
needed to create tables and sequences.

> Change the password in production! This is a learning/demo default.

### 3.3 Create tables and load sample data
Connect **as the `quizmaster` user** and run, in order:

```
sql/01_create_schema.sql       -- creates USERS, QUESTIONS, RESULTS + sequences
sql/02_insert_questions.sql    -- inserts 70 questions (10 per subject)
sql/03_sample_users.sql        -- optional: one ready-to-use test login
```

After this you should have:
- `USERS` (ID, NAME, EMAIL, PASSWORD)
- `QUESTIONS` (QUESTION_ID, SUBJECT, QUESTION, OPTION1-4, CORRECT_OPTION, EXPLANATION) — 70 rows
- `RESULTS` (RESULT_ID, USER_EMAIL, SUBJECT, SCORE, TOTAL_QUESTIONS, DATE_TIME)

Optional sample login (from `03_sample_users.sql`):
```
Email:    test@quizmaster.com
Password: test123
```

---

## 4. Oracle JDBC Driver Setup

The Oracle JDBC driver JAR is **not** bundled in this ZIP (it's proprietary
and must be downloaded from Oracle directly).

1. Download `ojdbc8.jar` from
   https://www.oracle.com/database/technologies/appdev/jdbc-downloads.html
   (choose a version compatible with Java 8+ and your Oracle XE version).
2. Copy it into `WebContent/WEB-INF/lib/ojdbc8.jar`.
3. The included `.classpath` file already references this exact path, so
   once the JAR is in place Eclipse will pick it up automatically.
4. Because it lives under `WEB-INF/lib`, Tomcat will deploy it with the
   application automatically — no manual copy into Tomcat's own `/lib`
   folder is needed.

If you named your download something other than `ojdbc8.jar`, either
rename it to match, or update the `<classpathentry>` path in `.classpath`
and re-add the library via *Build Path → Configure Build Path → Libraries*.

> **Using an older environment (Oracle 10g XE + `ojdbc14.jar`)?** That
> combination still works. Rename `ojdbc14.jar` to match (or edit the
> `<classpathentry>` path in `.classpath`), keep the URL format
> `jdbc:oracle:thin:@localhost:1521:XE`, and update `DB_USER`/`DB_PASSWORD`
> in `DBConnection.java` if you're connecting directly as `SYSTEM` instead
> of a dedicated schema user (see the security note in Section 10 — a
> dedicated schema user is strongly preferred over using `SYSTEM`).

---

## 4.5 Servlet API Setup (fixes "HttpServlet not found on the Java Build Path")

If you've hit this exact Eclipse error:

```
The default superclass "javax.servlet.http.HttpServlet", according to the
project's Dynamic Web Module facet version (3.1), was not found on the
Java Build Path.
```

...it's almost always caused by one thing: **a `servlet-api.jar` copied
directly into `WebContent/WEB-INF/lib`**. That folder is packaged into the
deployed WAR, so a manually-added servlet API jar there duplicates/conflicts
with the servlet classes Tomcat already provides at runtime, and it also
confuses Eclipse's "Web App Libraries" virtual container that JSPs resolve
`HttpServlet` against — which is exactly what produces the red mark on
`WebContent` and the error on `dashboard.jsp`.

**This project avoids that trap entirely:**
- The servlet API jar belongs in the **project-root `lib/` folder**
  (sibling to `src/` and `WebContent/`) — never inside `WEB-INF/lib`.
- `.classpath` already references it directly:
  `<classpathentry kind="lib" path="lib/servlet-api.jar"/>`
- Because `lib/` sits outside `WebContent`, Eclipse's Deployment Assembly
  never packages it into the WAR — so there's no runtime duplication, and
  Tomcat's own servlet container classes are the only ones used at runtime.

**To set it up:**
1. Download `javax.servlet-api-4.0.1.jar` (matches Tomcat 9 / Servlet 4.0)
   from Maven Central:
   `https://repo1.maven.org/maven2/javax/servlet/javax.servlet-api/4.0.1/javax.servlet-api-4.0.1.jar`
2. Rename it to `servlet-api.jar` and place it at `lib/servlet-api.jar`.
3. In Eclipse: right-click project → **Refresh** (F5), then **Project →
   Clean → Clean this project**. The red mark should clear immediately
   once the jar is present, since `.classpath` already points at it.
4. If it still doesn't clear: Project → Properties → **Targeted Runtimes**
   → confirm **Apache Tomcat v9.0** is checked, and Project Facets →
   Runtimes → same check. Both need to agree, not just one.
5. **JDK version note:** if your system `JAVA_HOME` points at a very new
   JDK (e.g. JDK 21+/24), keep this *project's* JRE pinned to 8 or 11
   instead — go to Project Properties → Java Build Path → Libraries → edit
   the JRE System Library → select JDK 8/11. Very new JDKs are untested
   against Eclipse WTP's older Dynamic Web Module 3.1 tooling and can
   cause the server-runtime container to silently fail to resolve, which
   produces the same "HttpServlet not found" symptom even when everything
   else is configured correctly. This project's `.classpath` and facet
   files already request `JavaSE-1.8` — just make sure a matching JDK is
   actually installed and selected in Eclipse's Installed JREs list.

---

## 5. Configure Database Credentials

Open `src/util/DBConnection.java` and confirm/update these constants to
match your environment:

```java
private static final String DB_URL = "jdbc:oracle:thin:@localhost:1521:xe";
private static final String DB_USER = "quizmaster";
private static final String DB_PASSWORD = "quizmaster";
```

If your XE instance uses a pluggable database service name instead of the
`xe` SID (common on 21c XE, service name `XEPDB1`), use:
```java
private static final String DB_URL = "jdbc:oracle:thin:@localhost:1521/XEPDB1";
```

---

## 6. Import into Eclipse

1. Open Eclipse (Enterprise Java / Java EE edition).
2. **File → Import → General → Existing Projects into Workspace**.
3. Choose **Select root directory** and point it at the extracted
   `QuizMasterPro` folder (the one containing `.project`).
4. Make sure **"QuizMasterPro"** is checked, then click **Finish**.
5. The project should show up with a Dynamic Web Project icon. If Eclipse
   prompts about missing facets/runtimes, point it at your installed
   **Apache Tomcat v9.0** server runtime (Preferences → Server → Runtime
   Environments → Add… if you haven't defined one yet).
6. Add `ojdbc8.jar` as described in Section 4 if you haven't already.
7. Right-click the project → **Properties → Targeted Runtimes** → ensure
   **Apache Tomcat v9.0** is checked.

---

## 7. Run on Apache Tomcat 9

1. In Eclipse, open the **Servers** view (Window → Show View → Servers).
2. Right-click → **New → Server**, choose **Apache Tomcat v9.0**, and point
   it at your local Tomcat 9 installation folder.
3. Right-click the `QuizMasterPro` project → **Run As → Run on Server**,
   select your Tomcat 9 server, and click **Finish**.
4. Tomcat will start and deploy the app. Your browser should open to:
   ```
   http://localhost:8080/QuizMasterPro/
   ```
   (If it doesn't auto-open, navigate there manually — `index.jsp` is the
   configured welcome file.)

---

## 7.5 Running in VS Code (instead of Eclipse)

This project works in VS Code too, without any restructuring — the same
`src/`, `WebContent/`, `lib/`, and `.classpath` layout is used by both.

1. **Install extensions** (VS Code will prompt you via `.vscode/extensions.json`,
   or install manually):
   - **Extension Pack for Java** (`vscjava.vscode-java-pack`) — compiler,
     debugger, project support.
   - **Community Server Connectors** (`redhat.vscode-community-server-connector`)
     — this is VS Code's equivalent of Eclipse WTP; it can start/stop a
     local Tomcat server and deploy a web app folder to it directly.
2. **Open the folder** `QuizMasterPro` (the one containing `.project`) in
   VS Code — File → Open Folder.
3. Make sure `lib/servlet-api.jar` and `WebContent/WEB-INF/lib/ojdbc8.jar`
   are both in place (Sections 4 and 4.5) — `.vscode/settings.json`
   already tells the Java extension to treat every jar under `lib/` and
   `WebContent/WEB-INF/lib/` as a referenced library, and `src/` as the
   source root, so once the jars exist the project should build with zero
   red squiggles.
4. **Add a Tomcat server**: open the Community Server Connectors view
   (Server icon in the Activity Bar) → **+** → Tomcat → point it at your
   local Tomcat 9 installation folder (same one used in Eclipse).
5. **Deploy**: right-click the server → **Add Deployment** → select the
   `QuizMasterPro` project/folder → Start the server.
6. Browse to `http://localhost:8080/QuizMasterPro/` — same URL as the
   Eclipse workflow.

If you'd rather skip the server-connector extension entirely and just use
a terminal, you can compile manually and let your existing Tomcat 9
`webapps/` folder handle deployment:

```bash
# from the QuizMasterPro project root
mkdir -p WebContent/WEB-INF/classes
javac -cp "lib/*:WebContent/WEB-INF/lib/*" -d WebContent/WEB-INF/classes $(find src -name "*.java")
# then copy (or symlink) WebContent/ into <tomcat>/webapps/QuizMasterPro
```
(On Windows, use `;` instead of `:` in the `-cp` argument.)

---

## 8. Using the Application

1. **Register** a new account (or use the sample login from Section 3.3).
2. **Login** — this creates an `HttpSession` holding the logged-in user.
3. **Dashboard** — pick one of the 7 subject cards to start a quiz.
4. **Quiz** — answer 10 questions, one at a time, using **Previous/Next**,
   the **progress bar**, and the **30-second-per-question timer** (the quiz
   auto-advances when time runs out on a question).
5. **Submit** — grades your answers, saves the attempt to the `RESULTS`
   table, and shows your **score, percentage, pass/fail badge**, and a
   **detailed review with explanations for every wrong answer**.
6. **Profile** — shows total quizzes attempted, highest score, and full
   quiz history.
7. **Logout** — invalidates the session.

### Access control
`dashboard.jsp`, `quiz.jsp`, `result.jsp`, and `profile.jsp` are protected
two ways:
- Each is normally reached through a servlet (`/dashboard`, `/quiz`,
  `/profile`, `/submitQuiz`) that checks `session.getAttribute("user")`
  before forwarding.
- `AuthFilter` additionally intercepts **direct** requests to the `.jsp`
  files themselves and redirects unauthenticated users to `login.jsp`.

---

## 9. Troubleshooting

| Problem | Likely Cause / Fix |
|---|---|
| `ClassNotFoundException: oracle.jdbc.driver.OracleDriver` | `ojdbc8.jar` missing from `WEB-INF/lib` — see Section 4. |
| `ORA-12541: TNS:no listener` | Oracle XE service/listener isn't running, or wrong port/host in `DBConnection.java`. |
| `ORA-01017: invalid username/password` | Check `DB_USER`/`DB_PASSWORD` in `DBConnection.java` match Section 3.2. |
| Blank/404 on `http://localhost:8080/QuizMasterPro/` | Confirm the context root is `QuizMasterPro` (Project Properties → Web Project Settings) and that the server actually deployed the app (check the Servers view / console log). |
| Login always fails even with correct credentials | Confirm `02_insert_questions.sql`/`03_sample_users.sql` ran against the **same** schema referenced by `DBConnection.java`. |
| `HttpServlet not found on the Java Build Path` / red mark on `WebContent` | See **Section 4.5** — almost always a `servlet-api.jar` mistakenly placed in `WEB-INF/lib` instead of the project-root `lib/` folder. |
| `The requested URL /QuizMasterPro/ was not found on this server` | The app either isn't published yet (Eclipse: right-click server → Publish) or the context root doesn't match — check Project Properties → Web Project Settings → Context Root is exactly `QuizMasterPro`. |
| Tomcat won't start / port already in use | Another process is holding port 8080 (or Tomcat's shutdown port 8005). Find it with `netstat -ano \| findstr 8080` (Windows) or `lsof -i :8080` (macOS/Linux) and stop it, or change Tomcat's HTTP port in `server.xml` / the Eclipse Servers view. |
| `ORA-00907: missing right parenthesis` / `ORA-00955: name is already used` while running the SQL scripts | Usually means a script (or part of it) already ran once — check `sql/01_create_schema.sql` isn't being re-run against tables that already exist, or that a copy-paste into SQL*Plus/SQL Developer didn't get cut off mid-statement. |

---

## 10. Security Notes (for a production version)

This project stores passwords in **plain text** to keep the JDBC/DAO code
approachable for learning purposes. Before using this in anything beyond a
demo/classroom setting, you should at minimum:
- Hash passwords (e.g. BCrypt) instead of storing/comparing them in plain text.
- Add CSRF tokens to the login/register/quiz-submit forms.
- Use a connection pool (e.g. Tomcat JDBC pool / `<Resource>` in `context.xml`)
  instead of opening a fresh `DriverManager` connection per request.
- Move the DB credentials out of source code and into an environment
  variable or a `context.xml` JNDI resource.

---

## 11. License

Provided as-is for educational purposes.
