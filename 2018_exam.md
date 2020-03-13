TE WHARE WANANGA O TE UPOKO O TE IKA A MAUI

VICTORIA VICT

UNIVERSITY OF WELLINGTON

EXAMINATIONS - 2018

TRIMESTER 1


SWEN304

DATABASE SYSTEMS ENGINEERING

Time allowed: TWO HOURS

CLOSED BOOK

Permitted materials: Only silent non-programmable calculators or silent
programmable calculators with their memories
cleared are permitted in this examination
Printed foreign language to English dictionaries
are permitted

Instructions:

Answer all questions

Marks are shown for each question as a whole and
also for their parts
Make sure that your answers are clear and to the
point.

Questions:

1. **Database Foundations and Queries [25 marks]**

2. **Query Processing and Optimisation
[25 marks]**

3. **Database Design
[20 marks]**

4. **Database Normalisation
[30 marks]**

5. **Transaction Management
[20 marks]**

Appendix: Turnaround Relational Database Schema

Simplified PostgreSQL Documentation

Student ID

####  **Question 1. Database Foundations and Queries** [25 marks]

Turnaround is a business consultancy firm with clients all over New Zealand. Suppose
the following relational database schema is used by Turnaround to manage information
on their consultancy business.

    S {
    Consultant ({Cld, Name, JobTitle}, {Cld}),
    Client ({CNo, ClientName, Address, Phone, LiaisonOfficer}, {CNo}),
    AdvisorT ({Cld, ClientNo, StartDate, EndDate}, {Cld, CNo}),
    Provides ({Cld, CNo, Expertise, Hours}, {Cld, CNo Expertise}),
    Payment ({JobTitle, HourlyRate}, {JobTitle})
    }
    
    I : {
    Consultant [JobTitle] C Payment [JobTitle],
    Client isonOfficer C Consultant [Cld],
    AdvisorTo [Cld] C Consultant [Cld],
    AdvisorTo [PNo] C Project [PNo],
    Provides [(Cld, CNo)] C AdvisorTo [(Cld, CNo)]
    }
    
    Not Null Constraints = {
    Null (Client, Phone) = Not,
    Null (Payment, HourlyRate) Not
    }

Each consultant can be advisor to many clients. Each advisor can provide various
kinds of expertise to their clients.

For each client there is a consultant who acts as the liaison officer in order to
communicate and coordinate the relationship.

Consultants have job titles such as 'Junior Consultant' or 'Senior Consultant' or
'Partner'. The job title of a consultant determines the hourly rate that will be charged.


**a) [3 marks]** What is a relation schema, and what is a relation in the relational data mmodel?

**ANSWER**

---------
<br></br>
<br></br>
<br></br>
---------


**b) [3 marks]** Write an SQL query to retrieve the names of all clients. Ensure that there
are no duplicates in the output.

**ANSWER**

---------
<br></br>
<br></br>
<br></br>
---------

**c) [3 marks]** Write an SQL query to retrieve the names of all consultants who are
advisors to the client with name 'Wellington Slow Taxis'

**ANSWER**

---------
<br></br>
<br></br>
<br></br>
---------

d) [5 marks] Write an SQL query to retrieve the names of all liaison officers and order
them by the number of clients that they look after.

ANSWER

---------
<br></br>
<br></br>
<br></br>
---------

e) [8 marks] For each client you want to know which consultant provides the most
advisory hours to this client. Write an SQL query to compute this information.
Hint: Use the step-wise approach to query definition.

ANSWER

---------
<br></br>
<br></br>
<br></br>
---------

f) [3 marks] Write a constraint to ensure that the start date is not
after the end date in the AdvisorTo relation.

ANSWER

---------
<br></br>
<br></br>
<br></br>
---------

#### Question 2. Query Processing and Optimisation
[25 marks]

a) [2 marks] Recall the Turnaround database from Question 1. Translate the
following relational algebra query into plain English:
TName(r(Consultant)) U CName -> Name(TCName(r(Client)))

ANSWER

---------
<br></br>
<br></br>
<br></br>
---------

b) [4 marks] Translate the following SQL query into relational algebra:
SELECT Expertise
FROM Consultant NATURAL JOIN Client NATURAL JOIN Provides
WHERE JobTitle = Junior Consultant' AND CName E 'Wellington Slow Taxis';

ANSWER

---------
<br></br>
<br></br>
<br></br>
---------

c) [4 marks] Translate the following relationa algebra query into plain English:

TT CName (Address E 'Queenstown' OHourlyRate >= 200 (r(AdvisorTo) * r(Consultant) * r(Client)
*
r(Payment))))

ANSWER

---------
<br></br>
<br></br>
<br></br>
---------


d) [6 marks] Draw a query tree for your relational algebra query in part c)

ANSWER

---------
<br></br>
<br></br>
<br></br>
---------

e) [9 marks] Optimise the query tree in part d) using heuristic rules for algebraic query
optimisation as discussed in our lectures and tutorials. Explain which heuristic rules
you can apply. Draw the optimised query tree.

ANSWER

---------
<br></br>
<br></br>
<br></br>
---------

#### Question 3. Database Design
(20 Marks)
Consider the following Extended ER diagram:

![image](public/image.png)


a) [9 marks] Transform the corresponding Extended ER schema into a relational
database schema. Please remember to list all primary and foreign keys.

ANSWER

---------
<br></br>
<br></br>
<br></br>
---------

b) [7 marks] Define the relation types Tourist and Book using SQL as data definition
language.

ANSWER

---------
<br></br>
<br></br>
<br></br>
---------

c) [4 marks] We also want to record information about hotel bookings Each hotel has
a name, a city, and a street address. Hotels can be uniquely identified by their name
and city. Tourists book hotels. Each hotel booking has a unique booking number.
The booking date, the travel dates and the room type should be recorded.
Enhance the given Extended ER diagram to reflect this additional information. You
can directly draw in the diagram below. Justify your answer.

ANSWER

---------
<br></br>
![image_1](public/image_1.png)
<br></br>
<br></br>
---------


#### Question 4. Database Normalisation [30 marks]

Consider the following set of attributes used for recording inventory information:
Inventory = {Supplier, Item, Amount, Material, Weight, ReorderNeeded}
with the following set of functional dependencies:

F = {&nbsp;  
Supplier + Item + Material - Weight,&nbsp;  
Supplier + Item + Weight -Material,&nbsp;  
Amount -> ReorderNeeded&nbsp;  
 }

a) [3 marks] What is a functional dependency? When does a database relation satisfy
a functional dependency?
ANSWER

---------
<br></br>
<br></br>
<br></br>
---------

b) [6 marks] Determine all minimal keys of Inventory with respect to F. Justify your
answer.

ANSWER

---------
<br></br>
<br></br>
<br></br>
---------


c) [3 marks] Explain when a relation schema is in Boyce-Codd Normal Form (BCNF)
with respect to a set of functional dependencies.

ANSWER

---------
<br></br>
<br></br>
<br></br>
---------

d) [7 marks] State whether Inventory is in Boyce-Codd Normal Form (BCNF) with
respect to F. Justify your answer. If not, determine a lossless Boyce-Codd Normal
Form decomposition using the Decomposition Algorithm.

ANSWER

---------
<br></br>
<br></br>
<br></br>
---------

e) [7 marks] State whether Inventory is in Third Normal Form (3NF) with respect to
F. Justify your answer. If not, determine a lossless Third Normal Form
decomposition using the Synthesis Algorithm

ANSWER

---------
<br></br>
<br></br>
<br></br>
---------

f) [4 marks] When is a decomposition of a relation schema dependency-preserving?
For the decomposition in part d) and the decomposition in part e) state whether
they are dependency-preserving. Justify your answer.


ANSWER

---------
<br></br>
<br></br>
<br></br>
---------

#### Question 5. Transaction Management[20 marks]

a) [5 marks] Consider two transactions that are executed concurrently as follows:
T1
T2
read_item(A)
readitem(Z);
A "E A - N;
read_item(A);
Time
A = A + M;
write_item(A);
write_item(A);
Z (= Z + N;
write_item(Z);
Which serious problem can occur here? Justify your answer. Give an example to
illustrate the problem

ANSWER

---------
<br></br>
<br></br>
<br></br>
---------

b) [4 marks] What does the C in the ACID properties stand for? Explain what this
property means. Give an example for a situation when this property is violated.

ANSWER

---------
<br></br>
<br></br>
<br></br>
---------

c) [7 marks] What are the similarities and differences between the strict 2-phase
locking protocol and the conservative 2-phase locking protocol? Explain their
advantages and disadvantages.

ANSWER

---------
<br></br>
<br></br>
<br></br>
---------

d) [4 marks] What is a phantom record? How it can be prevented?

ANSWER

---------
<br></br>
<br></br>
<br></br>
---------


TE WHARE WANANGA O TE UPOKO O TE IKA A MAUI

VICTORIA

UNIVERSITY OF WELLINGTON

EXAMINATIONS - 2018

TRIMESTER 1

SWEN304

DATABASE SYSTEMS ENGINEERING

Appendix

Do not hand this Appendix in.
Do not write your answers on this Appendix

Contents:

Appendix A Turnaround Relational Database Schema

Appendix B Simplified PostgreSQL Documentation

Appendix A: Turnaround Relational Database Schema

Turnaround is a business consultancy firm with clients all over New Zealand.
Suppose the following relational database schema is used by Turnaround to manage
information on their consultancy business.

![image_7](public/image_7.png)

S E {
Consultant ({Cld, Name, JobTitle}, {Cld}),
Client ({CNo, ClientName Address, Phone, iaisonofficer} {CNo}),
AdvisorTo ({CId, ClientNo, StartDate, EndDate}, {Cld, CNo}),
Provides ({Cld, CNo, Expertise, Hours}, {Cld, CNo, Expertise}),
Payment ({JobTitle, HourlyRate}, {JobTitle})
}

I E {
Consultant [JobTitle C Payment [JobTitle],
Client [Liaisonofficer] C Consultant [Cld],
AdvisorTo [Cld] C Consultant [Cld],
AdvisorT [PNo] C Project [PNo],
Provides [(CId, CNo) C AdvisorTo [(Cld, CNo)]
}

Not Null Constraints = {
Null (Client, Phone) = Not,
Null (Payment, HourlyRate) Not
}

Each consultant can be advisor to many clients. Each advisor can provide various
kinds of expertise to their clients.
For each client there is a consultant who acts as the liaison officer in order to
communicate and coordinate the relationship.
Consultants have job titles such as Junior Consultant or 'Senior Consultant' or
'Partner'. The job title of a consultant determines the hourly rate that will be charged.


### APPENDIX B: Simplified PostgreSQL Documentation

#### CREATE TABLE

![image_2](public/image_2.png)

#### SELECT

![image_3](public/image_3.png)

#### CREATE VIEW
![image_4](public/image_4.png)

#### Some Data types
![image_5](public/image_5.png)

#### note
![image_6](public/image_6.png)

