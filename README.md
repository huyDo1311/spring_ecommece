## Spring Commerce (Shoe Store)

#### This project uses _Spring Boot_ for the backend and _Vite + React + TypeScript_ for the frontend

#### [**Link video demo**](https://drive.google.com/file/d/1LP-WuFGD4O4WuUopwMKn15FoPUVIb3aN/view?usp=sharing)

### ERD Digrams

![ERD](./images/erd.png)

**Vist link to erd digram [Here](https://dbdiagram.io/d/66c6f3a7a346f9518cc4a00b)**

### Unit Testing

All essential features have been thoroughly unit tested using _JUnit5, Mockito, AssertJ_ technologies to ensure robust and reliable API functionality :

![unit-test](./images/unit-test.png)

All The Tests Are Passed, For Example:

![pass](./images/test.png)

> You can visit the test folder [here](./backend/springcomereme/src/test/java/dev/huynh/v/springcomereme)

### Software development principles, patterns and practices

- **Separation of Concerns (SoC)** : Use Spring Boot as a REST API backend that handles business logic, while React handles the UI
- **Single Responsibility Principle (SRP)** : Each class or component should have one responsibility or purpose
- **Service Layer Pattern**: Keeps business logic separate from data access and controllers
- **DTO (Data Transfer Object)** Pattern: Use DTOs to encapsulate data between layers to improve security and make the response better for client

- **JWT Authentication**: Use JSON Web Tokens (JWT) with access and refresh token for stateless, token-based authentication between Spring Boot and React.

- **DDD Domain Driven Design** : Improve Communication, Productivity,
  Scalability, Flexibility

Here the **JWT** flow with **spring security**

![JWT FLow](./images/jwt.drawio.png)

2. Code Structure

- Backend

![alt text](./images/backend-structure.png)

**config** - Contains Java classes for application-specific configurations like AuthenticationProvider and Amazon S3 Config

**dao** (Data Access Object) - Includes classes that extend JPARepository responsible for database interactions

**dto** (Data Transfer Object) - Contains classes that are used to transfer data between processes or across the network.

**entity** - Model classes that are typically mapped to database tables.

**enums** - Used for defining enumerations (constants) use for entity

**exception** - This directory is where you define custom exceptions and global exception handling (Controller Advice)

**jwt** - Contains classes for JWT Ultils, JWT Config

**request** - Includes classes that define the data structure of incoming data to the serve

**response** - Defines the data structures for outgoing API responses. These classes shape the data that the server sends back to clients.

**rest** - @RestController which handle HTTP requests.

**security** - security filters for public route, private route with different route

**service** - Service layer classes define business logic. Use for Controller

**specification** - Custom JPA Specification

- Frontend

![alt text](./images/frontend-structure.png)

- **api** : use for config axios
- **component**: define **resuable components** that use in many pages
- **context** : React Context API for global variables accross pages
- **data** : data for navbar, section,...
- **hooks** : custom hooks for avoid repeatative code
- **layout** : different pages inherit layout with default styles
- **lib** : resuable function
- **zod** : zod schema and types for safety form submition

**All Images are stored in Amazon S3, with public URL**

![AWS-S3-bucket](./images/s3-bucket.png)

### Library use :

1. Frontend :

- Shadcn Ui
- Acerternity Ui
- React Tantask Query
- React Tantask Table
- React Hook Form
- Zod
- Frammer motion
- Tailwind CSS
- axios
- React Router Doom

  > You can view more information in [package.json](./frontend/package.json) file

2.  Backend :

- MySQL Driver

- MySQL Connector
- io.jsonwebtoken (for JWT)
- Spring Security
- Spring Data JPA
- AWS SDK S3
- Lombok

  > You can view more information in [pom.xml](./backend/springcomereme/pom.xml) file

### Steps in order to get the application run on a local computer

1. NodeJS and NPM install

   [Install here](https://nodejs.org/en/learn/getting-started/how-to-install-nodejs)

2. Clone the git repostiory :

```
 git clone  https://github.com/Vyzz1/5220024_HuynhKhangVy.git
```

3. Change to branch midterm:

```
  git checkout midterm
```

4. In the frontend folder run :

```
npm install

```

> wait a few minutes until `node_moduldes` folder is completed install

<<<<<<< HEAD
3. In the root folder, run [`docker-compose.yml`](./docker-compose.yml) file :
=======
5. In the root folder, run [`docker-compose.yml`](./docker-compose.yml) file :
>>>>>>> fec9081818f91f33edf1362acc519fd4bef764f3

```
docker compose up -d
```

> This will install mysql run on localhost 3307

6. Run the [`db.sql`](/db.sql) script provided in your db management tools (with `username : vy, password: huynh`)

7. Run spring boot in backend folder (8080)

8. In frontend folder run ReactJS (3500) :

```
npm run dev
```

### Postman Snapshot

- Screenshots ares in folder [postman](./postman/)
- API Postman Document Details : [Visit here](https://www.postman.com/crimson-rocket-902224/public/documentation/uy0a26f/spring-comerece-52200024)

- [<img src="https://run.pstmn.io/button.svg" alt="Run In Postman" style="width: 128px; height: 32px;">](https://app.getpostman.com/run-collection/27592644-4d53b509-02ef-49cc-bd59-333dc4696533?action=collection%2Ffork&source=rip_markdown&collection-url=entityId%3D27592644-4d53b509-02ef-49cc-bd59-333dc4696533%26entityType%3Dcollection%26workspaceId%3Db4621b81-249b-4945-8e25-4256a2dfc736)
