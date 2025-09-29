Use Master
Go

If Exists (Select * from sys.databases where name = 'AdoptPets')
DROP DATABASE AdoptPets
Go

Create Database AdoptPets
Go

Use AdoptPets
Go

CREATE TABLE Area
(
	LocationID int Identity (1,1) Primary Key Not Null,
	LocationName varchar (20) not null
)
GO

INSERT INTO Area VALUES ('Gauteng')
INSERT INTO Area VALUES ('Limpopo')
INSERT INTO Area VALUES ('Mpumalanga')
INSERT INTO Area VALUES ('North West')
INSERT INTO Area VALUES ('Kwa-Zulu Natal')
INSERT INTO Area VALUES ('Western Cape')
INSERT INTO Area VALUES ('Eastern Cape')
INSERT INTO Area VALUES ('Free State')
INSERT INTO Area VALUES ('Northern Cape')
GO


CREATE TABLE PetStatus
(
	StatusID int Identity (1,1) Primary Key Not Null,
	Status varchar (20) not null
)
GO

INSERT INTO PetStatus VALUES ('Adopted')
INSERT INTO PetStatus VALUES ('Available')
GO

CREATE TABLE PetType
(
    TypeID INT IDENTITY(1,1) PRIMARY KEY,
    TypeName VARCHAR(50) NOT NULL
);

INSERT INTO PetType (TypeName) VALUES ('Dog');
INSERT INTO PetType (TypeName) VALUES ('Cat');


CREATE TABLE Breed
(
    BreedID INT IDENTITY(1,1) PRIMARY KEY,
    BreedName VARCHAR(50) NOT NULL,
    TypeID INT NOT NULL FOREIGN KEY REFERENCES PetType(TypeID)
);
GO

INSERT INTO Breed (BreedName, TypeID) VALUES ('Dalmation', 1); 
INSERT INTO Breed (BreedName, TypeID) VALUES ('Beagle', 1); 
INSERT INTO Breed (BreedName, TypeID) VALUES ('German Shepherd', 1);
INSERT INTO Breed (BreedName, TypeID) VALUES ('Siamese', 2);
INSERT INTO Breed (BreedName, TypeID) VALUES ('Persian', 2);
INSERT INTO Breed (BreedName, TypeID) VALUES ('Maine Coon', 2);
INSERT INTO Breed (BreedName, TypeID) VALUES ('British Shorthair', 2);
INSERT INTO Breed (BreedName, TypeID) VALUES ('Labrador', 1);
INSERT INTO Breed (BreedName, TypeID) VALUES ('Bengal', 2);
INSERT INTO Breed (BreedName, TypeID) VALUES ('Boxer', 1);
INSERT INTO Breed (BreedName, TypeID) VALUES ('Dachshund', 1);
INSERT INTO Breed (BreedName, TypeID) VALUES ('Ragdoll', 2);
INSERT INTO Breed (BreedName, TypeID) VALUES ('Bulldog', 1);
INSERT INTO Breed (BreedName, TypeID) VALUES ('Sphynx', 2);
INSERT INTO Breed (BreedName, TypeID) VALUES ('Rottweiler', 1);
INSERT INTO Breed (BreedName, TypeID) VALUES ('Scottish Fold', 2);
INSERT INTO Breed (BreedName, TypeID) VALUES ('Golden Retriever', 1);

CREATE TABLE OwnerDetails
(
	OwnerID int Identity (1,1) Primary Key Not Null,
	FullName varchar (20) not null, 
	Phone varchar (10) not null,
)
GO

INSERT INTO OwnerDetails VALUES ('Jessica Gumede', '0628843604')
INSERT INTO OwnerDetails VALUES ('Lerato Mokoena', '0712345678')
INSERT INTO OwnerDetails VALUES ('Thabo Nkosi', '0829988776')
INSERT INTO OwnerDetails VALUES ('Sibusiso Dlamini', '0791122334')
INSERT INTO OwnerDetails VALUES ('Amanda Gordon', '0834455667')
INSERT INTO OwnerDetails VALUES ('Pieter van der Merwe', '0723344556')
INSERT INTO OwnerDetails VALUES ('Amy Smith', '0845566778')
INSERT INTO OwnerDetails VALUES ('Naledi Khumalo', '0812233445');
INSERT INTO OwnerDetails VALUES ('Sipho Mthethwa', '0729988776');
INSERT INTO OwnerDetails VALUES ('Thandiwe Zulu', '0831122334');
INSERT INTO OwnerDetails VALUES ('Riaan Botha', '0795566778');
INSERT INTO OwnerDetails VALUES ('Emily van Wyk', '0843344556');
INSERT INTO OwnerDetails VALUES ('Karabo Molefe', '0714455667');
INSERT INTO OwnerDetails VALUES ('Daniel Jacobs', '0823344556');
INSERT INTO OwnerDetails VALUES ('Lindiwe Motsoaledi', '0839988776');
INSERT INTO OwnerDetails VALUES ('Jason Petersen', '0726677889');
INSERT INTO OwnerDetails VALUES ('Rebecca Daniels', '0815566778');

GO


CREATE TABLE PetList
(
	PetID int Identity (1,1) Primary Key Not Null,
	PetName varchar (20) not null, 
	Gender varchar (10) not null,
	Age int not null,
	WeightinKG decimal(10, 2) not null,
    BreedID INT NOT NULL FOREIGN KEY REFERENCES Breed(BreedID),
	LocationID int FOREIGN KEY references Area(LocationID),
	Story varchar (255) not null, 
	OwnerID int FOREIGN KEY references OwnerDetails(OwnerID),
	StatusID int FOREIGN KEY references PetStatus(StatusID)
)
GO

INSERT INTO PetList (PetName, Gender, Age, WeightInKG, BreedID, LocationID, Story, StatusID, OwnerID) VALUES
('Charlie', 'Male', 4, 3.5, 1, 1, 'We are moving to the Free State, and cannot take care of Charlie anymore. He is a well behaved dog, looking for a home', 2, 2),
('Bella', 'Female', 2, 2.1, 4, 2, 'Bella is playful and loves cuddles. She is looking for a loving family.', 2, 1),
('Max', 'Male', 5, 4.8, 2, 3, 'Max is friendly and enjoys walks in the park.', 2, 2),
('Luna', 'Female', 3, 3.0, 5, 4, 'Luna is calm and loves quiet environments.', 2, 2),
('Rocky', 'Male', 6, 7.2, 3, 5, 'Rocky is energetic and needs a home with space to run.', 2, 2),
('Milo', 'Male', 1, 1.5, 6, 6, 'Milo is a curious kitten, perfect for a first-time cat owner.', 2, 1),
('Daisy', 'Female', 4, 3.8, 1, 7, 'Daisy loves people and gets along with other dogs.', 2, 2),
('Oliver', 'Male', 3, 2.4, 7, 3, 'Oliver is playful and enjoys interactive toys.', 2, 2),
('Sadie', 'Female', 5, 5.1, 8, 4, 'Sadie is very loyal and loves swimming.', 2, 1),
('Simba', 'Male', 2, 3.0, 9, 5, 'Simba is energetic and loves climbing and exploring.', 2, 2),
('Lucy', 'Female', 7, 4.0, 10, 6, 'Lucy is gentle with children and loves attention.', 2, 4),
('Miggy Jr.', 'Male', 1, 1.8, 11, 7, 'Miggy Jr. is a small and curious puppy, full of energy.', 2, 2),
('Mochi', 'Female', 2, 2.2, 12, 8, 'Mochi is affectionate and loves to snuggle.', 2, 1),
('Buster', 'Male', 4, 6.0, 13, 9, 'Buster is calm, loving, and great with kids.', 2, 2),
('Cleo', 'Female', 3, 3.1, 14, 10, 'Cleo is very curious and enjoys attention.', 2, 2),
('Zeus', 'Male', 6, 8.5, 15, 1, 'Zeus is strong, loyal, and needs an experienced owner.', 2, 1),
('Nala', 'Female', 2, 2.7, 16, 6, 'Nala is playful and loves being around people.', 2, 1);

GO
