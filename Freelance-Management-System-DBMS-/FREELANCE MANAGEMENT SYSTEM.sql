
CREATE TABLE Users (
    Email_id VARCHAR2(100) PRIMARY KEY,
    Phone VARCHAR2(20),
    Password VARCHAR2(100),
    Rating NUMBER(3,2),
    Role VARCHAR2(20) NOT NULL CHECK (Role IN ('Client', 'Freelancer'))
);


CREATE TABLE Client (
    ClientId INT PRIMARY KEY,
    UserName VARCHAR2(100),
    Email_id VARCHAR2(100),
    FOREIGN KEY (Email_id) REFERENCES Users(Email_id)
);


CREATE TABLE Freelancer (
    FreelancerId INT PRIMARY KEY,
    UserName VARCHAR2(100),
    Email_id VARCHAR2(100),
    FOREIGN KEY (Email_id) REFERENCES Users(Email_id)
);

CREATE TABLE Projects (
    ProjectId INT PRIMARY KEY,
    ClientId INT,
    ProjectName VARCHAR2(100),
    Budget NUMBER(10,2),
    Duration VARCHAR2(50),
    Details VARCHAR2(4000),
    ProjectCategory VARCHAR2(50),
    PjctSubcategory VARCHAR2(50),
    FOREIGN KEY (ClientId) REFERENCES Client(ClientId)
);


CREATE TABLE Category (
    CategoryId INT PRIMARY KEY,
    CategoryName VARCHAR2(50),
    Subcategory VARCHAR2(50)
);


CREATE TABLE Skills (
    SkillId INT PRIMARY KEY,
    FreelancerId INT,
    Subcategory VARCHAR2(50),
    ProjectWorked INT,
    FOREIGN KEY (FreelancerId) REFERENCES Freelancer(FreelancerId)
);


CREATE TABLE Payment (
    PaymentId INT PRIMARY KEY,
    ProjectId INT,
    FreelancerId INT,
    ClientId INT,
    Budget NUMBER(10,2),
    WorkStatus VARCHAR2(50),
    ReceiveStatus VARCHAR2(50),
    DeveloperStatus VARCHAR2(50),
    ClientPayStatus VARCHAR2(50),
    FOREIGN KEY (ProjectId) REFERENCES Projects(ProjectId),
    FOREIGN KEY (FreelancerId) REFERENCES Freelancer(FreelancerId),
    FOREIGN KEY (ClientId) REFERENCES Client(ClientId)
);

-- 8. Create WorkingProjects table (references multiple tables)
CREATE TABLE WorkingProjects (
    ProjectId INT,
    FreelancerId INT,
    ClientId INT,
    StartDate DATE,
    ProjectCategory VARCHAR2(50),
    WorkStatus VARCHAR2(50),
    PayStatus VARCHAR2(50),
    PRIMARY KEY (ProjectId, FreelancerId),
    FOREIGN KEY (ProjectId) REFERENCES Projects(ProjectId),
    FOREIGN KEY (FreelancerId) REFERENCES Freelancer(FreelancerId),
    FOREIGN KEY (ClientId) REFERENCES Client(ClientId)
);

-- 9. Create PaidProjects table (references multiple tables)
CREATE TABLE PaidProjects (
    ProjectId INT PRIMARY KEY,
    FreelancerId INT,
    ClientId INT,
    Status VARCHAR2(50),
    FOREIGN KEY (ProjectId) REFERENCES Projects(ProjectId),
    FOREIGN KEY (FreelancerId) REFERENCES Freelancer(FreelancerId),
    FOREIGN KEY (ClientId) REFERENCES Client(ClientId)
);

-- 10. Create Ranking table (references multiple tables)
CREATE TABLE Ranking (
    RankingId INT PRIMARY KEY,
    FreelancerId INT,
    ClientId INT,
    ProjectId INT,
    Rating INT CHECK (Rating BETWEEN 1 AND 5),
    Review VARCHAR2(4000),
    FOREIGN KEY (FreelancerId) REFERENCES Freelancer(FreelancerId),
    FOREIGN KEY (ClientId) REFERENCES Client(ClientId),
    FOREIGN KEY (ProjectId) REFERENCES Projects(ProjectId)
);
-- Inserting 20 Clients and 30 Freelancers
INSERT INTO USERS (Email_id, Phone, Password, Rating, Role) VALUES
-- Clients (20)
('client1@example.com', '1234567890', 'password1', 4.50, 'Client'),
('client2@example.com', '2345678901', 'password2', 4.20, 'Client'),
('client3@example.com', '3456789012', 'password3', 4.75, 'Client'),
('client4@example.com', '4567890123', 'password4', 3.80, 'Client'),
('client5@example.com', '5678901234', 'password5', 4.90, 'Client'),
('client6@example.com', '6789012345', 'password6', 4.10, 'Client'),
('client7@example.com', '7890123456', 'password7', 3.95, 'Client'),
('client8@example.com', '8901234567', 'password8', 4.60, 'Client'),
('client9@example.com', '9012345678', 'password9', 4.30, 'Client'),
('client10@example.com', '0123456789', 'password10', 4.70, 'Client'),
('client11@example.com', '1122334455', 'password11', 3.50, 'Client'),
('client12@example.com', '2233445566', 'password12', 4.25, 'Client'),
('client13@example.com', '3344556677', 'password13', 4.80, 'Client'),
('client14@example.com', '4455667788', 'password14', 3.90, 'Client'),
('client15@example.com', '5566778899', 'password15', 4.65, 'Client'),
('client16@example.com', '6677889900', 'password16', 4.15, 'Client'),
('client17@example.com', '7788990011', 'password17', 4.40, 'Client'),
('client18@example.com', '8899001122', 'password18', 3.75, 'Client'),
('client19@example.com', '9900112233', 'password19', 4.55, 'Client'),
('client20@example.com', '0011223344', 'password20', 4.85, 'Client'),

-- Freelancers (30)
('freelancer1@example.com', '1029384756', 'password21', 4.80, 'Freelancer'),
('freelancer2@example.com', '2938475601', 'password22', 4.60, 'Freelancer'),
('freelancer3@example.com', '3847560129', 'password23', 4.90, 'Freelancer'),
('freelancer4@example.com', '4756012938', 'password24', 4.20, 'Freelancer'),
('freelancer5@example.com', '5601293847', 'password25', 4.70, 'Freelancer'),
('freelancer6@example.com', '6012938475', 'password26', 4.30, 'Freelancer'),
('freelancer7@example.com', '7129384756', 'password27', 4.85, 'Freelancer'),
('freelancer8@example.com', '8238475601', 'password28', 4.45, 'Freelancer'),
('freelancer9@example.com', '9347560129', 'password29', 4.65, 'Freelancer'),
('freelancer10@example.com', '0456012938', 'password30', 4.25, 'Freelancer'),
('freelancer11@example.com', '1560129384', 'password31', 4.75, 'Freelancer'),
('freelancer12@example.com', '2671293847', 'password32', 4.35, 'Freelancer'),
('freelancer13@example.com', '3782304956', 'password33', 4.95, 'Freelancer'),
('freelancer14@example.com', '4893415067', 'password34', 4.15, 'Freelancer'),
('freelancer15@example.com', '5904526178', 'password35', 4.55, 'Freelancer'),
('freelancer16@example.com', '6015637289', 'password36', 4.80, 'Freelancer'),
('freelancer17@example.com', '7126748390', 'password37', 4.40, 'Freelancer'),
('freelancer18@example.com', '8237859401', 'password38', 4.60, 'Freelancer'),
('freelancer19@example.com', '9348960512', 'password39', 4.20, 'Freelancer'),
('freelancer20@example.com', '0459071623', 'password40', 4.70, 'Freelancer'),
('freelancer21@example.com', '1560182734', 'password41', 4.30, 'Freelancer'),
('freelancer22@example.com', '2671293845', 'password42', 4.85, 'Freelancer'),
('freelancer23@example.com', '3782304956', 'password43', 4.45, 'Freelancer'),
('freelancer24@example.com', '4893415067', 'password44', 4.65, 'Freelancer'),
('freelancer25@example.com', '5904526178', 'password45', 4.25, 'Freelancer'),
('freelancer26@example.com', '6015637289', 'password46', 4.75, 'Freelancer'),
('freelancer27@example.com', '7126748390', 'password47', 4.35, 'Freelancer'),
('freelancer28@example.com', '8237859401', 'password48', 4.90, 'Freelancer'),
('freelancer29@example.com', '9348960512', 'password49', 4.50, 'Freelancer'),
('freelancer30@example.com', '0459071623', 'password50', 4.60, 'Freelancer');


INSERT INTO Client (ClientId, UserName, Email_id) VALUES
(1, 'Client One', 'client1@example.com'),
(2, 'Client Two', 'client2@example.com'),
(3, 'Client Three', 'client3@example.com'),
(4, 'Client Four', 'client4@example.com'),
(5, 'Client Five', 'client5@example.com'),
(6, 'Client Six', 'client6@example.com'),
(7, 'Client Seven', 'client7@example.com'),
(8, 'Client Eight', 'client8@example.com'),
(9, 'Client Nine', 'client9@example.com'),
(10, 'Client Ten', 'client10@example.com'),
(11, 'Client Eleven', 'client11@example.com'),
(12, 'Client Twelve', 'client12@example.com'),
(13, 'Client Thirteen', 'client13@example.com'),
(14, 'Client Fourteen', 'client14@example.com'),
(15, 'Client Fifteen', 'client15@example.com'),
(16, 'Client Sixteen', 'client16@example.com'),
(17, 'Client Seventeen', 'client17@example.com'),
(18, 'Client Eighteen', 'client18@example.com'),
(19, 'Client Nineteen', 'client19@example.com'),
(20, 'Client Twenty', 'client20@example.com');


INSERT INTO Freelancer (FreelancerId, UserName, Email_id) VALUES
(1, 'Freelancer One', 'freelancer1@example.com'),
(2, 'Freelancer Two', 'freelancer2@example.com'),
(3, 'Freelancer Three', 'freelancer3@example.com'),
(4, 'Freelancer Four', 'freelancer4@example.com'),
(5, 'Freelancer Five', 'freelancer5@example.com'),
(6, 'Freelancer Six', 'freelancer6@example.com'),
(7, 'Freelancer Seven', 'freelancer7@example.com'),
(8, 'Freelancer Eight', 'freelancer8@example.com'),
(9, 'Freelancer Nine', 'freelancer9@example.com'),
(10, 'Freelancer Ten', 'freelancer10@example.com'),
(11, 'Freelancer Eleven', 'freelancer11@example.com'),
(12, 'Freelancer Twelve', 'freelancer12@example.com'),
(13, 'Freelancer Thirteen', 'freelancer13@example.com'),
(14, 'Freelancer Fourteen', 'freelancer14@example.com'),
(15, 'Freelancer Fifteen', 'freelancer15@example.com'),
(16, 'Freelancer Sixteen', 'freelancer16@example.com'),
(17, 'Freelancer Seventeen', 'freelancer17@example.com'),
(18, 'Freelancer Eighteen', 'freelancer18@example.com'),
(19, 'Freelancer Nineteen', 'freelancer19@example.com'),
(20, 'Freelancer Twenty', 'freelancer20@example.com'),
(21, 'Freelancer Twenty-One', 'freelancer21@example.com'),
(22, 'Freelancer Twenty-Two', 'freelancer22@example.com'),
(23, 'Freelancer Twenty-Three', 'freelancer23@example.com'),
(24, 'Freelancer Twenty-Four', 'freelancer24@example.com'),
(25, 'Freelancer Twenty-Five', 'freelancer25@example.com'),
(26, 'Freelancer Twenty-Six', 'freelancer26@example.com'),
(27, 'Freelancer Twenty-Seven', 'freelancer27@example.com'),
(28, 'Freelancer Twenty-Eight', 'freelancer28@example.com'),
(29, 'Freelancer Twenty-Nine', 'freelancer29@example.com'),
(30, 'Freelancer Thirty', 'freelancer30@example.com');


INSERT INTO Category (CategoryId, CategoryName, Subcategory) VALUES
(1, 'Web Development', 'Frontend'),
(2, 'Web Development', 'Backend'),
(3, 'Web Development', 'Full Stack'),
(4, 'Mobile Development', 'iOS'),
(5, 'Mobile Development', 'Android'),
(6, 'Design', 'UI/UX'),
(7, 'Design', 'Graphic Design'),
(8, 'Writing', 'Content Writing'),
(9, 'Writing', 'Technical Writing'),
(10, 'Marketing', 'Social Media');


INSERT INTO Projects (ProjectId, ClientId, ProjectName, Budget, Duration, Details, ProjectCategory, PjctSubcategory) VALUES
(1, 1, 'E-commerce Website', 5000.00, '3 months', 'Build a full e-commerce platform with payment integration', 'Web Development', 'Full Stack'),
(2, 2, 'Mobile App UI Design', 1200.00, '1 month', 'Design UI for a fitness tracking app', 'Design', 'UI/UX'),
(3, 3, 'Blog Content', 800.00, '2 weeks', 'Write 20 blog posts about technology trends', 'Writing', 'Content Writing'),
(4, 4, 'Social Media Campaign', 2000.00, '2 months', 'Manage social media for a new product launch', 'Marketing', 'Social Media'),
(5, 5, 'Inventory System', 3500.00, '2 months', 'Develop backend for inventory management', 'Web Development', 'Backend'),
(6, 6, 'Company Logo', 500.00, '1 week', 'Design a modern logo for a tech startup', 'Design', 'Graphic Design'),
(7, 7, 'iOS App Development', 6000.00, '3 months', 'Build a travel planning app for iOS', 'Mobile Development', 'iOS'),
(8, 8, 'Android Game', 4500.00, '2 months', 'Develop a simple mobile game for Android', 'Mobile Development', 'Android'),
(9, 9, 'Technical Documentation', 1500.00, '3 weeks', 'Write API documentation for a software product', 'Writing', 'Technical Writing'),
(10, 10, 'Website Redesign', 2500.00, '1 month', 'Redesign existing website with modern look', 'Web Development', 'Frontend'),
(11, 11, 'SEO Strategy', 1800.00, '6 weeks', 'Develop and implement SEO strategy', 'Marketing', 'Social Media'),
(12, 12, 'Database Optimization', 3000.00, '1 month', 'Optimize existing database structure', 'Web Development', 'Backend'),
(13, 13, 'Brand Identity', 1200.00, '2 weeks', 'Create complete brand identity package', 'Design', 'Graphic Design'),
(14, 14, 'React Native App', 5000.00, '2 months', 'Build cross-platform app with React Native', 'Mobile Development', 'iOS'),
(15, 15, 'Email Campaign', 900.00, '1 week', 'Create and send marketing email campaign', 'Marketing', 'Social Media'),
(16, 16, 'WordPress Website', 2000.00, '3 weeks', 'Build a WordPress site for small business', 'Web Development', 'Full Stack'),
(17, 17, 'User Research', 1500.00, '2 weeks', 'Conduct user research for new product', 'Design', 'UI/UX'),
(18, 18, 'White Paper', 1200.00, '3 weeks', 'Write technical white paper', 'Writing', 'Technical Writing'),
(19, 19, 'API Development', 4000.00, '1 month', 'Develop REST API for mobile app', 'Web Development', 'Backend'),
(20, 20, 'App Icon Design', 600.00, '1 week', 'Design app icons for mobile application', 'Design', 'Graphic Design');


INSERT INTO Skills (SkillId, FreelancerId, Subcategory, ProjectWorked) VALUES
(1, 1, 'Full Stack', 12),
(2, 2, 'UI/UX', 8),
(3, 3, 'Content Writing', 15),
(4, 4, 'Social Media', 10),
(5, 5, 'Backend', 20),
(6, 6, 'Graphic Design', 7),
(7, 7, 'iOS', 18),
(8, 8, 'Android', 14),
(9, 9, 'Technical Writing', 9),
(10, 10, 'Frontend', 11),
(11, 11, 'Social Media', 6),
(12, 12, 'Backend', 16),
(13, 13, 'Graphic Design', 13),
(14, 14, 'iOS', 10),
(15, 15, 'Social Media', 8),
(16, 16, 'Full Stack', 22),
(17, 17, 'UI/UX', 9),
(18, 18, 'Technical Writing', 7),
(19, 19, 'Backend', 18),
(20, 20, 'Graphic Design', 5),
(21, 21, 'Frontend', 14),
(22, 22, 'UI/UX', 11),
(23, 23, 'Content Writing', 8),
(24, 24, 'Social Media', 12),
(25, 25, 'Backend', 15),
(26, 26, 'Full Stack', 19),
(27, 27, 'iOS', 9),
(28, 28, 'Android', 13),
(29, 29, 'Graphic Design', 10),
(30, 30, 'UI/UX', 7);


INSERT INTO WorkingProjects (ProjectId, FreelancerId, ClientId, StartDate, ProjectCategory, WorkStatus, PayStatus) VALUES
(1, 1, 1, '2023-01-15', 'Web Development', 'In Progress', 'Pending'),
(2, 2, 2, '2023-02-01', 'Design', 'In Progress', 'Partial'),
(3, 3, 3, '2023-01-20', 'Writing', 'In Progress', 'Pending'),
(4, 4, 4, '2023-02-10', 'Marketing', 'In Progress', 'Paid'),
(5, 5, 5, '2023-01-25', 'Web Development', 'In Progress', 'Pending'),
(6, 6, 6, '2023-02-05', 'Design', 'In Progress', 'Paid'),
(7, 7, 7, '2023-01-30', 'Mobile Development', 'In Progress', 'Partial'),
(8, 8, 8, '2023-02-15', 'Mobile Development', 'In Progress', 'Pending'),
(9, 9, 9, '2023-01-18', 'Writing', 'In Progress', 'Paid'),
(10, 10, 10, '2023-02-08', 'Web Development', 'In Progress', 'Pending'),
(11, 11, 11, '2023-01-22', 'Marketing', 'In Progress', 'Partial'),
(12, 12, 12, '2023-02-12', 'Web Development', 'In Progress', 'Paid'),
(13, 13, 13, '2023-01-28', 'Design', 'In Progress', 'Pending'),
(14, 14, 14, '2023-02-18', 'Mobile Development', 'In Progress', 'Partial'),
(15, 15, 15, '2023-01-10', 'Marketing', 'In Progress', 'Paid');



INSERT INTO PaidProjects (ProjectId, FreelancerId, ClientId, Status) VALUES
(16, 16, 16, 'Completed'),
(17, 17, 17, 'Completed'),
(18, 18, 18, 'Completed'),
(19, 19, 19, 'Completed'),
(20, 20, 20, 'Completed'),
(1, 21, 1, 'Completed'),
(2, 22, 2, 'Completed'),
(3, 23, 3, 'Completed'),
(4, 24, 4, 'Completed'),
(5, 25, 5, 'Completed');

INSERT INTO Payment (PaymentId, ProjectId, FreelancerId, ClientId, Budget, WorkStatus, ReceiveStatus, DeveloperStatus, ClientPayStatus) VALUES
(1, 1, 1, 1, 5000.00, 'In Progress', 'Pending', 'Working', 'Not Paid'),
(2, 2, 2, 2, 1200.00, 'In Progress', 'Partial', 'Working', 'Partial'),
(3, 3, 3, 3, 800.00, 'In Progress', 'Pending', 'Working', 'Not Paid'),
(4, 4, 4, 4, 2000.00, 'In Progress', 'Received', 'Working', 'Paid'),
(5, 5, 5, 5, 3500.00, 'In Progress', 'Pending', 'Working', 'Not Paid'),
(6, 6, 6, 6, 500.00, 'In Progress', 'Received', 'Working', 'Paid'),
(7, 7, 7, 7, 6000.00, 'In Progress', 'Partial', 'Working', 'Partial'),
(8, 8, 8, 8, 4500.00, 'In Progress', 'Pending', 'Working', 'Not Paid'),
(9, 9, 9, 9, 1500.00, 'In Progress', 'Received', 'Working', 'Paid'),
(10, 10, 10, 10, 2500.00, 'In Progress', 'Pending', 'Working', 'Not Paid'),
(11, 16, 16, 16, 2000.00, 'Completed', 'Received', 'Completed', 'Paid'),
(12, 17, 17, 17, 1500.00, 'Completed', 'Received', 'Completed', 'Paid'),
(13, 18, 18, 18, 1200.00, 'Completed', 'Received', 'Completed', 'Paid'),
(14, 19, 19, 19, 4000.00, 'Completed', 'Received', 'Completed', 'Paid'),
(15, 20, 20, 20, 600.00, 'Completed', 'Received', 'Completed', 'Paid');


INSERT INTO Ranking (RankingId, FreelancerId, ClientId, ProjectId, Rating, Review) VALUES
(1, 16, 16, 16, 5, 'Excellent work, delivered on time and exceeded expectations!'),
(2, 17, 17, 17, 4, 'Good work, communication could be improved'),
(3, 18, 18, 18, 5, 'Perfect freelancer for technical writing projects'),
(4, 19, 19, 19, 4, 'Solid backend development skills'),
(5, 20, 20, 20, 3, 'Good design work but missed some deadlines'),
(6, 21, 1, 1, 5, 'Amazing full stack developer, highly recommended'),
(7, 22, 2, 2, 4, 'Great UI design skills'),
(8, 23, 3, 3, 5, 'Content was well-researched and engaging'),
(9, 24, 4, 4, 4, 'Effective social media campaign'),
(10, 25, 5, 5, 5, 'Backend work was flawless'),
(11, 1, 1, 1, 5, 'Continuing to do great work on our project'),
(12, 2, 2, 2, 4, 'Designs are creative and innovative'),
(13, 3, 3, 3, 5, 'Writer understands our tone perfectly'),
(14, 4, 4, 4, 4, 'Marketing strategy is generating good results'),
(15, 5, 5, 5, 5, 'Backend architecture is robust and scalable'),
(16, 6, 6, 6, 3, 'Logo design took several revisions'),
(17, 7, 7, 7, 5, 'iOS app development is top-notch'),
(18, 8, 8, 8, 4, 'Game development skills are impressive'),
(19, 9, 9, 9, 5, 'Technical documentation is thorough and clear'),
(20, 10, 10, 10, 4, 'Frontend work is clean and responsive');


-- WorkingProjects data with proper Oracle date formatting
INSERT INTO WorkingProjects (ProjectId, FreelancerId, ClientId, StartDate, ProjectCategory, WorkStatus, PayStatus) VALUES
(1, 1, 1, TO_DATE('2023-01-15', 'YYYY-MM-DD'), 'Web Development', 'In Progress', 'Pending'),
(2, 2, 2, TO_DATE('2023-02-01', 'YYYY-MM-DD'), 'Design', 'In Progress', 'Partial'),
(3, 3, 3, TO_DATE('2023-01-20', 'YYYY-MM-DD'), 'Writing', 'In Progress', 'Pending'),
(4, 4, 4, TO_DATE('2023-02-10', 'YYYY-MM-DD'), 'Marketing', 'In Progress', 'Paid'),
(5, 5, 5, TO_DATE('2023-01-25', 'YYYY-MM-DD'), 'Web Development', 'In Progress', 'Pending'),
(6, 6, 6, TO_DATE('2023-02-05', 'YYYY-MM-DD'), 'Design', 'In Progress', 'Paid'),
(7, 7, 7, TO_DATE('2023-01-30', 'YYYY-MM-DD'), 'Mobile Development', 'In Progress', 'Partial'),
(8, 8, 8, TO_DATE('2023-02-15', 'YYYY-MM-DD'), 'Mobile Development', 'In Progress', 'Pending'),
(9, 9, 9, TO_DATE('2023-01-18', 'YYYY-MM-DD'), 'Writing', 'In Progress', 'Paid'),
(10, 10, 10, TO_DATE('2023-02-08', 'YYYY-MM-DD'), 'Web Development', 'In Progress', 'Pending'),
(11, 11, 11, TO_DATE('2023-01-22', 'YYYY-MM-DD'), 'Marketing', 'In Progress', 'Partial'),
(12, 12, 12, TO_DATE('2023-02-12', 'YYYY-MM-DD'), 'Web Development', 'In Progress', 'Paid'),
(13, 13, 13, TO_DATE('2023-01-28', 'YYYY-MM-DD'), 'Design', 'In Progress', 'Pending'),
(14, 14, 14, TO_DATE('2023-02-18', 'YYYY-MM-DD'), 'Mobile Development', 'In Progress', 'Partial'),
(15, 15, 15, TO_DATE('2023-01-10', 'YYYY-MM-DD'), 'Marketing', 'In Progress', 'Paid');



-- 1. Get all active projects with their clients
SELECT p.ProjectId, p.ProjectName, c.UserName AS ClientName, p.Budget, p.Duration
FROM Projects p
JOIN Client c ON p.ClientId = c.ClientId
WHERE p.ProjectId IN (SELECT ProjectId FROM WorkingProjects);

-- 2. Find freelancers with specific skills
SELECT f.FreelancerId, f.UserName, s.Subcategory AS Skill, s.ProjectWorked AS Experience
FROM Freelancer f
JOIN Skills s ON f.FreelancerId = s.FreelancerId
WHERE s.Subcategory = 'Web Development'
ORDER BY s.ProjectWorked DESC;

-- 3. Calculate average ratings for freelancers
SELECT f.FreelancerId, f.UserName, AVG(r.Rating) AS AvgRating, COUNT(r.RankingId) AS ReviewCount
FROM Freelancer f
LEFT JOIN Ranking r ON f.FreelancerId = r.FreelancerId
GROUP BY f.FreelancerId, f.UserName
ORDER BY AvgRating DESC;



-- 4. Monthly project statistics
SELECT 
    TO_CHAR(wp.StartDate, 'YYYY-MM') AS Month,
    COUNT(*) AS ProjectsStarted,
    SUM(p.Budget) AS TotalBudget,
    AVG(p.Budget) AS AvgBudget
FROM WorkingProjects wp
JOIN Projects p ON wp.ProjectId = p.ProjectId
GROUP BY TO_CHAR(wp.StartDate, 'YYYY-MM')
ORDER BY Month;

-- 5. Client spending analysis
SELECT 
    c.ClientId, 
    c.UserName,
    COUNT(p.ProjectId) AS TotalProjects,
    SUM(p.Budget) AS TotalSpent,
    MAX(p.Budget) AS HighestProject
FROM Client c
LEFT JOIN Projects p ON c.ClientId = p.ClientId
GROUP BY c.ClientId, c.UserName
ORDER BY TotalSpent DESC;




-- 1. Procedure to assign a freelancer to a project
CREATE OR REPLACE PROCEDURE AssignFreelancerToProject(
    p_ProjectId IN INT,
    p_FreelancerId IN INT,
    p_Result OUT VARCHAR2
) AS
    v_ClientId INT;
    v_Category VARCHAR2(50);
BEGIN
   
    SELECT ClientId, ProjectCategory INTO v_ClientId, v_Category
    FROM Projects WHERE ProjectId = p_ProjectId;
    
   
    IF v_ClientId IS NULL THEN
        p_Result := 'Error: Project not found';
        RETURN;
    END IF;
    
    -- Check if freelancer has matching skill
    DECLARE
        v_SkillMatch NUMBER;
    BEGIN
        SELECT COUNT(*) INTO v_SkillMatch
        FROM Skills
        WHERE FreelancerId = p_FreelancerId AND Subcategory = v_Category;
        
        IF v_SkillMatch = 0 THEN
            p_Result := 'Error: Freelancer lacks required skills';
            RETURN;
        END IF;
    END;
    
    
    -- Assign to working projects
    INSERT INTO WorkingProjects
    VALUES (p_ProjectId, p_FreelancerId, v_ClientId, SYSDATE, v_Category, 'Assigned', 'Pending');
    
    p_Result := 'Freelancer successfully assigned to project';
EXCEPTION
    WHEN OTHERS THEN
        p_Result := 'Error: ' || SQLERRM;
END;
/

-- 2. Procedure to complete a project and process payment
CREATE OR REPLACE PROCEDURE CompleteProject(
    p_ProjectId IN INT,
    p_FreelancerId IN INT,
    p_Rating IN INT,
    p_Review IN VARCHAR2,
    p_Result OUT VARCHAR2
) AS
    v_ClientId INT;
    v_Budget NUMBER(10,2);
BEGIN
    -- Get project details
    SELECT p.ClientId, p.Budget INTO v_ClientId, v_Budget
    FROM Projects p
    JOIN WorkingProjects wp ON p.ProjectId = wp.ProjectId
    WHERE p.ProjectId = p_ProjectId AND wp.FreelancerId = p_FreelancerId;
    
    IF v_ClientId IS NULL THEN
        p_Result := 'Error: Project assignment not found';
        RETURN;
    END IF;
    
    -- Move to paid projects
    INSERT INTO PaidProjects VALUES (p_ProjectId, p_FreelancerId, v_ClientId, 'Completed');
    
    -- Record payment
    INSERT INTO Payment VALUES (
        PaymentSeq.NEXTVAL, p_ProjectId, p_FreelancerId, v_ClientId, v_Budget,
        'Completed', 'Received', 'Completed', 'Paid'
    );
    
    -- Add rating
    INSERT INTO Ranking VALUES (
        RankingSeq.NEXTVAL, p_FreelancerId, v_ClientId, p_ProjectId, p_Rating, p_Review
    );
    
    -- Remove from working projects
    DELETE FROM WorkingProjects 
    WHERE ProjectId = p_ProjectId AND FreelancerId = p_FreelancerId;
    
    p_Result := 'Project completed and payment processed successfully';
EXCEPTION
    WHEN OTHERS THEN
        p_Result := 'Error: ' || SQLERRM;
END;
/


-- 3. Generate freelancer performance report
CREATE OR REPLACE PROCEDURE GenerateFreelancerReport(
    p_FreelancerId IN INT,
    p_Report OUT SYS_REFCURSOR
) AS
BEGIN
    OPEN p_Report FOR
    SELECT 
        f.UserName,
        f.Email_id,
        COUNT(wp.ProjectId) AS ActiveProjects,
        COUNT(pp.ProjectId) AS CompletedProjects,
        AVG(r.Rating) AS AvgRating,
        SUM(p.Budget) AS TotalEarnings
    FROM Freelancer f
    LEFT JOIN WorkingProjects wp ON f.FreelancerId = wp.FreelancerId
    LEFT JOIN PaidProjects pp ON f.FreelancerId = pp.FreelancerId
    LEFT JOIN Ranking r ON f.FreelancerId = r.FreelancerId
    LEFT JOIN Projects p ON pp.ProjectId = p.ProjectId
    WHERE f.FreelancerId = p_FreelancerId
    GROUP BY f.UserName, f.Email_id;
END;
/

-- 4. Generate client project history
CREATE OR REPLACE PROCEDURE GenerateClientReport(
    p_ClientId IN INT,
    p_Report OUT SYS_REFCURSOR
) AS
BEGIN
    OPEN p_Report FOR
    SELECT 
        p.ProjectId,
        p.ProjectName,
        p.Budget,
        p.Duration,
        CASE 
            WHEN wp.ProjectId IS NOT NULL THEN 'In Progress'
            WHEN pp.ProjectId IS NOT NULL THEN 'Completed'
            ELSE 'Not Started'
        END AS Status,
        f.UserName AS FreelancerName,
        r.Rating,
        r.Review
    FROM Projects p
    LEFT JOIN WorkingProjects wp ON p.ProjectId = wp.ProjectId
    LEFT JOIN PaidProjects pp ON p.ProjectId = pp.ProjectId
    LEFT JOIN Freelancer f ON wp.FreelancerId = f.FreelancerId OR pp.FreelancerId = f.FreelancerId
    LEFT JOIN Ranking r ON p.ProjectId = r.ProjectId
    WHERE p.ClientId = p_ClientId
    ORDER BY p.ProjectId;
END;
/

-- 1. Trigger to validate project budget
CREATE OR REPLACE TRIGGER ValidateProjectBudget
BEFORE INSERT OR UPDATE ON Projects
FOR EACH ROW
BEGIN
    IF :NEW.Budget <= 0 THEN
        RAISE_APPLICATION_ERROR(-20001, 'Budget must be greater than zero');
    END IF;
END;
/
CREATE OR REPLACE TRIGGER UpdateFreelancerRating
AFTER INSERT ON Ranking
FOR EACH ROW
DECLARE
    v_email VARCHAR2(100);
BEGIN
    -- Just get the email (no query on Ranking table)
    SELECT Email_id INTO v_email 
    FROM Freelancer 
    WHERE FreelancerId = :NEW.FreelancerId;
    
    -- Update using the new value only (not calculating average)
    UPDATE Users
    SET Rating = :NEW.Rating
    WHERE Email_id = v_email;
END;
/
-- 2. Trigger to update freelancer rating when new review is added


--PROCEDURE1
VARIABLE result VARCHAR2(100);

EXEC AssignFreelancerToProject(1, 5, :result);


PRINT result;


INSERT INTO Users (Email_id, Phone, Password, Rating, Role)
VALUES ('freelancer_web@example.com', '5551234567', 'securepass', 4.5, 'Freelancer');

-
INSERT INTO Freelancer (FreelancerId, UserName, Email_id)
VALUES (101, 'John WebDev', 'freelancer_web@example.com');


INSERT INTO Skills (SkillId, FreelancerId, Subcategory, ProjectWorked)
VALUES (1001, 101, 'Web Development', 5);  -- Must match project category

INSERT INTO Projects (ProjectId, ClientId, ProjectName, Budget, Duration, Details, ProjectCategory, PjctSubcategory)
VALUES (201, 1, 'Company Website Redesign', 5000.00, '2 months', 'Need full website redesign', 'Web Development', 'Frontend');



VARIABLE assign_result VARCHAR2(200);


EXEC AssignFreelancerToProject(201, 101, :assign_result);


PRINT assign_result;


SELECT * FROM WorkingProjects WHERE ProjectId = 201;



-- PROCEDURE2
VARIABLE complete_result VARCHAR2(200);

-- Step 2: Execute (ProjectID=1, FreelancerID=5, Rating=5, Review="Great work!")
EXEC CompleteProject(1, 5, 5, 'Great work!', :complete_result);

-- Step 3: Check output
PRINT complete_result;



SELECT * FROM PaidProjects WHERE ProjectId = 1;


--PROCEDURE3

VARIABLE freelancer_report REFCURSOR;
EXEC GenerateFreelancerReport(5, :freelancer_report);
PRINT freelancer_report;


--PROCEDURE4CLIENTREPORT


--TRIGGER1

INSERT INTO Projects VALUES (100, 1, 'Invalid Project', -500, '1 month', 'Test', 'Web', 'Frontend');

--TRIGGER2
-- Step 1: Check current rating (before update)
SELECT Rating FROM Users WHERE Email_id = (SELECT Email_id FROM Freelancer WHERE FreelancerId = 5);

-- Step 2: Add a new rating (Rating=5)
INSERT INTO Ranking VALUES (50, 5, 1, 1, 3, 'Perfect work!');

-- Step 3: Check if the Users table updated
SELECT Rating FROM Users WHERE Email_id = (SELECT Email_id FROM Freelancer WHERE FreelancerId = 5);