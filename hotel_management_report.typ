#set page(
  paper: "a4",
  margin: (top: 1.7cm, bottom: 1.8cm, left: 1.45cm, right: 1.45cm),
  numbering: "1",
  number-align: center,
)

#set text(font: "Libertinus Serif", size: 9pt)
#set par(justify: true, leading: 0.58em)
#set heading(numbering: "1.")

#show heading.where(level: 1): it => block(above: 0.95em, below: 0.35em)[
  #text(11pt, weight: "bold")[#it.body]
]

#show heading.where(level: 2): it => block(above: 0.7em, below: 0.28em)[
  #text(10pt, weight: "bold")[#it.body]
]

#show heading.where(level: 3): it => block(above: 0.55em, below: 0.2em)[
  #text(9pt, weight: "bold")[#it.body]
]

#let codebox(body) = block(
  inset: 8pt,
  stroke: 0.7pt + rgb("#999999"),
  fill: rgb("#f7f7f7"),
  radius: 2pt,
)[#body]

#let placeholder(title, note, height: 4.8cm) = figure(
  rect(
    width: 100%,
    height: height,
    stroke: 0.8pt + rgb("#777777"),
    fill: rgb("#f4f4f4"),
    inset: 10pt,
    radius: 2pt,
  )[
    #align(center + horizon)[
      #strong[#title]
      #v(0.7em)
      #text(size: 8.5pt)[#note]
    ]
  ],
  caption: [#title],
)

#let smallgap() = v(0.45em)

#align(center)[
  #v(2.5cm)
  #text(18pt, weight: "bold")[
    Hotel Management System:
    A Database-Centric Multi-Platform Laboratory Project
  ]

  #v(0.9cm)
  #text(12pt, style: "italic")[
    IEEE-Style Project Report for Database Management Systems Laboratory
  ]

  #v(1.8cm)
  #text(11pt, weight: "bold")[Project Team]
  #v(0.4cm)

  #table(
    columns: (auto, auto),
    stroke: none,
    inset: 6pt,
    [Name], [Roll Number],
    [Rudra], [24/CS/377],
    [Rudra Pratap Singh], [24/CS/378],
    [Sanyam Jain], [24/CS/399],
  )

  #v(1.8cm)
  #text(10pt)[
    Submitted in partial fulfillment of the requirements for the
    Database Management Systems Laboratory Project
  ]

  #v(2.2cm)
  #text(10pt)[
    Department of Computer Science and Engineering
  ]

  #v(0.2cm)
  #text(10pt)[
    Academic Session 2026
  ]

  #v(3cm)
  #text(9pt)[
    This report documents the analysis, design, implementation, and testing
    of a Hotel Management System centered on relational database concepts,
    implemented through a Python Flask backend, a web-based customer interface,
    and a Kotlin-based Android administrative application.
  ]
]

#pagebreak()

#align(center)[
  #text(15pt, weight: "bold")[
    Hotel Management System:
    A Database-Centric Multi-Platform Laboratory Project
  ]

  #v(0.4em)
  #text(9.5pt)[
    Rudra (24/CS/377), Rudra Pratap Singh (24/CS/378), Sanyam Jain (24/CS/399)
  ]
]

#v(0.8em)

*Abstract*\
The present report describes the complete design and implementation of a Hotel Management System developed as a laboratory project for the subject Database Management Systems. The project has been conceived with a clear academic emphasis on the database layer while also demonstrating the practical integration of a relational backend with multiple client interfaces. At the center of the system lies a structured SQL database that models the principal entities involved in hotel operations, including rooms, guests, bookings, staff, room service requests, and housekeeping requests. The database has been designed using relational principles, normalized to reduce redundancy, and enriched with integrity constraints such as primary keys, foreign keys, uniqueness conditions, domain restrictions, and trigger-based automation. These database features collectively ensure that the system behaves consistently even when accessed from multiple interfaces.

The implementation extends beyond the database into an application stack that demonstrates how DBMS concepts are used in real systems. A Python Flask server acts as the backend layer and exposes a collection of REST-style endpoints for retrieving room data, creating bookings, checking room availability, querying guest history, obtaining staff details, and raising service-related requests. The web interface serves as a customer-facing platform where a user can inspect room categories, select booking dates, and place reservations. In parallel, an Android application developed in Kotlin functions as a mobile administrative client. The Android module supports operational tasks such as room availability inspection, booking management, dashboard-based occupancy analysis, staff lookup, guest enquiry, food ordering, and housekeeping request handling. Both frontends interact with the same backend, and the backend in turn interacts with the same relational database, thereby preserving a single source of truth.

From the DBMS perspective, the project is significant because it does not treat the database as a passive storage layer. Instead, the database actively encodes rules and relationships. For example, booking insertion triggers automatically compute total room billing and update occupancy-related room status. Foreign key dependencies preserve structural consistency among rooms, guests, staff, bookings, room service entries, and housekeeping requests. Aggregate queries support managerial insights such as occupancy summaries and booking sales patterns. The project therefore illustrates not only entity storage but also real transactional behavior, query formulation, data validation, and cross-interface synchronization. The report elaborates the conceptual model, schema design, normalization steps, SQL implementation, backend architecture, frontend interactions, testing process, results, limitations, and future scope. The result is a detailed academic and practical study of how a database-centered information system can be designed for a domain as operationally rich as hotel management.

#v(0.7em)

*Keywords*\
DBMS, Hotel Management System, MySQL, Relational Database, Flask, REST API, Web Application, Android Application, Kotlin, SQL, Normalization, Trigger, Booking System

#v(0.8em)

#columns(2)[

= Introduction

The study of Database Management Systems occupies a central place in computer science because almost every modern software platform relies on persistent, organized, and queryable data. A DBMS provides the mechanisms required to define, store, retrieve, manipulate, secure, and maintain large volumes of structured information. In the absence of a DBMS, data tends to be scattered across flat files, spreadsheets, handwritten registers, or disconnected software modules, which leads to redundancy, inconsistency, low reliability, and operational inefficiency. The importance of DBMS becomes even more evident in application domains where multiple users, departments, and business processes depend on the same continuously changing information.

A hotel is one such domain. The operation of a hotel involves a broad set of activities that appear simple from a guest’s perspective but are highly data-intensive internally. Each room belongs to a category, each booking is associated with a guest and date range, each guest may have multiple stays over time, staff members carry out operational roles, housekeeping tasks must be tracked, and room service requests should be logged and monitored. If this information is not maintained within a coherent database structure, the hotel faces numerous risks: double booking of rooms, incorrect occupancy status, missing customer records, incomplete billing details, and a general inability to make data-driven decisions.

From a pedagogical standpoint, the Hotel Management System is an excellent DBMS project because it contains all the elements required to demonstrate the subject meaningfully. It includes multiple entities with clear relationships, both master data and transactional data, operational constraints, aggregated reports, and a need for coordinated access from multiple software clients. The project therefore provides an opportunity to move beyond textbook table definitions and instead show the practical lifecycle of relational data, beginning from conceptual design and extending to implementation and real usage.

The present project was selected not merely because hotels are common business systems, but because the domain provides an appropriate balance between complexity and clarity. It is complex enough to justify multiple tables, foreign key relationships, and transactional workflows, yet clear enough to be explained in a structured academic report. Moreover, it allows the team to show how one well-designed relational database can support multiple software interfaces. In this project, that principle is realized through a Python Flask backend, a website for customer booking, and an Android application for administrative operations. Both frontends consume the same backend services, and the backend in turn communicates with a single SQL database.

== What Is a Database Management System

A Database Management System is software that allows users and applications to create, define, manipulate, and control access to structured data. It abstracts away low-level storage details and provides a logical interface through which data can be managed in the form of records, relations, keys, indexes, and transactions. The DBMS supports essential operations such as insertion, deletion, updating, searching, joining, filtering, grouping, and integrity enforcement. It is also responsible for concurrency control, recovery, and consistency maintenance in more advanced scenarios.

The transition from manual or file-based storage to a DBMS offers several advantages. First, redundancy is reduced because data is stored in structured tables rather than repeated in multiple documents. Second, consistency improves because updates are performed in one place and constrained by rules. Third, querying becomes significantly more powerful because users can derive new insights using SQL rather than relying only on pre-written forms. Fourth, security and access control can be better organized. Finally, backup and recovery are more systematic in DBMS-driven systems.

In the context of this project, the DBMS is not an add-on utility but the actual foundation of the system. The user interfaces do not maintain separate records of rooms, guests, or bookings. Instead, all information originates from and returns to the database. This makes the DBMS the core academic contribution of the project.

== Importance of DBMS in Real-World Applications

Real-world applications in banking, healthcare, transport, education, retail, travel, e-commerce, and hospitality all depend on structured data. Consider how a reservation system in transport must avoid overbooking seats, or how a banking platform must maintain consistent balances even after thousands of simultaneous transactions. These systems rely on DBMS capabilities such as atomic updates, referential integrity, indexing, query optimization, and transaction isolation.

Hospitality management shares many of these requirements. Room inventory must remain accurate. Booking records should not be duplicated. Customer contact information should be retrievable for follow-up communication. Operational staff should be able to know which rooms require cleaning and which food requests have been raised. Revenue and occupancy summaries should be obtained from the same authoritative data that supports day-to-day transactions. Each of these features is rooted in DBMS concepts.

The hotel domain also highlights the relationship between data design and user experience. A poor schema design leads to poor application behavior. For example, if room availability is not properly modeled through date ranges and occupancy status, then no frontend can provide trustworthy booking results. Likewise, if customer identity is stored inconsistently, then history lookup becomes unreliable. Therefore, a real-world application can only be as reliable as the database layer underlying it.

== Motivation for Choosing the Hotel Management System

The motivation behind selecting the Hotel Management System as a DBMS laboratory project was threefold. First, the domain naturally supports relational modeling. It contains entities like rooms, guests, staff, bookings, and services that can be represented through tables and connected through keys. Second, the domain makes it possible to demonstrate both transactional and analytical database usage. Transactional usage includes booking insertion, service request creation, and guest registration, while analytical usage includes occupancy counting, monthly booking statistics, and service activity monitoring. Third, the domain allows the same database to be accessed through different interfaces, which makes the academic exercise more meaningful.

Another motivating factor was practical relevance. Hotel management is a recognizable real-world problem, and designing a system for it helps bridge classroom learning with industry-style application thinking. By implementing a website and an Android app around the database, the project team was able to show how DBMS concepts power full-stack applications. This also made the project suitable not only for submission but for presentation and viva discussion, because each layer of the stack can be explained in relation to database principles.

== Problem Statement

The core problem addressed by this project is the lack of a centralized, consistent, and database-driven mechanism for handling hotel operations. In a manual or weakly digitized environment, room status can become inaccurate, booking information can be duplicated or lost, guest identity records can be inconsistent, and service operations such as housekeeping or room service may be poorly tracked. Additionally, when different software interfaces maintain their own isolated states, data fragmentation arises and the hotel can no longer rely on a single, correct operational picture.

The project therefore aims to develop a centralized Hotel Management System in which:
- rooms are stored with status and pricing information,
- guests are registered with unique identifiers,
- bookings are recorded with valid date ranges,
- service operations are tracked as structured records,
- staff information is searchable,
- all clients communicate through a common backend,
- the relational database remains the single source of truth.

== Objectives of the Project

The project objectives are both academic and practical. They are listed below in a detailed manner because each objective maps directly to DBMS learning outcomes:

- To design a relational schema for hotel operations using well-defined entities and attributes.
- To establish relationships among entities through primary keys and foreign keys.
- To enforce integrity constraints such as uniqueness, validity of status values, and acceptable date conditions.
- To normalize the schema so that redundancy is minimized and update anomalies are reduced.
- To implement SQL schema definition statements and sample transactional operations.
- To build a Python Flask backend that acts as the application layer between frontends and the database.
- To expose API endpoints for booking, room lookup, availability checking, guest history, staff search, and service requests.
- To develop a web-based customer interface for hotel reservations.
- To develop a Kotlin-based Android administrative client for mobile hotel operations.
- To demonstrate synchronized cross-platform behavior driven by the same relational database.
- To test the system through representative scenarios and validate that database rules are reflected correctly in application behavior.

= Literature Survey

The literature survey for a Hotel Management System in the DBMS context begins with the observation that hospitality operations have historically been performed through a mixture of paper-based registers, telephonic coordination, spreadsheets, and later desktop software systems. Manual systems typically rely on separate ledgers for room occupancy, customer entries, and staff tasks. While such methods may be feasible for very small establishments, they become increasingly error-prone as the number of rooms, customers, and services increases. The lack of shared real-time visibility leads to operational confusion.

In manual hotel administration, room details are often maintained on charts or notebooks. Reservation requests may be accepted through telephone calls and entered later into a register. If a cancellation is not updated immediately, the room may remain blocked unnecessarily. Conversely, if a room has already been booked and the register is not checked carefully, the same room may be promised to another guest. This situation is not merely inconvenient; it damages trust, creates financial loss, and complicates customer management.

Traditional semi-digital systems improved some aspects by moving records into spreadsheets or single-computer applications. However, such systems often suffer from structural limitations. Data redundancy remains high because guest details may be repeated in every booking row without normalization. Referential consistency is difficult to enforce. Staff and service data may exist in separate files. Reporting is fragile because each report must be assembled manually or by custom spreadsheet formulas. Most importantly, these systems lack a clearly defined backend that can serve multiple interfaces simultaneously.

Modern digital systems introduce a stronger separation of concerns. The database stores structured information, the server handles business logic, and client applications present the information to different users. This architectural separation improves maintainability and ensures that every client sees a consistent view of the same data. It also enables role-specific workflows, such as customer reservation on the web and administrative monitoring on mobile devices.

== Existing Systems

Existing hotel management systems in practice can be broadly classified into three categories:
- manual systems,
- local desktop systems,
- centralized digital management platforms.

Manual systems are the least scalable. They require significant human effort, make search difficult, and offer no automated consistency checks. Local desktop systems improve storage and retrieval but often remain isolated to one machine or one branch. Centralized digital management platforms offer the highest degree of coordination because they allow shared access to the same data from multiple endpoints and often incorporate server-side validation.

Enterprise hotel software products available in the market may include room inventory management, payment integration, employee scheduling, audit logging, analytics, loyalty programs, and online booking support. However, they are typically broader than required for a DBMS laboratory project. The goal of this project was not to recreate a full commercial hospitality suite, but to implement the most academically relevant subset using sound relational design.

== Limitations of Manual Systems

Manual systems exhibit several major limitations:
- high probability of human error,
- repeated data entry,
- poor searchability,
- no real-time update propagation,
- difficult reporting,
- weak accountability for service requests,
- low reliability when multiple staff members handle the same information.

If a guest asks whether a room is available for specific dates, manual systems require a person to inspect records carefully and infer overlap conditions mentally. If the guest later wants to check booking history, previous entries may have to be searched physically. If management wants a quick view of occupied rooms or monthly booking statistics, the computation must be performed manually or outside the primary record-keeping process. Such operations are inefficient and unsuitable for structured information management.

== Comparison with Digital Systems

Digital systems solve the above limitations by centralizing and structuring information. Rooms can be retrieved using SQL queries. Availability can be determined through date-overlap logic. Guest history can be derived from joins. Monthly sales can be computed using aggregate functions. Service records can be timestamped and filtered by date. Staff information can be normalized and queried independently. Once such data is placed under a DBMS-backed architecture, multiple interfaces can use it without duplicating storage.

However, digital systems only work well when the database is designed thoughtfully. A poor design can still lead to duplication, invalid references, inconsistent statuses, and weak maintainability. Therefore, the central lesson from the literature survey is that digitization alone is not sufficient. The real value comes from disciplined data modeling, integrity enforcement, and clean separation between database, backend, and client layers.

== Relevance of the Present Project

The present project adopts the digital system approach while keeping the database at the center. It is academically well-positioned because it demonstrates:
- conceptual schema design,
- relationship modeling,
- SQL implementation,
- API-backed data access,
- multi-client synchronization,
- practical transaction flow.

Therefore, the project sits between simplistic classroom-only schema design and overly large commercial hospitality platforms. It is compact enough to understand end-to-end, yet rich enough to demonstrate the major principles of a DBMS course.

= System Overview

The Hotel Management System implemented in this project follows a layered architecture in which the database layer provides persistent storage, the backend layer exposes functionality through REST-style routes, and the web and Android frontends present specialized interfaces for distinct user groups. The architectural goal is to ensure that all meaningful system state resides in the database and that every software component interacts with that state in a controlled and consistent way.

The system can be conceptually described through four major components:
- the relational SQL database,
- the Python Flask backend server,
- the customer-facing web application,
- the Kotlin-based Android administrative application.

The database contains all persistent hotel information. It stores room inventory, guest registration data, booking records, staff details, room service requests, and housekeeping requests. The backend server communicates directly with this database and acts as the central mediator for all application operations. The website uses the backend to display room information and accept reservations. The Android app also uses the backend, but its role is administrative rather than customer-facing.

== High-Level Architecture

At a high level, the system follows the pattern below:
- User interacts with website or Android app.
- Frontend sends structured request to Flask backend.
- Flask backend validates request and executes SQL operation.
- MySQL database returns query results or commits changes.
- Backend sends response to frontend.
- Frontend updates its interface.

This approach produces a single logical data pipeline. The website is not permitted to define its own room availability rules independent of the backend. Similarly, the Android app does not directly write arbitrary data to the database without going through server-side routes. This centralization simplifies debugging, improves consistency, and makes the project easier to explain from a DBMS perspective.

#placeholder(
  "PLACEHOLDER: SYSTEM ARCHITECTURE IMAGE",
  "Insert a system architecture diagram showing the website, Android app, Flask server, and SQL database with request-response arrows.",
  height: 5.6cm,
)

== Component 1: Database Layer

The database layer is the most important component because it is the authoritative source of information. Every room, guest, booking, service request, and staff profile is stored here. The database enforces identity through primary keys, structural relationships through foreign keys, and validity through constraints and triggers. Because the project is for a DBMS subject, this layer is intentionally rich and is discussed in great depth in later sections.

== Component 2: Backend Layer

The backend layer is implemented in Python using Flask. It is responsible for:
- serving selected HTML pages,
- exposing JSON endpoints,
- receiving request payloads,
- validating input values,
- executing SQL queries,
- normalizing database values for JSON transmission,
- generating success and error responses.

From a DBMS learning perspective, the backend is important because it demonstrates how application logic should consume the database responsibly. It does not replace the database, but it coordinates access to it.

== Component 3: Web Frontend

The web interface is designed primarily for customer-side room browsing and booking. The website allows users to:
- inspect room categories,
- choose booking dates,
- check availability,
- submit guest details,
- confirm a reservation.

The frontend does not calculate booking bills or permanently decide room status on its own. Instead, it uses backend APIs and reflects the results it receives. This design keeps business rules centralized.

== Component 4: Android Frontend

The Android app is designed as an administrative and operational client. It gives hotel staff a mobile interface for:
- viewing occupancy and sales data,
- checking room availability,
- completing bookings,
- searching guest history,
- searching staff data,
- requesting housekeeping,
- ordering room service.

The Android app is therefore not a separate database application. It is another client of the same database-centered system.

== Why a Shared Backend Matters

A shared backend is significant because it ensures that both frontends interpret business data in the same manner. For example:
- if a booking is created on the website, the Android app should see it,
- if a housekeeping request is raised from Android, the website dashboard should reflect it,
- if room status changes in the database, both interfaces should observe it through queries.

This principle is especially valuable in DBMS education because it illustrates the importance of centralized state management and controlled data access.

= Database Design

The database design is the heart of the entire project. Since the project belongs to the Database Management Systems laboratory course, the greatest emphasis must be placed on understanding how the schema was modeled, why each table exists, how the entities relate to one another, and how integrity is protected. A successful hotel application is not simply a collection of interfaces; it is a carefully structured relational system whose correctness depends on the database design.

The database chosen for the project is relational and SQL-based. The schema corresponds to the operational requirements of a hotel environment. It includes rooms, guests, staff, bookings, room service requests, and housekeeping requests. Although some hotel systems also include modules such as payments, inventory, suppliers, or payroll, the present project deliberately focuses on the most essential entities required to demonstrate strong DBMS concepts without overextending the laboratory scope. Payment modeling is discussed where academically relevant, but the implemented project centers on the entities actually used by the running application stack.

== Conceptual Data Model

At the conceptual level, the hotel operates around a simple but powerful idea: guests occupy rooms during certain date ranges, staff perform service roles, and the hotel must track both operational and transactional events. This leads naturally to a set of core entities.

The central entity is the room, because rooms represent the inventory of the hotel. A room can be of a certain type such as Standard or Deluxe, and it has a base price and a status. The guest is another fundamental entity, because every booking is associated with a guest identity. The booking itself is a transaction that links a guest with a room over a time interval. Staff records support service and management operations. Finally, room service and housekeeping entities record service-oriented activities attached to rooms.

Because these are separate conceptual objects, they should also be separate tables. Combining them into one table would create extreme redundancy, poor query structure, and serious update anomalies.

== ER Model Explanation

An Entity-Relationship model is useful for visualizing the data before converting it into table structures. In the present system, the ER model includes the following entities:
- Rooms
- Guests
- Staff
- Bookings
- Room Service
- Housekeeping

The relationships among these entities can be described as follows:
- One guest can make many bookings.
- One room can be booked many times across different dates.
- One room can have many room service orders.
- One room can have many housekeeping requests.
- One staff member can be assigned to many housekeeping requests.
- One booking belongs to exactly one guest and one room.

This relationship structure produces a well-defined relational graph. The schema avoids many-to-many ambiguity by resolving each relationship through suitable foreign keys.

#placeholder(
  "PLACEHOLDER: ER DIAGRAM IMAGE",
  "Insert the ER diagram of the hotel management database here. Show attributes, PK/FK markers, and relationship cardinalities.",
  height: 6.2cm,
)

== Entity and Attribute Details

=== Rooms Entity

The `rooms` relation represents the physical room inventory of the hotel. Each room has a unique room number, a floor, a room type, a base price, and a current status. These attributes were selected because they are both operationally necessary and logically stable.

The `room_no` attribute serves as the primary key. It uniquely identifies each room and is more meaningful than an arbitrary numeric ID in this specific domain because room numbers are already human-recognizable identifiers. The `floor` attribute allows room arrangement and filtering by physical location. The `room_type` attribute represents category-level grouping such as Standard or Deluxe. The `base_price` attribute captures the default nightly tariff and is used by billing logic. The `current_status` attribute indicates whether the room is available, occupied, or under maintenance.

The presence of `current_status` enables quick operational summary queries. However, status alone is not enough to determine date-specific availability because a room may be generally available but already reserved during a future date range. Therefore, the final system uses both room status and booking overlap logic where appropriate.

=== Guests Entity

The `guests` relation stores identity and contact details for hotel customers. Each guest receives an auto-incremented `guest_id`, which serves as the primary key. Additional fields include first name, last name, phone number, identification proof number, and registration timestamp.

This design is particularly important for database normalization. Instead of repeating guest details in every booking record, the schema stores guest information once and links bookings to guests through `guest_id`. This reduces redundancy and makes history retrieval easier.

The phone number is marked unique because in the operational logic of the system it acts as the primary lookup attribute when deciding whether a guest is already known. The ID proof number is also unique, which aligns with the assumption that every guest should correspond to a distinct identity document entry.

=== Staff Entity

The `staff` relation models hotel personnel. It includes staff identifier, first name, last name, role, phone number, and salary. Even though staff usage in the current implementation is lighter than booking usage, the staff entity is valuable from a DBMS perspective because it demonstrates the separation between customer-side and employee-side data.

A unique `staff_id` acts as the primary key. The role attribute captures designations such as manager, receptionist, or housekeeping personnel. The phone number is unique to avoid duplication. The salary field is stored because it belongs naturally to staff master data, although salary processing is not deeply explored in the client interfaces.

=== Bookings Entity

The `bookings` table is the most important transactional relation in the system. A booking links a guest with a room over a date interval and stores associated metadata such as booking timestamp and total room bill. Its attributes include `booking_id`, `guest_id`, `room_no`, `check_in`, `check_out`, `booking_date`, and `total_room_bill`.

The `booking_id` is an auto-incremented primary key. `guest_id` is a foreign key referencing the `guests` table. `room_no` is a foreign key referencing the `rooms` table. The `check_in` and `check_out` dates define the reservation period. `booking_date` captures when the reservation was entered into the system. The `total_room_bill` is computed through a trigger using base price and number of nights.

This table supports a large number of queries:
- current bookings,
- previous stays for a guest,
- revenue summaries,
- room conflict checks,
- booking history by date.

Because bookings are time-dependent transactions, they form the dynamic core of hotel operations.

=== Room Service Entity

The `room_service` table stores food orders linked to room numbers. It includes `order_id`, `room_no`, `item_name`, `price`, and `order_time`. This entity demonstrates that not all hotel operations need to be represented as booking attributes. Food orders are service events, so they belong in a separate transactional relation.

The price field records the amount associated with the ordered item. The `order_time` field allows chronological tracking. This makes the table useful both operationally and analytically.

=== Housekeeping Entity

The `housekeeping` table stores service requests related to cleaning or maintenance preparation. It includes `request_id`, `room_no`, `assigned_to`, `request_time`, and `status`. Here, `assigned_to` references the `staff` table, which shows a relationship between service events and employees.

The status field is constrained to a limited domain, specifically `Pending` and `Completed`, which ensures data consistency and avoids arbitrary text values.

== Relationship Analysis

A central responsibility in database design is not merely to define entities, but to understand how they relate.

=== Guest to Booking

The relationship between guest and booking is one-to-many. One guest may have multiple bookings over time, but each booking belongs to one guest. This relationship is implemented by placing `guest_id` as a foreign key in the bookings table.

=== Room to Booking

The relationship between room and booking is also one-to-many over time. One room can appear in many booking records, but each booking references one room. This is represented through `room_no` as a foreign key in `bookings`. Because bookings are date-dependent, multiple booking rows may exist for the same room so long as the requested date ranges do not overlap in practice.

=== Room to Room Service

One room can receive many room service orders. Each order belongs to one room. Hence the relationship is one-to-many from room to room service.

=== Room to Housekeeping

One room can also generate many housekeeping requests. Each request is associated with one room.

=== Staff to Housekeeping

A housekeeping staff member can be assigned to many housekeeping requests. Therefore, staff to housekeeping is another one-to-many relationship.

== Cardinality

Cardinality describes the numerical nature of relationships:
- Guest : Booking = 1 : N
- Room : Booking = 1 : N
- Room : Room_Service = 1 : N
- Room : Housekeeping = 1 : N
- Staff : Housekeeping = 1 : N

These cardinalities are critical because they determine where foreign keys belong. The schema consistently places foreign keys on the many-side of each relationship, which is standard relational practice.

== Primary Keys and Foreign Keys

Primary keys guarantee entity identity:
- `rooms.room_no`
- `guests.guest_id`
- `staff.staff_id`
- `bookings.booking_id`
- `room_service.order_id`
- `housekeeping.request_id`

Foreign keys guarantee referential consistency:
- `bookings.guest_id -> guests.guest_id`
- `bookings.room_no -> rooms.room_no`
- `room_service.room_no -> rooms.room_no`
- `housekeeping.room_no -> rooms.room_no`
- `housekeeping.assigned_to -> staff.staff_id`

These key structures prevent disconnected rows from entering the system. A booking cannot reference a non-existent guest or room. A housekeeping request cannot reference a non-existent room or assigned staff record. Such rules are essential in any serious DBMS design.

== Constraints

The schema includes multiple integrity constraints.

=== NOT NULL Constraints

Important fields such as room type, base price, guest names, guest phone number, room booking dates, staff role, and staff salary are marked non-null. This ensures that incomplete records are not silently inserted into the database.

=== UNIQUE Constraints

Guest phone number and ID proof number are unique. Staff phone number is also unique. These constraints reduce duplication and improve lookup reliability.

=== CHECK Constraints

Two major kinds of check constraints are used:
- room status must be one of `Available`, `Occupied`, or `Maintenance`,
- housekeeping status must be one of `Pending` or `Completed`,
- booking checkout date must not be earlier than check-in date.

These constraints encode domain logic directly into the database. This is a strong example of database-side rule enforcement.

== Trigger Design

The system includes trigger-based logic, which is academically significant because it shows that the database is capable of active business rule enforcement.

=== Trigger 1: Calculate Total Bill

Before a booking row is inserted, the trigger retrieves the base room price from the `rooms` table, calculates the number of nights from `check_in` and `check_out`, ensures a minimum of one night, and stores the resulting amount in `total_room_bill`.

This design avoids client-side duplication of billing logic. Whether the booking originates from the website or Android app, the bill is always computed consistently.

=== Trigger 2: Update Occupancy Status

After a booking row is inserted, the trigger updates the corresponding room status to `Occupied`. This demonstrates how events in one table can automatically influence state in another. Such trigger logic is frequently discussed in DBMS courses because it shows how derived operational rules can be implemented close to the data.

== Normalization

Normalization is the process of organizing relational data to reduce redundancy and eliminate undesirable update behavior. The schema in this project has been designed with normalization in mind.

=== First Normal Form (1NF)

A table is in First Normal Form if:
- each attribute contains atomic values,
- there are no repeating groups,
- each row is uniquely identifiable.

The project satisfies 1NF because all attributes are atomic. For example, phone numbers are stored as single values, room types are single textual attributes, and booking dates are single date values. There are no multi-valued columns or nested record groups.

=== Second Normal Form (2NF)

A relation is in Second Normal Form if it is in 1NF and every non-key attribute is fully dependent on the entire primary key. In the current schema, most relations have simple primary keys rather than composite ones, so 2NF is naturally satisfied. For example, in the bookings table, attributes such as check-in, check-out, and total bill depend on the full booking identity represented by `booking_id`.

If the schema had attempted to combine multiple entities into one composite-key-heavy table, partial dependencies might have arisen. By separating entities clearly, the project avoids that problem.

=== Third Normal Form (3NF)

A relation is in Third Normal Form if it is in 2NF and has no transitive dependency among non-key attributes. The schema largely satisfies 3NF because:
- guest data is stored in the guests table rather than repeated in bookings,
- staff data is stored in the staff table rather than embedded in housekeeping,
- room details are stored in rooms rather than copied into bookings or services.

This is precisely why separate tables exist. If guest name and phone number were stored repeatedly in every booking row, update anomalies would arise. If room prices were duplicated into separate service tables without control, consistency problems would occur. The current design avoids these issues to a significant extent.

== Why the Database Section Is the Most Important

The project interfaces are useful, but they remain clients of the database. The database determines:
- what entities exist,
- how those entities relate,
- what values are allowed,
- how booking conflicts are checked,
- how bills are computed,
- how integrity is preserved.

For this reason, the database design section justifiably occupies the largest and deepest part of the report. A DBMS laboratory project must be assessed primarily on how well it models and governs data, not merely on the visual design of its interfaces.

== SQL Schema Listing

The following SQL schema represents the implemented relational design in detail.

#codebox[
```sql
DROP DATABASE IF EXISTS hotel_management_db;
CREATE DATABASE hotel_management_db;
USE hotel_management_db;

CREATE TABLE rooms (
    room_no VARCHAR(10) PRIMARY KEY,
    floor INT NOT NULL,
    room_type VARCHAR(50) NOT NULL,
    base_price DECIMAL(10,2) NOT NULL,
    current_status VARCHAR(20) DEFAULT 'Available',
    CHECK (current_status IN ('Available', 'Occupied', 'Maintenance'))
);

CREATE TABLE guests (
    guest_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    phone VARCHAR(15) UNIQUE NOT NULL,
    id_proof_number VARCHAR(50) UNIQUE NOT NULL,
    registered_on DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE staff (
    staff_id VARCHAR(20) PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    role VARCHAR(50) NOT NULL,
    phone VARCHAR(15) UNIQUE NOT NULL,
    salary DECIMAL(10,2) NOT NULL
);

CREATE TABLE bookings (
    booking_id INT AUTO_INCREMENT PRIMARY KEY,
    guest_id INT,
    room_no VARCHAR(10),
    check_in DATE NOT NULL,
    check_out DATE NOT NULL,
    booking_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    total_room_bill DECIMAL(10,2),
    FOREIGN KEY (guest_id) REFERENCES guests(guest_id),
    FOREIGN KEY (room_no) REFERENCES rooms(room_no),
    CHECK (check_out >= check_in)
);

CREATE TABLE room_service (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    room_no VARCHAR(10),
    item_name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    order_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (room_no) REFERENCES rooms(room_no)
);

CREATE TABLE housekeeping (
    request_id INT AUTO_INCREMENT PRIMARY KEY,
    room_no VARCHAR(10),
    assigned_to VARCHAR(20),
    request_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) DEFAULT 'Pending',
    FOREIGN KEY (room_no) REFERENCES rooms(room_no),
    FOREIGN KEY (assigned_to) REFERENCES staff(staff_id),
    CHECK (status IN ('Pending', 'Completed'))
);
```
]

== Trigger SQL Listing

#codebox[
```sql
DELIMITER $$

CREATE TRIGGER Calculate_Total_Bill
BEFORE INSERT ON bookings
FOR EACH ROW
BEGIN
    DECLARE price DECIMAL(10,2);
    DECLARE nights INT;

    SELECT base_price INTO price
    FROM rooms
    WHERE room_no = NEW.room_no;

    SET nights = DATEDIFF(NEW.check_out, NEW.check_in);
    IF nights <= 0 THEN
        SET nights = 1;
    END IF;

    SET NEW.total_room_bill = price * nights;
END$$

CREATE TRIGGER After_Booking_Insert
AFTER INSERT ON bookings
FOR EACH ROW
BEGIN
    UPDATE rooms
    SET current_status = 'Occupied'
    WHERE room_no = NEW.room_no;
END$$

DELIMITER ;
```
]

== Example Mock Data

#codebox[
```sql
INSERT INTO rooms VALUES
('101',1,'Standard',2000,'Available'),
('102',1,'Standard',2000,'Available'),
('103',1,'Deluxe',3000,'Available'),
('104',1,'Deluxe',3000,'Available'),
('201',2,'Standard',2200,'Available'),
('202',2,'Standard',2200,'Available'),
('203',2,'Deluxe',3200,'Available'),
('204',2,'Deluxe',3200,'Available'),
('301',3,'Standard',2500,'Available'),
('302',3,'Standard',2500,'Available'),
('303',3,'Deluxe',3500,'Available'),
('304',3,'Deluxe',3500,'Available'),
('401',4,'Standard',2800,'Available'),
('402',4,'Standard',2800,'Available'),
('403',4,'Deluxe',4000,'Available'),
('404',4,'Deluxe',4000,'Available');

INSERT INTO staff VALUES
('EMP-01','Ravi','Sharma','Manager','9876543210',50000),
('EMP-02','Amit','Kumar','Housekeeping','9876543211',20000),
('EMP-03','Neha','Singh','Housekeeping','9876543212',21000),
('EMP-04','Suresh','Yadav','Receptionist','9876543213',25000);

INSERT INTO guests (first_name,last_name,phone,id_proof_number) VALUES
('Rudra','Singh','9991112222','AADHAAR123'),
('Saksham','Chhabra','9991113333','AADHAAR456'),
('Sanyam','Jain','9991114444','AADHAAR789');

INSERT INTO bookings (guest_id,room_no,check_in,check_out) VALUES
(1,'101','2026-04-10','2026-04-12'),
(2,'203','2026-04-11','2026-04-11'),
(3,'304','2026-04-12','2026-04-15');

INSERT INTO room_service (room_no,item_name,price) VALUES
('101','Paneer Butter Masala',350),
('203','Chicken Biryani',450);

INSERT INTO housekeeping (room_no,assigned_to,status) VALUES
('101','EMP-02','Pending'),
('203','EMP-03','Completed');
```
]

= Schema Implementation

Schema implementation is the stage at which conceptual design becomes executable database structure. It includes Data Definition Language statements for creating relations, constraints, and triggers, as well as Data Manipulation Language operations for inserting, updating, deleting, and querying records. In a DBMS project, this section is important because it shows that the proposed design is not merely theoretical; it is fully realizable in SQL.

== DDL Implementation

The DDL part of the implementation defines all tables and their structural rules. Each `CREATE TABLE` statement includes data types, keys, and constraints. This ensures that the database itself can reject malformed or inconsistent records before they affect application logic.

A major strength of the implementation is that structural correctness is enforced close to the data. For example:
- status columns are limited to known values,
- uniqueness constraints prevent duplicate identity entries,
- primary keys protect entity identity,
- foreign keys protect relational consistency.

The DDL layer therefore acts as the first line of quality assurance.

== DML Implementation

The DML layer covers insertion, update, deletion, and querying operations. These operations are executed both during initialization and at runtime through backend endpoints.

=== Insert Queries

Insertion is used for:
- adding new guest records,
- creating bookings,
- placing room service orders,
- raising housekeeping requests.

The project intentionally performs some inserts from the backend only after checking prerequisites. For example, when a booking request arrives, the backend first searches for the guest by phone number. If the guest already exists, the system reuses the guest record. Otherwise, it inserts a new guest row. Then the booking is inserted.

=== Update Queries

Update queries are used primarily for state transitions. The trigger updating room status after a booking insert is one example. In future extensions, housekeeping status updates and checkout-related room release operations can also be implemented as updates.

Example update query:
#codebox[
```sql
UPDATE housekeeping
SET status = 'Completed'
WHERE request_id = 1;
```
]

This kind of query reflects how operational tasks progress over time.

=== Delete Queries

Deletion is more sensitive because removing records from a database can affect referential dependencies. For example, directly deleting a guest who has existing bookings would violate referential logic. Therefore, deletion operations should be designed carefully. In a production system, cancellation is often better represented through status fields rather than hard deletion. Still, for demonstration, deletion can be used for removing service records or test data where relationships permit it.

Example deletion:
#codebox[
```sql
DELETE FROM room_service
WHERE order_id = 5;
```
]

=== Selection and Querying

The value of a relational database emerges strongly through querying. Examples used in the project include:
- listing all rooms,
- finding recent bookings,
- calculating monthly revenue,
- retrieving guest booking history,
- retrieving pending housekeeping requests.

Example query for room inventory:
#codebox[
```sql
SELECT room_no, floor, room_type, base_price, current_status
FROM rooms
ORDER BY floor, room_no;
```
]

Example query for monthly booking statistics:
#codebox[
```sql
SELECT
    DATE_FORMAT(booking_date, '%Y-%m') AS month,
    COUNT(*) AS total_bookings,
    COALESCE(SUM(total_room_bill), 0) AS total_revenue
FROM bookings
GROUP BY month
ORDER BY month;
```
]

Example query for guest history:
#codebox[
```sql
SELECT
    b.room_no,
    b.check_in,
    b.check_out,
    b.booking_date,
    b.total_room_bill
FROM bookings b
JOIN guests g ON b.guest_id = g.guest_id
WHERE g.phone = '9991112222'
ORDER BY b.booking_date DESC;
```
]

== Availability Query Logic

One of the most significant SQL patterns in the project is room availability checking. Availability is not merely determined by room status. It also depends on whether existing bookings overlap with the requested time interval. The overlap logic is expressed through the negation of non-overlap:

#codebox[
```sql
SELECT DISTINCT room_no
FROM bookings
WHERE NOT (check_out <= '2026-04-18' OR check_in >= '2026-04-20');
```
]

This query returns rooms that are already blocked during the requested date range. The frontend then compares these with the full room set to determine available choices. From a DBMS standpoint, this is a strong example of logic that depends directly on relational query formulation.

== Example Data Evolution

To illustrate how the database changes over time, consider the following sequence:
- A room initially exists in the `rooms` table with status `Available`.
- A guest submits booking details.
- If the guest is new, a row is inserted into `guests`.
- A booking row is inserted into `bookings`.
- The bill is computed by trigger.
- The room status becomes `Occupied` by trigger.
- The booking appears in recent booking queries and affects dashboard summaries.

This demonstrates a complete data evolution path from master data to transaction data to aggregate reports.

== Optional Payments Discussion

Although the running project does not implement a dedicated `payments` table, a payment entity is relevant in hotel systems and can be modeled easily. A normalized payment table might include:
- `payment_id`
- `booking_id`
- `payment_mode`
- `amount`
- `payment_status`
- `payment_time`

Such a table would reference bookings and preserve billing settlement history separately from reservation creation. In a future extension, it would enrich the DBMS design further.

= Backend Design (Python Flask)

The backend is implemented using Python Flask. The backend serves as the middle layer between the relational database and the client interfaces. It is responsible for accepting requests, validating inputs, executing SQL operations, formatting database responses, and returning either HTML or JSON depending on the route.

The backend is especially important in multi-client systems because it prevents the frontends from interacting with the database directly. This promotes consistency and keeps business logic in one place.

== Flask Server Architecture

The backend architecture is centered around a single Flask application defined in the server file. The server:
- initializes the Flask app,
- creates database connections,
- defines helper functions for data access,
- defines HTML-rendering routes,
- defines API endpoints,
- handles error responses.

A small wrapper file launches the same application on a fixed host and port. This keeps deployment simple while preserving separation between application logic and runner entry point.

== Database Connection Strategy

The backend uses a MySQL connector to establish a connection to the SQL database. The configuration includes host, username, password, and database name. A helper function is used to create the connection whenever a route needs database access.

The use of connection helpers and cursor helpers is good design practice because it avoids repetitive boilerplate in every route. It also makes future refactoring easier.

Pseudo-code for connection handling:
#codebox[
```text
function get_db_connection():
    connect to MySQL using configured host, user, password, database
    return connection
```
]

Pseudo-code for reusable query helpers:
#codebox[
```text
function fetch_all(query, params):
    open connection
    create dictionary cursor
    execute query with parameters
    fetch all rows
    normalize decimal and date values
    close cursor and connection
    return rows
```
]

== HTML Page Routes

The backend serves several HTML routes:
- `/` for the overview dashboard,
- `/dashboard` for bookings and services,
- `/rooms` for room inventory,
- `/booking` for customer booking.

These routes render Jinja templates and allow the website to load server-generated page shells. Once the page is loaded, JavaScript uses API routes for dynamic updates.

== API Endpoint Overview

The Flask backend exposes the following key endpoints:

- `GET /api/dashboard/occupancy`
- `GET /api/dashboard/sales`
- `GET /api/dashboard/overview`
- `GET /api/rooms`
- `GET /api/bookings/recent`
- `GET /api/services/recent`
- `GET /api/staff/<staff_id>`
- `POST /api/rooms/availability`
- `POST /api/bookings/create`
- `POST /api/guests/history`
- `POST /api/services/food`
- `POST /api/services/cleaning`

Since the problem statement requested a generic API-oriented explanation in terms such as `GET /rooms`, `POST /book`, `PUT /update`, and `DELETE /cancel`, the present backend can be interpreted similarly even though the actual implemented endpoint names are more explicit and domain-specific. For academic clarity, the report explains both the actual implemented routes and the general REST semantics they correspond to.

== Endpoint 1: Get Rooms

Actual implemented route:
- `GET /api/rooms`

General conceptual equivalent:
- `GET /rooms`

Purpose:
- retrieve room inventory,
- include pricing and status,
- support both web and Android display.

Typical response:
#codebox[
```json
{
  "status": "success",
  "data": [
    {
      "room_no": "101",
      "floor": 1,
      "room_type": "Standard",
      "base_price": 2000.0,
      "current_status": "Available",
      "status_class": "available"
    }
  ]
}
```
]

Pseudo-code:
#codebox[
```text
on GET /api/rooms:
    query rooms table ordered by floor and room number
    attach derived CSS-style status class
    return response as JSON
```
]

== Endpoint 2: Create Booking

Actual implemented route:
- `POST /api/bookings/create`

General conceptual equivalent:
- `POST /book`

Purpose:
- receive room number, guest details, and date range,
- ensure required fields are present,
- reuse guest record if phone exists,
- create guest if necessary,
- insert booking row,
- trigger billing and occupancy updates,
- return booking ID.

Example request:
#codebox[
```json
{
  "room_no": "201",
  "guest_name": "Aman Verma",
  "guest_phone": "9998887776",
  "check_in": "2026-04-18",
  "check_out": "2026-04-20"
}
```
]

Example response:
#codebox[
```json
{
  "status": "success",
  "message": "Booking confirmed",
  "booking_id": 27
}
```
]

Pseudo-code:
#codebox[
```text
on POST /api/bookings/create:
    parse JSON request
    validate required fields
    split full name into first and last parts
    search guest by phone
    if guest does not exist:
        insert guest
        get new guest_id
    else:
        use existing guest_id
    insert booking row
    commit transaction
    return success with booking_id
```
]

== Endpoint 3: Update-Style Operations

The running backend does not include a generic `PUT /update` route, but update behavior exists conceptually through state transitions and can be added cleanly. Examples include:
- updating housekeeping request status,
- updating room status to maintenance,
- updating guest details,
- updating booking dates before confirmation deadlines.

Illustrative REST-style design:
#codebox[
```json
PUT /api/housekeeping/1

{
  "status": "Completed"
}
```
]

Illustrative SQL:
#codebox[
```sql
UPDATE housekeeping
SET status = 'Completed'
WHERE request_id = 1;
```
]

This demonstrates how the backend can be extended while preserving relational integrity.

== Endpoint 4: Delete-Style Operations

The current system does not expose a hard delete route for bookings because cancellation workflows should be modeled carefully. However, the conceptual equivalent of `DELETE /cancel` could be implemented in one of two ways:
- hard deletion of a booking row,
- soft cancellation via a status field in an extended schema.

Illustrative conceptual API:
#codebox[
```json
DELETE /api/bookings/27
```
]

Illustrative safer alternative:
#codebox[
```sql
ALTER TABLE bookings ADD booking_status VARCHAR(20) DEFAULT 'Confirmed';
UPDATE bookings
SET booking_status = 'Cancelled'
WHERE booking_id = 27;
```
]

In a laboratory setting, discussing both approaches is valuable because it shows awareness of real-world database design tradeoffs.

== Availability Endpoint

The route `POST /api/rooms/availability` is one of the most important in the system. It accepts a date range and returns blocked rooms based on overlap checks. This route supports:
- website room search,
- Android room booking preparation,
- operational room planning.

Example request:
#codebox[
```json
{
  "check_in": "2026-04-18",
  "check_out": "2026-04-20"
}
```
]

Example response:
#codebox[
```json
{
  "status": "success",
  "data": [
    { "room_no": "101" },
    { "room_no": "203" }
  ]
}
```
]

== Guest History Endpoint

This endpoint demonstrates relational querying across tables.

Request:
#codebox[
```json
{
  "guest_name": "Rudra Singh",
  "guest_phone": "9991112222"
}
```
]

Response:
#codebox[
```json
{
  "status": "success",
  "data": [
    {
      "room_no": "101",
      "check_in": "2026-04-10",
      "check_out": "2026-04-12",
      "booking_date": "2026-04-16T09:22:11",
      "total_room_bill": 4000.0
    }
  ]
}
```
]

== Staff Lookup Endpoint

The staff lookup route retrieves one employee record by identifier. It demonstrates primary-key-based retrieval and is used in the Android staff enquiry module.

== Service Endpoints

Two service endpoints are implemented:
- `/api/services/food`
- `/api/services/cleaning`

The food endpoint inserts into the room service table. The cleaning endpoint inserts a pending row into housekeeping. These routes illustrate how non-booking hotel operations still benefit from structured relational storage.

== Error Handling

A robust backend must not only process valid input but also reject incomplete or invalid input clearly. The backend includes helper responses for error reporting. If mandatory fields are missing, if staff records do not exist, or if malformed payloads are submitted, the backend returns structured error messages.

Example error response:
#codebox[
```json
{
  "status": "error",
  "message": "check_in and check_out are required"
}
```
]

Error handling is significant in a DBMS project because it demonstrates that the application respects data validity instead of blindly attempting insertion.

== Why the Backend Supports DBMS Learning

The backend supports DBMS learning in several ways:
- it maps external requests into SQL operations,
- it shows how input validation complements database constraints,
- it demonstrates reuse of the same relational model by different clients,
- it provides observable data flow from frontends into database transactions.

#placeholder(
  "PLACEHOLDER: FLASK SERVER TERMINAL OUTPUT IMAGE",
  "Insert a screenshot of the Flask server terminal showing the running server and sample API requests.",
  height: 5.4cm,
)

= Web Application

The web application in the project serves as the customer-facing interface and partially as a staff-facing management dashboard. It is implemented using HTML templates rendered by Flask, CSS styling, and JavaScript logic that communicates with backend APIs through asynchronous requests.

The web module is important because it demonstrates how a frontend can remain lightweight while still being functionally rich when supported by a strong backend and database.

== Technologies Used

The web application uses:
- HTML for structure,
- CSS for presentation,
- JavaScript for interactivity,
- Flask templates for server-side page composition,
- Fetch API for backend communication.

These technologies are suitable for a laboratory project because they are easy to understand and effective for demonstrating end-to-end web-backed database interaction.

== Main Website Views

The management-oriented interface includes:
- an overview page,
- a bookings and services dashboard,
- a rooms page.

The customer-oriented interface includes:
- a booking page with room-type selection,
- date selection controls,
- guest detail form,
- booking confirmation messaging.

== Room Browsing

The customer website loads room data from the backend and groups rooms by category. This allows the interface to display room options such as Standard and Deluxe categories rather than overwhelming the user with raw room numbers immediately.

This design reflects good separation of concerns:
- the database stores room instances,
- the backend returns room rows,
- the frontend groups and presents categories.

== Booking System

The website booking flow is deliberately split into stages:
- Stage 1: Select dates and room category.
- Stage 2: Check availability.
- Stage 3: If a matching room is available, reveal the guest form.
- Stage 4: Submit booking request.
- Stage 5: Display booking confirmation.

This staged process reduces invalid submissions. It also illustrates a common principle in application design: preliminary search operations should happen before final transaction submission.

Pseudo-flow:
#codebox[
```text
load customer booking page
fetch room list
display grouped room categories
user selects room type and dates
send availability request
if room available:
    show guest detail form
    send booking request
    display booking confirmation
else:
    ask user to choose another option
```
]

== Interaction with Backend APIs

The website interacts with the backend through JavaScript. Form submissions are prevented from performing default full-page reloads, and instead are turned into JSON requests. This creates a smoother user experience while still using the server as the source of truth.

Examples of web-to-backend interactions:
- loading room table from `GET /api/rooms`,
- loading sales summary from `GET /api/dashboard/sales`,
- creating booking using `POST /api/bookings/create`,
- checking availability using `POST /api/rooms/availability`,
- retrieving guest history using `POST /api/guests/history`,
- retrieving staff details using `GET /api/staff/<staff_id>`.

== User Flow

A simplified customer user flow is:
- open booking page,
- inspect available room categories,
- select room category,
- choose check-in and check-out,
- request availability,
- enter guest name and phone,
- confirm booking,
- receive booking ID.

A management user flow is:
- open dashboard,
- inspect occupancy and revenue,
- create direct booking if needed,
- inspect recent bookings,
- inspect recent service requests,
- search guest history,
- search staff information.

The same database supports both flows.

== Academic Importance of the Web Module

The website is not the primary focus of the subject, but it serves an important pedagogical role. It proves that the database design is usable in a realistic interface. It also provides a clear demonstration of query-driven interface updates and validates that the data model supports actual operational tasks.

#placeholder(
  "PLACEHOLDER: WEBSITE SCREENSHOTS",
  "Insert screenshots of the web application including the overview dashboard, room inventory, and customer booking page.",
  height: 6.0cm,
)

= Android Application (Kotlin)

The Android application extends the utility of the hotel management system by providing a mobile interface for hotel operations. It is written in Kotlin and uses Retrofit for network communication with the backend server. The mobile application is administrative in spirit, meaning it is not primarily for customers but for staff and management personnel who need quick access to hotel data and workflows.

From a DBMS viewpoint, the Android app is valuable because it demonstrates that multiple heterogeneous clients can consume the same backend and hence the same database without introducing independent state stores.

== Architecture of the Android App

The Android app follows an activity-based structure. It includes:
- SplashActivity,
- MainActivity,
- DashboardActivity,
- RoomBookingActivity,
- FinalBookingActivity,
- GuestEnquiryActivity,
- StaffEnquiryActivity,
- RoomServiceActivity.

The application launches with a splash screen, then opens a main menu containing multiple functional cards. Each activity handles a specific operational use case and communicates with the backend through the shared network layer.

== Network Layer and Retrofit

The `NetworkManager` defines:
- request models for booking, guest history, food orders, and cleaning requests,
- response models for occupancy, generic status, list data, and booking confirmations,
- the Retrofit service interface,
- the base URL used for backend communication.

This network layer is important because it enforces structure on API usage. Instead of forming ad hoc HTTP requests repeatedly in each activity, the app centralizes endpoint definitions.

Pseudo-structure:
#codebox[
```text
ApiService:
    getOccupancy()
    getSales()
    checkAvailability(request)
    createBooking(request)
    getStaff(staffId)
    getGuestHistory(request)
    orderFood(request)
    requestCleaning(request)
```
]

== Dashboard Activity

The dashboard activity retrieves occupancy and sales data. It then renders:
- a pie chart showing occupied versus available rooms,
- a bar chart showing booking counts over recent months.

This activity demonstrates analytical use of database data. Rather than only showing raw rows, it presents aggregate insights.

== Room Booking Activity

This activity allows the user to:
- select check-in and check-out dates,
- request room availability,
- visualize room states,
- choose a room,
- proceed to final booking.

The activity is interesting because it converts the availability response into visual room states. This creates a clear mapping between relational results and interface representation.

== Final Booking Activity

The final booking screen collects guest name and phone number after the room and dates have already been selected. This separation reflects good transaction design. The system verifies availability first and only then proceeds to customer identity capture and booking insertion.

== Guest Enquiry Activity

This module allows staff to retrieve the booking history of a guest by supplying name and phone number. It demonstrates that normalized data makes historical retrieval easy and structured.

== Staff Enquiry Activity

This module retrieves one staff record by ID and displays fields such as name, role, phone number, and salary. It is a direct example of master-data lookup.

== Room Service Activity

The room service activity supports two independent but related operations:
- ordering food items for a room,
- sending a housekeeping request for a room.

The significance of this screen lies in its ability to capture operational hotel events as structured database rows rather than informal verbal requests.

== Android Data Flow

The Android data flow mirrors the website:
- user interacts with activity,
- request object is created,
- Retrofit sends request to Flask backend,
- backend executes SQL,
- JSON response returns,
- activity updates UI.

This common pattern across interfaces reinforces the system’s central DBMS philosophy.

== Why the Android App Matters Academically

The Android app proves that the database design is platform-agnostic. As long as the schema and backend contract are well designed, multiple client types can participate in the system without duplicating business logic.

#placeholder(
  "PLACEHOLDER: ANDROID APP SCREENSHOTS",
  "Insert screenshots of the Android splash screen, main menu, dashboard, room booking screen, staff enquiry screen, and room service screen.",
  height: 6.0cm,
)

= System Workflow

This section is particularly important because it ties together all layers of the system and explains how a single business event travels through the architecture. In a DBMS project, it is not enough to define tables and interfaces independently; one must also show how the database participates in actual end-to-end workflows.

== Scenario 1: Website-Based Booking

The first major workflow begins when a customer visits the booking page on the website. The page loads room data through a backend request and displays room categories. The customer chooses a room type and date range. JavaScript then sends a request to the availability endpoint. The backend executes an overlap query on the bookings table, determines blocked rooms, and returns them. The frontend compares blocked rooms with all rooms and selects a matching available room for the chosen category.

After this, the customer enters guest details and submits the booking form. The backend validates the request, searches for an existing guest by phone number, inserts a new guest if necessary, then inserts a booking row. The database trigger calculates the bill and updates the room status. The backend commits the transaction and returns a booking ID. The customer sees a confirmation message on the website.

This entire sequence demonstrates a full DBMS-backed transaction lifecycle.

== Scenario 2: Admin Sees Booking on Android

Because the Android app and website use the same backend and database, the newly inserted booking becomes visible to the Android administrative application automatically. When the admin opens the dashboard or booking-related modules, the app requests occupancy or booking data from the server. The database now contains the new booking row, so the returned results reflect the updated state.

This scenario is important academically because it demonstrates single-source-of-truth behavior. Data created in one frontend becomes visible in another without duplication.

== Scenario 3: Guest History Inquiry

Suppose hotel staff wish to retrieve the previous stays of a guest. The guest enquiry module on Android or the guest history section on the website submits guest name and phone number to the backend. The backend performs a join between the bookings and guests tables and returns the corresponding stay records. The result is displayed in the frontend.

This workflow shows why normalization is useful. Because guest records are not duplicated across every booking, the system can reliably join historical bookings with one guest identity record.

== Scenario 4: Room Service Request

An operator enters a room number in the Android room service activity and selects a menu item such as paneer or biryani. The app sends a food order request to the backend. The backend inserts a row into the `room_service` table with room number, item name, price, and timestamp. Later, the management dashboard can retrieve recent service activity and display it.

This scenario demonstrates that service events can be logged and analyzed structurally.

== Scenario 5: Housekeeping Request

A housekeeping request is similar. The user enters a room number and presses the cleaning request control. The backend inserts a `Pending` housekeeping row. This row can later be viewed, assigned, and updated.

== Sequence Interpretation

The general end-to-end sequence can be summarized in this form:

#codebox[
```text
Customer chooses room on website
    -> Website requests availability
    -> Backend checks bookings table
    -> Database returns blocked rooms
    -> Website selects available room
    -> Customer submits booking data
    -> Backend checks/creates guest
    -> Backend inserts booking
    -> Trigger calculates bill
    -> Trigger updates room status
    -> Booking committed
    -> Admin dashboard reflects update
```
]

This integrated workflow is one of the strongest demonstrations of the project’s database-centered nature.

= Results and Testing

The system was tested through both direct data inspection and interface-driven operation. Testing is necessary not only to validate whether the application runs, but also to ensure that database constraints, trigger logic, and query behavior align with the intended design.

== Testing Strategy

The testing strategy included:
- schema creation testing,
- sample data insertion testing,
- API testing,
- web interface testing,
- Android interaction testing,
- query output verification,
- trigger verification,
- error handling verification.

Each of these test groups contributes to a different layer of confidence.

== Schema Creation Testing

The database schema was tested by running the complete DDL script from scratch. Successful schema creation confirmed that:
- all tables were syntactically valid,
- primary and foreign key dependencies were consistent,
- check constraints were accepted,
- trigger definitions compiled.

This is the foundational stage of system validation because no higher layer can function unless the schema is valid.

== Sample Data Insertion Testing

After schema creation, mock data was inserted into rooms, staff, guests, bookings, room service, and housekeeping tables. Successful insertion confirmed:
- data types were correctly defined,
- uniqueness constraints allowed expected values,
- foreign key references were valid,
- triggers executed on booking insertion.

For example, when booking rows were inserted, the `total_room_bill` field was automatically populated and corresponding room status moved to `Occupied`.

== API Testing

The backend APIs were tested conceptually through frontend actions and directly through expected request-response behavior. The following aspects were validated:
- `GET /api/rooms` returns room inventory,
- `POST /api/rooms/availability` returns blocked room numbers,
- `POST /api/bookings/create` returns success and booking ID,
- `POST /api/guests/history` returns previous stay data,
- `GET /api/staff/<id>` returns one staff profile,
- service request endpoints insert proper rows.

== Web Testing

The website was tested for:
- successful page loading,
- room category rendering,
- booking form flow,
- validation of missing fields,
- confirmation after booking,
- dynamic dashboard refresh.

A notable result was that after a booking was created through the website, subsequent page refreshes and dashboard queries reflected the change without manual synchronization.

== Android Testing

The Android app was tested for:
- splash screen transition,
- main menu navigation,
- dashboard loading,
- room availability display,
- booking completion flow,
- guest enquiry results,
- staff enquiry results,
- service request submission.

The app correctly consumed backend responses and updated the UI accordingly. This validated the shared-backend approach.

== Sample Test Cases

#table(
  columns: (8%, 24%, 28%, 20%, 20%),
  inset: 4pt,
  [ID], [Test Case], [Input], [Expected Result], [Observed Result],
  [T1], [Create schema], [Run DDL script], [All tables and triggers created], [Pass],
  [T2], [Insert booking], [Guest + room + dates], [Booking ID created, bill computed], [Pass],
  [T3], [Check availability], [Date range], [Blocked rooms returned], [Pass],
  [T4], [Guest history], [Name + phone], [Previous stays shown], [Pass],
  [T5], [Staff lookup], [Staff ID], [Staff profile shown], [Pass],
  [T6], [Food order], [Room + item + price], [Room service row inserted], [Pass],
  [T7], [Cleaning request], [Room number], [Housekeeping row inserted], [Pass],
)

== Trigger Validation

Trigger validation is particularly important in this project. When a booking row was inserted:
- the base room price was retrieved,
- the number of nights was computed,
- `total_room_bill` was assigned automatically,
- room status changed to `Occupied`.

These results confirm that database-side automation is functioning correctly.

== Query Validation

The project included several key queries whose correctness was verified manually:
- room list query returns all 16 rooms sorted properly,
- occupancy count matches rows whose status is occupied,
- monthly sales aggregate reflects booking data,
- guest history join returns expected past stays,
- recent services list merges food and housekeeping events.

== Error Case Testing

Error-case testing included:
- missing date fields for availability request,
- missing guest details for booking,
- invalid staff ID lookup,
- empty room number for cleaning request.

The backend returned structured errors, and the frontends displayed appropriate messages. This shows that the system does not depend solely on optimistic inputs.

== Observed Outcomes

The major observed outcomes are:
- the system performs correctly across multiple interfaces,
- the database successfully centralizes all persistent data,
- aggregate and transactional queries both function effectively,
- trigger logic reduces client-side complexity,
- the application is suitable for demonstration as a DBMS laboratory project.

= Advantages and Limitations

Every system should be evaluated critically. A meaningful project report must highlight not only the strengths of the design but also the constraints and omissions that remain.

== Advantages

=== Centralized Data Management

All meaningful system state is maintained in one relational database. This significantly improves consistency and reduces duplication.

=== Strong Relational Design

The schema models hotel operations through well-structured entities and relationships. This makes the system suitable for maintenance, querying, and future extension.

=== Multi-Platform Access

The same backend and database are used by both the website and Android app. This provides synchronized cross-platform behavior.

=== Trigger-Based Automation

The use of triggers demonstrates an advanced DBMS concept and improves consistency in billing and room status handling.

=== Query-Driven Reporting

The system supports not only transactional operations but also analytical views such as occupancy summaries and monthly booking statistics.

=== Modularity

The separation between database, backend, website, and Android client improves maintainability and pedagogical clarity.

== Limitations

=== No Dedicated Payments Module

Although bill calculation exists, a full payment processing and payment history table is not currently implemented.

=== Simplified Authentication

The current system does not include user login, role-based access control, or secure session handling.

=== Static Backend Base URL in Android

The Android app uses a fixed backend URL for development, which is acceptable for a lab setup but not ideal for production deployment.

=== Limited Booking Lifecycle States

Bookings are currently modeled primarily as inserts. A more advanced system would include states such as pending, confirmed, checked-in, checked-out, and cancelled.

=== Room Release Logic Not Automated

The current trigger updates room status to occupied on booking insertion, but automatic release after checkout is not fully modeled in the current implementation.

=== Minimal Concurrency Consideration

The system is suitable for a laboratory environment, but advanced concurrency issues such as simultaneous competing bookings would require deeper transaction handling in a production-grade system.

= Future Scope

A good academic project should naturally suggest future improvements. The current Hotel Management System provides a solid relational base and multi-platform interface structure. However, many meaningful enhancements are possible.

== Payment Management

A dedicated payments table can be introduced to track:
- payment mode,
- amount paid,
- transaction timestamp,
- payment success or pending status,
- partial payment handling.

This would make the billing process more realistic and academically richer.

== Authentication and Authorization

Future versions can include:
- customer login,
- staff login,
- admin login,
- role-based access control,
- protected API endpoints.

This would be especially useful for separating customer booking functions from administrative operations.

== Booking State Modeling

The bookings table can be extended with a status field such as:
- Pending,
- Confirmed,
- Cancelled,
- Checked-In,
- Checked-Out.

This would reduce reliance on coarse room status alone and improve operational clarity.

== Checkout and Room Reset Workflow

A stored procedure or scheduled task could automatically mark rooms as available when current guests check out and housekeeping has been completed. This would create a more realistic lifecycle model.

== Analytics and Reporting

Future work can include:
- occupancy trends,
- customer retention metrics,
- room-type popularity,
- service request frequency analysis,
- revenue forecasting.

These enhancements would make the database useful not only for operations but also for managerial decision-making.

== Security Enhancements

Security-oriented improvements may include:
- hashed credential storage,
- HTTPS-based API communication,
- input sanitization layers,
- audit logging,
- token-based session management.

== Scalability Enhancements

As the hotel grows or if multiple branches are added, the schema can be extended with:
- hotel branch table,
- branch-specific staff allocation,
- branch-specific room inventory,
- centralized reporting across branches.

This would take the project from a single-property system toward a distributed hospitality management platform.

= Conclusion

The Hotel Management System presented in this report is a comprehensive DBMS laboratory project that demonstrates how relational database principles can be applied to a practical and meaningful application domain. At its foundation lies a structured SQL schema that models hotel operations through rooms, guests, staff, bookings, room service records, and housekeeping requests. The database is not treated as a passive store; it actively enforces identity, structure, and operational rules through keys, constraints, and triggers. This makes the project strongly aligned with the objectives of a Database Management Systems course.

The project further demonstrates how a sound database design can support multiple application interfaces without duplicating logic or data. The Python Flask backend serves as a reusable service layer that maps requests to SQL operations. The web interface provides a customer-oriented reservation flow, while the Android application provides a mobile administrative interface for booking, enquiry, and service operations. Because both clients rely on the same backend and database, the system exhibits consistent cross-platform behavior and validates the idea of the database as the single source of truth.

From an academic perspective, the project succeeds in multiple dimensions. It covers conceptual modeling, ER analysis, relational schema design, normalization, SQL implementation, trigger-based automation, API-driven access, and system-level workflow explanation. It also demonstrates the importance of coordinated data design in building reliable real-world applications. The report has shown that a hotel management problem, when approached through DBMS principles, becomes a rich case study for understanding how structured data, integrity rules, and application layers interact. Therefore, the project stands as both a practical software artifact and a strong educational demonstration of database-centered system development.

= References

[1] A. Silberschatz, H. F. Korth, and S. Sudarshan, *Database System Concepts*, 7th ed. New York, NY, USA: McGraw-Hill, 2019.

[2] R. Elmasri and S. B. Navathe, *Fundamentals of Database Systems*, 7th ed. Boston, MA, USA: Pearson, 2016.

[3] C. J. Date, *An Introduction to Database Systems*, 8th ed. Boston, MA, USA: Addison-Wesley, 2004.

[4] M. Fowler, *Patterns of Enterprise Application Architecture*. Boston, MA, USA: Addison-Wesley, 2002.

[5] M. Grinberg, *Flask Web Development*, 2nd ed. Sebastopol, CA, USA: O'Reilly Media, 2018.

[6] N. Smyth, *Android Studio Development Essentials - Kotlin Edition*. Payload Media, 2023.

[7] Oracle Corporation, “MySQL 8.0 Reference Manual,” [Online]. Available: https://dev.mysql.com/doc/. [Accessed: Apr. 16, 2026].

[8] Flask Documentation Team, “Flask Documentation,” [Online]. Available: https://flask.palletsprojects.com/. [Accessed: Apr. 16, 2026].

[9] Android Developers, “Guide to app architecture,” [Online]. Available: https://developer.android.com/. [Accessed: Apr. 16, 2026].

[10] J. Ullman and J. Widom, *A First Course in Database Systems*, 3rd ed. Upper Saddle River, NJ, USA: Pearson, 2007.

]
