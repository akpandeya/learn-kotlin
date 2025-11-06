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
| `make build` | Build the application (includes tests) |
| `make test` | Run tests |
| `make clean` | Clean build artifacts |
| `make stop` | Stop all Gradle daemons |
| `make fresh-run` | Stop daemons and run fresh |
| `make help` | Show all available commands |

## Learning Path

This project follows a structured learning path with **90 detailed tasks** organized into 22 modules.

📋 **See [TODO.md](TODO.md) for the complete learning roadmap with checkboxes to track your progress!**

### Learning Modules

1. **Setup & Verification** (1 task)
2. **Database Setup** (5 tasks) - PostgreSQL with Docker
3. **Data Model** (3 tasks) - Entities, repositories, DTOs
4. **Service Layer** (6 tasks) - Business logic for all operations
5. **Controller Setup** (2 tasks) - REST controller foundation
6. **GET Endpoints** (4 tasks) - List and retrieve operations
7. **POST Endpoint** (2 tasks) - Create operations
8. **PUT Endpoint** (2 tasks) - Update operations
9. **DELETE Endpoint** (2 tasks) - Delete operations
10. **Query Parameters** (3 tasks) - Filtering and searching
11. **Validation** (5 tasks) - Input validation and error responses
12. **Error Handling** (6 tasks) - Global exception handling
13. **Integration Testing** (7 tasks) - Test all endpoints
14. **Kafka Setup** (4 tasks) - Docker and configuration
15. **Kafka Events** (4 tasks) - Event models and serialization
16. **Kafka Producer** (6 tasks) - Send events on CRUD operations
17. **Integrate Kafka** (4 tasks) - Connect service layer with producer
18. **Kafka Consumer** (5 tasks) - Listen and process events
19. **Kafka Testing** (4 tasks) - End-to-end event testing
20. **Advanced Kafka** (4 tasks) - DLQ, retries (optional)
21. **Documentation** (4 tasks) - API docs, Kafka docs
22. **Final Polish** (7 tasks) - Pagination, monitoring, Docker

### Getting Started

1. Open [TODO.md](TODO.md)
2. Start with Module 1, Task 1
3. Check off each task as you complete it
4. Commit your progress after each module

**Work sequentially - each task builds on the previous one!**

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
