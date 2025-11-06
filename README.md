# Learn Kotlin - Spring Boot CRUD Application

A step-by-step learning project to build a CRUD application using Spring Boot and Kotlin.

## Prerequisites

- **Java 21** (recommended) or Java 17+
- **Gradle** (included via Gradle Wrapper)
- **Make** (optional, for convenience commands)

### Installing Java

If you don't have Java 21 installed:

**macOS (using Homebrew):**
```bash
brew install openjdk@21
sudo ln -sfn /opt/homebrew/opt/openjdk@21/libexec/openjdk.jdk /Library/Java/JavaVirtualMachines/openjdk-21.jdk
echo 'export PATH="/opt/homebrew/opt/openjdk@21/bin:$PATH"' >> ~/.zshrc
source ~/.zshrc
```

**Verify installation:**
```bash
java -version
```

## Getting Started

### Quick Start (with Make)

```bash
# Show all available commands
make help

# Run the application
make run

# Or for a fresh start (stops all Gradle daemons first)
make fresh-run
```

### Manual Start (without Make)

```bash
# Run the application
./gradlew bootRun

# If you encounter Java version issues, stop all Gradle daemons first
pkill -f GradleDaemon
./gradlew bootRun
```

## Testing the Application

Once the application starts (look for "Started Application in X seconds"), test the endpoint:

**Using curl:**
```bash
curl http://localhost:8080/hello
```

**Or open in browser:**
```
http://localhost:8080/hello
```

You should see: `Hello, World!`

## Project Structure

```
.
├── src/
│   └── main/
│       ├── kotlin/
│       │   └── com/learn/
│       │       ├── Application.kt        # Main Spring Boot application
│       │       └── HelloController.kt    # REST controller with /hello endpoint
│       └── resources/
│           └── application.properties    # Application configuration
├── build.gradle.kts                      # Gradle build configuration
├── settings.gradle.kts                   # Gradle settings
└── Makefile                              # Convenience commands
```

## Common Commands

| Command | Description |
|---------|-------------|
| `make run` | Start the application |
| `make build` | Build the application |
| `make clean` | Clean build artifacts |
| `make stop` | Stop all Gradle daemons |
| `make fresh-run` | Stop daemons and run fresh |

## Learning Exercises

### Exercise 1: Add a New Endpoint

Try adding a new endpoint to `HelloController.kt`:

```kotlin
@GetMapping("/name")
fun getName(): String {
    return "Your Name"
}
```

Restart the app and test: `curl http://localhost:8080/name`

### Next Steps
- Add more endpoints (GET, POST, PUT, DELETE)
- Add data models
- Integrate a database (H2, PostgreSQL)
- Add validation
- Add error handling

## Troubleshooting

### Java Version Issues

If you see errors related to Java version compatibility:

1. Stop all Gradle daemons: `make stop` or `./gradlew --stop`
2. Ensure you're using Java 21: `java -version`
3. Try running again: `make run`

### Port Already in Use

If port 8080 is already in use, change it in `src/main/resources/application.properties`:

```properties
server.port=8081
```

## Contributing

This is a learning project. Feel free to experiment and break things!

## Resources

- [Spring Boot Documentation](https://spring.io/projects/spring-boot)
- [Kotlin Documentation](https://kotlinlang.org/docs/home.html)
- [Gradle User Guide](https://docs.gradle.org/current/userguide/userguide.html)
