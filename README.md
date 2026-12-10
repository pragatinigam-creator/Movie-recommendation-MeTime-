# MeTime — Movie Recommendation System

**[Try the live demo](https://metime-movie-demo.techinfopm.chatgpt.site)** · No sign-in required

MeTime helps you pick a movie by mood or genre. Browse the catalog, search by title, open movie details, or save something to your watchlist.

## What you can try

- **Public demo:** Search the sample movie catalog, filter by mood or genre, and save movies to a watchlist stored in your browser. It does not require an account, connect to TMDB, or stream movies.
- **Local Java app:** Run the Java/JSP application with an embedded Tomcat server and a local H2 database. You can continue as a guest or create a local account. Existing Railway accounts and data are separate.

## Run locally on Windows

These instructions are for the updated Windows-ready source. You need **Java 17 or newer**. The release includes a prebuilt JAR and its dependencies, so you do not need to install Tomcat, MySQL, or Maven separately.

1. Extract the entire release ZIP.
2. Double-click `Start-MeTime.bat`.
3. Open [http://127.0.0.1:8088/](http://127.0.0.1:8088/) and select **Continue as Guest** or create a local account.
4. Press **Ctrl+C** in the terminal to stop the server.

If port 8088 is busy, run this from PowerShell in the project folder:

```powershell
$env:METIME_PORT = '8089'
.\Start-MeTime.bat
```

Then open `http://127.0.0.1:8089/`.

### Build from source

With a JDK and `javac` available, run `Build-MeTime.bat` from the updated release folder, then launch `Start-MeTime.bat`. The bundled sample catalog works without API keys.

## Tech stack

Java · JSP · Servlets · JDBC · Embedded Tomcat · H2 · JavaScript
