# Learn Kotlin Spring Boot - Learning Path

Track your progress through this Spring Boot + Kotlin learning journey. Check off tasks as you complete them!

---

## Module 1: Setup & Verification

- [X] Verify Hello World endpoint works - Run `make run` and test `curl http://localhost:8080/hello`

---

## Module 2: Database Setup with PostgreSQL

- [ ] Create `docker-compose.yml` with PostgreSQL configuration
- [ ] Add PostgreSQL and JPA dependencies to `build.gradle.kts`
- [ ] Configure database connection in `application.properties` (URL, username, password)
- [ ] Start PostgreSQL with `docker-compose up -d` and verify connection
- [ ] Test database connection by running the application

---

## Module 3: Data Model

- [ ] Create a `Task` entity class with `@Entity` annotation
  - Fields: `id` (Long), `title` (String), `description` (String), `completed` (Boolean), `createdAt` (LocalDateTime)
- [ ] Create `TaskRepository` interface extending `JpaRepository<Task, Long>`
- [ ] Create `TaskDTO` data class for API requests/responses

---

## Module 4: Service Layer

- [ ] Create `TaskService` class with `@Service` annotation
- [ ] Implement `findAll()` method in TaskService
- [ ] Implement `findById(id: Long)` method with error handling
- [ ] Implement `create(taskDto: TaskDTO)` method
- [ ] Implement `update(id: Long, taskDto: TaskDTO)` method
- [ ] Implement `delete(id: Long)` method

---

## Module 5: REST API - Controller Setup

- [ ] Create `TaskController` class with `@RestController` and `@RequestMapping("/api/tasks")`
- [ ] Inject `TaskService` into controller using constructor injection

---

## Module 6: REST API - GET Endpoints

- [ ] Implement `GET /api/tasks` - List all tasks
  - Use `@GetMapping` with no path
  - Return `List<TaskDTO>`
- [ ] Test `GET /api/tasks` with curl or browser
  ```bash
  curl http://localhost:8080/api/tasks
  ```
- [ ] Implement `GET /api/tasks/{id}` - Get single task by ID
  - Use `@GetMapping("/{id}")` with `@PathVariable`
  - Return `TaskDTO` or 404 if not found
- [ ] Test `GET /api/tasks/{id}` with curl for valid and invalid IDs
  ```bash
  curl http://localhost:8080/api/tasks/1
  curl http://localhost:8080/api/tasks/999
  ```

---

## Module 7: REST API - POST Endpoint (Create)

- [ ] Implement `POST /api/tasks` - Create new task
  - Use `@PostMapping` with `@RequestBody`
  - Accept `TaskDTO` and return created task with 201 status
- [ ] Test `POST /api/tasks` with curl sending JSON body
  ```bash
  curl -X POST http://localhost:8080/api/tasks \
    -H "Content-Type: application/json" \
    -d '{"title":"Learn Kotlin","description":"Complete Spring Boot tutorial","completed":false}'
  ```

---

## Module 8: REST API - PUT Endpoint (Update)

- [ ] Implement `PUT /api/tasks/{id}` - Update existing task
  - Use `@PutMapping("/{id}")` with `@PathVariable` and `@RequestBody`
  - Return updated `TaskDTO` or 404 if not found
- [ ] Test `PUT /api/tasks/{id}` with curl sending JSON body
  ```bash
  curl -X PUT http://localhost:8080/api/tasks/1 \
    -H "Content-Type: application/json" \
    -d '{"title":"Learn Kotlin Updated","description":"Updated description","completed":true}'
  ```

---

## Module 9: REST API - DELETE Endpoint

- [ ] Implement `DELETE /api/tasks/{id}` - Delete task
  - Use `@DeleteMapping("/{id}")` with `@PathVariable`
  - Return 204 No Content on success, 404 if not found
- [ ] Test `DELETE /api/tasks/{id}` with curl
  ```bash
  curl -X DELETE http://localhost:8080/api/tasks/1
  ```

---

## Module 10: Query Parameters

- [ ] Add `GET /api/tasks?completed=true|false` - Filter tasks by completion status
  - Use `@RequestParam(required = false)` for optional parameter
- [ ] Add `GET /api/tasks?search=keyword` - Search tasks by title or description
  - Implement repository method with JPQL or Query DSL
- [ ] Test filtering and search with various query parameters
  ```bash
  curl "http://localhost:8080/api/tasks?completed=true"
  curl "http://localhost:8080/api/tasks?search=kotlin"
  curl "http://localhost:8080/api/tasks?completed=false&search=spring"
  ```

---

## Module 11: Validation

- [ ] Add `spring-boot-starter-validation` dependency to `build.gradle.kts`
- [ ] Add `@Valid` annotation to POST/PUT endpoints
- [ ] Add validation annotations to `TaskDTO`:
  - `@NotBlank` on title
  - `@Size(min = 3, max = 100)` on title
  - `@Size(max = 500)` on description
- [ ] Test validation by sending invalid data
  ```bash
  curl -X POST http://localhost:8080/api/tasks \
    -H "Content-Type: application/json" \
    -d '{"title":"","description":"No title"}'
  ```
- [ ] Verify error responses include field-level validation messages

---

## Module 12: Error Handling

- [ ] Create custom exception class `TaskNotFoundException`
- [ ] Create `@ControllerAdvice` class for global exception handling
- [ ] Add `@ExceptionHandler` for `TaskNotFoundException` returning 404
  - Include error message and timestamp in response
- [ ] Add `@ExceptionHandler` for `MethodArgumentNotValidException` returning 400
  - Include field-level errors in response
- [ ] Add `@ExceptionHandler` for generic exceptions returning 500
- [ ] Test error responses for various scenarios:
  - Not found (404)
  - Validation errors (400)
  - Server errors (500)

---

## Module 13: Integration Testing

- [ ] Create `TaskControllerIntegrationTest` class
  - Use `@SpringBootTest` and `@AutoConfigureMockMvc`
- [ ] Write integration test for `GET /api/tasks` endpoint
  - Test empty list and list with data
- [ ] Write integration test for `POST /api/tasks` endpoint
  - Test successful creation
  - Test validation errors
- [ ] Write integration test for `GET /api/tasks/{id}` endpoint
  - Test found and not found cases
- [ ] Write integration test for `PUT /api/tasks/{id}` endpoint
  - Test successful update and not found
- [ ] Write integration test for `DELETE /api/tasks/{id}` endpoint
  - Test successful deletion and not found
- [ ] Run all tests with `make test` and verify they pass

---

## Module 14: Kafka Setup

- [ ] Add Kafka and Zookeeper services to `docker-compose.yml`
  - Configure ports (Kafka: 9092, Zookeeper: 2181)
- [ ] Add Spring Kafka dependencies to `build.gradle.kts`:
  - `spring-kafka`
  - `spring-kafka-test` (for testing)
- [ ] Configure Kafka properties in `application.properties`:
  - `spring.kafka.bootstrap-servers=localhost:9092`
  - `spring.kafka.consumer.group-id=task-service-group`
  - `spring.kafka.consumer.auto-offset-reset=earliest`
- [ ] Start Kafka with `docker-compose up -d kafka` and verify it's running
  ```bash
  docker-compose ps
  docker-compose logs kafka
  ```

---

## Module 15: Kafka Events & Serialization

- [ ] Create `TaskEvent` data class for event payload:
  - Fields: `eventType` (enum: CREATED, UPDATED, DELETED), `taskId`, `taskData`, `timestamp`
- [ ] Create `TaskEventType` enum (CREATED, UPDATED, DELETED)
- [ ] Decide on serialization format:
  - **JSON** (recommended for learning) - configure Jackson
  - OR Avro (requires schema registry)
  - OR Protobuf (requires proto files)
- [ ] Configure JSON serialization in `application.properties`:
  - `spring.kafka.producer.value-serializer=org.springframework.kafka.support.serializer.JsonSerializer`
  - `spring.kafka.consumer.value-deserializer=org.springframework.kafka.support.serializer.JsonDeserializer`
  - `spring.kafka.consumer.properties.spring.json.trusted.packages=*`

---

## Module 16: Kafka Producer

- [ ] Create `KafkaProducerConfig` class with `@Configuration`
  - Configure `ProducerFactory<String, TaskEvent>`
  - Configure `KafkaTemplate<String, TaskEvent>` bean
- [ ] Create `TaskEventProducer` service class with `@Service`
- [ ] Implement `sendTaskCreatedEvent(task: Task)` method
  - Send event to "task-events" topic
  - Use task ID as message key
- [ ] Implement `sendTaskUpdatedEvent(task: Task)` method
- [ ] Implement `sendTaskDeletedEvent(taskId: Long)` method
- [ ] Add logging to producer to see sent events

---

## Module 17: Integrate Kafka with Service Layer

- [ ] Update `TaskService.create()` to send Kafka event after creating task
- [ ] Update `TaskService.update()` to send Kafka event after updating task
- [ ] Update `TaskService.delete()` to send Kafka event after deleting task
- [ ] Add error handling for Kafka send failures (log but don't fail the operation)

---

## Module 18: Kafka Consumer

- [ ] Create `KafkaConsumerConfig` class with `@Configuration`
  - Configure `ConsumerFactory<String, TaskEvent>`
  - Configure `ConcurrentKafkaListenerContainerFactory` bean
- [ ] Create `TaskEventConsumer` class with `@Component`
- [ ] Implement `@KafkaListener` method to consume task events:
  - Listen to "task-events" topic
  - Accept `TaskEvent` parameter
  - Add `@Header(KafkaHeaders.RECEIVED_KEY)` for message key
- [ ] Add logging to consumer to display received events
  - Log event type, task ID, and timestamp
- [ ] Add error handling to consumer with `@KafkaListener(errorHandler = ...)`

---

## Module 19: Kafka Testing

- [ ] Create a task via `POST /api/tasks` and verify event is produced
  - Check consumer logs for CREATED event
- [ ] Update a task via `PUT /api/tasks/{id}` and verify UPDATE event
  - Check consumer logs for UPDATED event
- [ ] Delete a task via `DELETE /api/tasks/{id}` and verify DELETE event
  - Check consumer logs for DELETED event
- [ ] Test Kafka failure scenarios:
  - Stop Kafka and verify application still responds (with logged errors)
  - Restart Kafka and verify events resume

---

## Module 20: Advanced Kafka (Optional)

- [ ] Implement dead letter queue (DLQ) for failed messages
- [ ] Add retry logic for failed event processing
- [ ] Implement event versioning strategy
- [ ] Add Kafka producer metrics and monitoring

---

## Module 21: Documentation

- [ ] Update README with Docker setup instructions
  - How to start services: `docker-compose up -d`
  - How to stop services: `docker-compose down`
- [ ] Create `API.md` with complete API documentation:
  - All endpoints with request/response examples
  - Query parameters
  - Error responses
- [ ] Create `KAFKA.md` documenting:
  - Event structure and types
  - Producer and consumer flow
  - Topic naming and configuration
- [ ] Add architecture diagram (optional, can use Mermaid in markdown)

---

## Module 22: Final Polish

- [ ] Add pagination to `GET /api/tasks` endpoint
- [ ] Add sorting options (by createdAt, title, etc.)
- [ ] Add application logging configuration (logback or log4j2)
- [ ] Add health check endpoint using Spring Boot Actuator
- [ ] Create `docker-compose` service for the Spring Boot app itself
- [ ] Test entire application end-to-end with Docker

---




## Resources

- [Spring Boot Documentation](https://spring.io/projects/spring-boot)
- [Kotlin Documentation](https://kotlinlang.org/docs/home.html)
- [Spring Data JPA](https://spring.io/projects/spring-data-jpa)
- [Spring Kafka](https://spring.io/projects/spring-kafka)
- [Docker Compose Documentation](https://docs.docker.com/compose/)

