<img src="docs/screenshots/home.jpg" width="100%" alt="Los Pollos Hermanos home page: a cartoon bucket of chicken and tacos on a blue and yellow background">

# Los Pollos Hermanos

**A restaurant booking platform with its own sense of humour.** Guests sign up, reserve a table and leave feedback. Staff run the floor from an admin dashboard. It is themed as a Sri Lankan branch of the chicken restaurant from *Breaking Bad*, with prices in rupees.

This was my first web project, built in my first year at SLIIT for Object-Oriented Programming. There is no database and no web framework: just Java, servlets, and data structures I wrote by hand.

`Java 17` `Jakarta Servlets` `JSP + JSTL` `Tomcat 11` `Maven` `Tailwind CSS`

<br>

## A look inside

| | |
|:--:|:--:|
| <img src="docs/screenshots/reserve.jpg" alt="Reservation form"><br>**Reserve** · choose a date, time and party size | <img src="docs/screenshots/tables.jpg" alt="Available tables"><br>**Pick a table** · only tables that fit are offered |
| <img src="docs/screenshots/menu.jpg" alt="Menu with category filters"><br>**Menu** · filter by category, sort by price or name | <img src="docs/screenshots/admin.jpg" alt="Admin dashboard"><br>**Admin** · bookings, tables, menu, users and feedback |

<br>

## What it does

**Guests** can create an account, book a table, change or cancel their own bookings, edit their profile, and post star-rated feedback.

**Admins** can manage every booking, add and edit tables and menu items, manage users, register other admins and moderate feedback.

<br>

## Under the hood

```mermaid
flowchart LR
    B[Browser] --> S[Servlets]
    S --> V[JSP views]
    S --> SV[Services]
    SV --> Q[Circular queue<br>+ merge sort]
    SV --> F[(Text files)]
```

- **A circular queue holds the reservations.** It has a fixed capacity of 100 and wraps around, so slots are reused instead of shifting the whole array.
- **Merge sort keeps them in order.** Bookings are sorted by date and time whenever the list changes.
- **Tables free themselves.** A booking holds its table for two hours. Each booking is saved with its table, so this still works after a restart.
- **The server checks who is asking.** Guests can only change their own bookings, and only admins can change tables.
- **It runs from any folder.** The app finds its data relative to the project, so it can be moved between disks.

| Folder | What lives there |
|:--|:--|
| `src/main/java/com/restaurant/model` | `Reservation`, `Table`, `User`, `Admin`, `MenuItem`, `Feedback` |
| `src/main/java/com/restaurant/service` | Business rules, the queue, sorting and file storage |
| `src/main/java/com/restaurant/servlet` | Routes and access checks |
| `src/main/webapp` | Pages, artwork and fonts |
| `data` | Tables, bookings and the menu |

<br>

## Run it

You need Java 17 or newer. Maven and Tomcat are downloaded on the first run.

```bash
git clone https://github.com/maliyah003/lospolloshermanos.git
cd lospolloshermanos
./mvnw package cargo:run
```

Then open <http://localhost:8080/RestaurantTableReservationPlatform/home>. On a Mac you can double-click `start.command` instead.

An admin account is created on first run. Its details are in [`AdminService.java`](src/main/java/com/restaurant/service/AdminService.java).

<br>

## What I would do differently now

This is a learning project, and I have left it honest. It should not go online as it is.

- Hash passwords. They are stored as plain text.
- Replace the text files with a real database.
- Limit the full bookings list to admins, and feedback edits to their author.
- Let a table take more than one future booking.

<br>

---

Built by **[Malindu Gimhana](https://github.com/maliyah003)** · [Portfolio](https://www.malindugimhana.me) · [LinkedIn](https://www.linkedin.com/in/malindu-gimhana-700302224/)

<sub>A student fan project. Los Pollos Hermanos and Breaking Bad belong to their respective owners, and this project is not affiliated with them.</sub>
