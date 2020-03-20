School of Engineering and Computer Science

SWEN 304 **Database System Engineering**

### Assignment 1


Name: Te Rahui Tunua  
Student ID: 300393930

The objective of this assignment is to test your understanding of database foundations, basic terms, and the relational data model. It is worth 10% of your final grade. The assignment is marked out of 100.

The assignment is due on **Friday, 3 April, 23:59 pm.** Please submit your assignment in pdf with your student ID and Name via the submission system. Submissions without ID and name will incur 3 marks deduction from the total marks.


### Question 1 [10 marks]

**a) [4 marks]** Explain (in a few sentences) the meaning of the core terms `physical data independence' and ‘logical data independence’ in the context of database system architectures.

![image_36](public/image_36.png)

- Physical data independence is the capacity to change the internal schema without having to change the conceptual schema.
- Logical data independence is the capacity to change the conceptual schema without having to change external schemas or application programs.


**b) [2 marks]** What is a database management system (DBMS)? What is a
database?

**database management system**

from textbook

- A database management system (DBMS) is a computerized system that enables users to create and maintain a database.

from lecture 2 page 6

- a database management system (DBMS) is a general-purpose software system that facilitates the process of defining, constructing, manipulating, and sharing databases among various users and applications.

**database**

- a database (DB) is a collection of related data that is well structured and stored permanently

<div style="page-break-after: always;"></div>


**c) [2 marks]** What is a relation schema? What is a relation?

**relation schema**

· A Relation Schema is denoted by N( A1 , A2 , ..., An ) - N is the name of the relation
- A1 , A2 , ..., An are the attributes of the relation Relation schema N ( R, C )
- N is the name, R is the set of attributes, C is the set of constraints.

**relation**

- A relation is an instance of the relation schema N(A1 ,..., An ), denoted by r(N), or simply r if it satisfies all constraints of N


**d) [2 marks]** What is a schema key? List the properties of schema
keys.


[SWEN304_20.1_lecture_recordings_on_3_9_2020_(Mon)_default_b8fb68e5.mp4] - around 43 min

this needs to be reformatted
![image_37](public/image_37.png)



<div style="page-break-after: always;"></div>


### Question 2 [15 marks]

Consider the instance of the STAFF relation shown in the following table. It stores basic data for restaurant staff.

| **Employee** | **DoB**                                        | **StaffNo** | **JobTitle** |
|:-------------|:-----------------------------------------------|:------------|:-------------|
| Tom          | 22/01/1988  &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; | 85-11       | Waiter       |
| Mickey       | 11/02/1996                                     | 96-02       | Chef         |
| Jerry        | 22/02/1989                                     | 85-08       | Waiter       |
| Tom          | 15/05/1990                                     | 90-01       | Trainee      |
| Alice        | 22/02/1989                                     | 89-06       | Waiter       |
| Minnie       | 12/07/1990                                     | 90-04       | Manager      |
| Minnie       | 25/11/1996                                     | 96-22       | Waitress     |

**a) [8 marks]** For every set of attributes (that is, for every subset of {Employee, DoB, StaffNo, JobTitle}) decide whether you can deduce that it is not a candidate key, assuming the instance is legal. Justify your answer.

Candidate Key – A Candidate Key can be any column or a combination of columns that can qualify as unique key in database. There can be multiple Candidate Keys in one table. Each Candidate Key can qualify as Primary Key.

{Employee } and {JobTitle} are not suitable candidate keys. Because It’s possible someone have same name (e.g. Minnie)and same job title(e.g. Waiter).These two kinds of values of properties can be duplicate respectively.

{Employee} and {DoB} these two attributes can be a candidate key, because Employee can be duplicate but when we combine Employee with DoB it won’t cause DoB number is unique.

{Employee} and {StaffNo} these two attributes can be a candidate key, because Employee can be duplicate but when we combine Employee with StuffNo it won’t cause stuff number is unique.

Although {Employee, DoB} and {Employee ,StaffNo} can be candidate keys but DoB and StuffNo are minimal keys ,It means it’s unnecessary to combine them ,we can use {StuffNo} and {DoB} directly.

**b) [5 marks]** For every remaining set of attributes (that is, every set not ruled out as a candidate key in part **a)**), discuss whether you consider it a suitable candidate key? Justify your answer.

Staff number and Dob are suitable candidate keys which are unique for every staff in this table an don’t have .

**c) [2 marks]** Which of the candidate keys identified in part **b)** would you choose as the primary key?

StaffNo(Staff number),because it’s possible that two staff have same Dob

**d) [1 mark]** Add a record with your own data into the EMPLOYEE relation. How would you check that the primary key identified in part **c)** is still valid?


respond to insert operation. if you try to insert new tuple with same value the dbms should reject the insertion




<div style="page-break-after: always;"></div>

### Question 3 [10 marks]

Suppose your software company has developed a relational database for the grocery store “Fruits and more”. The underlying database schema contains the following relation schemas:

- WHOLESALER (Wid: STRING, Name: STRING, Location: STRING) with primary key {Wid}
- GOODS (Gid: STRING, Name: STRING, Wid: STRING, InStock: INTEGER, Price: INTEGER) with primary key {Gid, Wid} and foreign key Wid Í WHOLESALER[Wid]

Below you find instances of these two relation schemas:

<table>
<tr><th>GOODS</th><th>WHOLESALER</th></tr>
<tr><td>

| Gid   | Name  | Wid   | InStock | Price |
|:------|:------|:------|:--------|:------|
| 557   | Apple | 23XY  | 50      | 21    |
| 85520 | Pear  | A15F  | 0       | 78    |
| 63311 | Pear  | FVT35 | 211     | 49    |
| 36773 | Kiwi  | 23XY  | 50      | 21    |
| 36773 | Kiwi  | FVT35 | 29      | 22    |


</td><td>

| Wid   | Name         | Location   |
|:------|:-------------|:-----------|
| 23XY  | GreatFruits  | Wellington |
| FVT35 | Yummy        | Wellington |
| F15A  | GreatFruits  | Levin      |
| A15F  | BetterFruits | Lower Hutt |
| 5AB32 | NiceFruits   | *null*     |

</td></tr> </table>

Your tasks are as follows.

**a) [5 marks]** Decide which of the following tuples can be added or removed, respectively.

*Justify your answers!*

1. Insert tuple (‘XYZ4’, ‘Wellington’, ‘Yummy’) into WHOLESALER

        INSERT INTO WHOLESALER(wid, name, location)  
        VALUES ('XYZ4', 'Wellington', 'Yummy');

![image_38](public/image_38.png)

tuple added to wholesaler

2. Insert tuple (*null*, ‘Tasty’, ‘Wellington’) into WHOLESALER

        INSERT INTO WHOLESALER(wid, name, location)  
        VALUES (null, 'Tasty', 'Wellington');

![image_39](public/image_39.png)

violates non null constraint

3. Insert tuple (‘FVT35’, ‘SweetFruits’, ‘Porirua’) into WHOLESALER

        INSERT INTO WHOLESALER(wid, name, location)  
        VALUES ('FVT35', 'SweetFruits', 'Porirua');

![image_40](public/image_40.png)

cant add tuple for duplicate primary key

<div style="page-break-after: always;"></div>

4. Delete tuple (‘A15F’, ‘BetterFruits’, null) from WHOLESALER


        DELETE FROM wholesaler  
        WHERE wholesaler.wid = 'A15F';

![image_41](public/image_41.png)

        DELETE FROM wholesaler  DELETE FROM wholesaler  
        WHERE wholesaler.name = 'BetterFruits';

![image_42](public/image_42.png)

cant delete due to foreign key constraints


5. Delete tuple (‘23XY’, ‘GreatFruits’, ‘Wellington’) from WHOLESALER

        DELETE FROM wholesaler  
        WHERE wholesaler.wid = '23XY';

![image_43](public/image_43.png)

cant delete due to foreign key constraints


<div style="page-break-after: always;"></div>

**b) [5 marks]** Decide which of the following tuples can be added or
removed, respectively.

*Justify your answers!*

INSERT INTO GOODS (gid, name, wid, in_stock, price)
    VALUES
       (557, 'Apple', '23XY', '50', '21'),
       (85520, 'Pear', 'A15F', '0', '78'),
       (63311, 'Pear', 'FVT35', '211', '49'),
       (36773, 'Kiwi', '23XY', '50', '21'),
       (36773, 'Kiwi', 'FVT35', '29', '22');

1. Insert tuple (‘55555’, *null*, ‘F15A’, 2, 99) into GOODS

        INSERT INTO WHOLESALER(wid, name, location)  
        VALUES ('FVT35', 'SweetFruits', 'Porirua');

cant add duplicates

 ![image_44](public/image_44.png)


2. Insert tuple (‘54556’, ‘Lemon’, ‘FV35’, 20, 43) into GOODS

        INSERT INTO GOODS (gid, name, wid, in_stock, price)
        VALUES (54556, 'Lemon', 'FV35', 20, 43);

![image_45](public/image_45.png)

foreign key constraint

3. Insert tuple (‘53557’, ‘Apple’, ‘5AB32’, 500, 1) into GOODS

        INSERT INTO GOODS (gid, name, wid, in_stock, price)
        VALUES('53557', 'Apple', '5AB32', 500, 1);

![image_46](public/image_46.png)

4. Delete tuple (‘36773’, ‘Kiwi’, ‘23XY’, 50, 21) from GOODS

        DELETE FROM goods  
        WHERE goods.wid = '23XY' AND goods.name = 'Kiwi' AND goods.in_stock = 50 AND price = 21;

![image_48](public/image_48.png)

5. Delete tuple (‘46557’, ‘Apple’, ‘23XY’, 1, 21) from GOODS

        DELETE FROM goods  
        WHERE goods.wid = '46557' AND goods.name = 'Apple' AND goods.in_stock = 1 AND price = 21;

![image_49](public/image_49.png)

        DELETE FROM goods  
        WHERE goods.name = 'Apple' AND goods.in_stock = 1 AND price = 21;

![image_50](public/image_50.png)

even relxaing the way we delete doesnt help. The tuple isnt appropriately formatted

<div style="page-break-after: always;"></div>

### Question 4 [25 marks]

Suppose your software company is planning to build a relational database for a new event booking system. The following relation schemas are part of the underlying database schema.

- EVENT (eventId, venue)
- CLIENT (emailAddress, name, dob, phone) with primary key
  {emailAddress}
- MANAGER (managerId, name) with primary key {managerId}
- BOOKING (managerId, eventId, emailAddress, date, noOfTickets, promoCode)
with primary key {eventId, emailAddress, date}


The following additional constraints are known:
1. Each client may only use a single emailAddress.
2. Managers may also be clients, but may not book an event for themselves.
3. For each event booking, the noOfTickets must be specified, while promoCode may be left blank (if not available).
4. An event may have up to four venues.

Your tasks are as follows:

**a) [3 marks]** For the relation schema EVENT, identify all suitable
candidate keys (if there are any). Explain your answer.

**b) [5marks]**     For each of the relation schemas,identify all suitable foreign keys (if there are any). Explain your answer.

**c) [3 marks]**    Is it possible to add an event booking to the database in the emailAddress of a client who is not listed in the CLIENT relation? Explain your answer.

**d) [4 marks]**     If the attribute tourId would not part of the primary key of BOOKING, what would be the consequence? Explain your answer.

**e) [5 marks]**    Suppose, a client (‘paula@vuw.ac.nz’, ‘Paula’, 22/01/2000, ‘381-1230’) in the CLIENT relation has made several bookings stored in the relation BOOKING. When deleting the record of this client from the CLIENT relation, all her bookings should be deleted, too. How would you ensure this requirement? Explain your answer.

**f) [5 marks]**     Suppose, a (555, ‘’) in the MANAGER relation is no longer working for the event booking system. When deleting the record of this manager from the MANAGER relation, all the bookings she made for clients should not be lost. How would you ensure this requirement? Explain your answer.

<div style="page-break-after: always;"></div>

### Question 5 [25 marks]

You are asked to design a CD_COLLECTION database for your grandma’s CD collection. A CD has a title, a release year, a unique serial number and was produced by a certain producer. A CD contains performances of songs by an artist. A song has a title, the year in which it was written, and the song lyrics. An artist is a singer or a band. A singer has a name, a birthday and a country of birth. A band has a band name and the year in which it was founded. A singer can be a member of a band. Furthermore, your grandma buys CDs at certain shops, which have a name, an address, and a country.

**a) [20 marks]** Draw an extended ER diagram for the database above. Write down the corresponding extended ER schema, including declarations of all entity types (showing attributes and keys) and all relationship types (showing components, attributes and keys).

**b) [5 marks]** Validate your extended ER diagram against the problem
description above. Are there any information, requirements or integrity
constraints that you are not able to represent in your diagram? If so,
give concrete examples.

Remark: Whenever you feel that information is missing in the problem description above, add an assumption and make your assumption explicit. In practice you would consult the domain experts or potential users for clarification.

<div style="page-break-after: always;"></div>

### Question 6 [15 marks]
Consider the extended ER diagram below. Transform the corresponding extended ER schema into a relational database schema.

![image_34](public/image_34.png)

List all the relation schemas in your relational database schema. For each relation schema, list all attributes, the primary key, the NOT NULL constraints, and the foreign keys.

<div style="page-break-after: always;"></div>