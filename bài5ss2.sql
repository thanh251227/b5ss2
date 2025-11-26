CREATE TABLE Event (
    EventID INT PRIMARY KEY,
    EventName VARCHAR(255),
    EventDate DATE,
    Location VARCHAR(255),
    Budget DECIMAL(15,2)
);

CREATE TABLE Attendee (
    AttendeeID INT PRIMARY KEY,
    AttendeeName VARCHAR(255),
    Email VARCHAR(255)
);

CREATE TABLE Sponsor (
    SponsorID INT PRIMARY KEY,
    SponsorName VARCHAR(255),
    SponsorshipAmount DECIMAL(15,2)
);

CREATE TABLE EventAttendee (
    EventID INT,
    AttendeeID INT,
    Role VARCHAR(50),
    PRIMARY KEY (EventID, AttendeeID),
    FOREIGN KEY (EventID) REFERENCES Event(EventID),
    FOREIGN KEY (AttendeeID) REFERENCES Attendee(AttendeeID)
);

CREATE TABLE EventSponsor (
    EventID INT,
    SponsorID INT,
    SpecificAmount DECIMAL(15,2),
    PRIMARY KEY (EventID, SponsorID),
    FOREIGN KEY (EventID) REFERENCES Event(EventID),
    FOREIGN KEY (SponsorID) REFERENCES Sponsor(SponsorID)
);
