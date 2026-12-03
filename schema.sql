IF OBJECT_ID('pulokhma.Route', 'U') IS NULL
CREATE TABLE Route (
    route_number        VARCHAR(10) NOT NULL,
    route_destination   VARCHAR(100) NOT NULL,
    route_name          VARCHAR(100) NOT NULL,
    PRIMARY KEY (route_number, route_destination)
);
GO

IF OBJECT_ID('pulokhma.Bus_Stop', 'U') IS NULL
CREATE TABLE Bus_Stop (
    stop_number INT         NOT NULL PRIMARY KEY,
    location    VARCHAR(60) NOT NULL
);
GO

IF OBJECT_ID('pulokhma.Date', 'U') IS NULL
CREATE TABLE [Date] (
    [date]      DATE        NOT NULL PRIMARY KEY,
    day_of_week VARCHAR(10) NOT NULL,
    is_holiday  BIT         NOT NULL
);
GO

IF OBJECT_ID('pulokhma.Route_Stop', 'U') IS NULL
CREATE TABLE Route_Stop (
    route_number        VARCHAR(10)     NOT NULL,
    route_destination   VARCHAR(100)    NOT NULL,
    sequence_number     INT             NOT NULL,
    stop_number         INT             NOT NULL,
    PRIMARY KEY (route_number, route_destination, sequence_number),
    FOREIGN KEY (route_number, route_destination) REFERENCES Route(route_number, route_destination),
    FOREIGN KEY (stop_number) REFERENCES Bus_Stop(stop_number)
);
GO

IF OBJECT_ID('pulokhma.Weather', 'U') IS NULL
CREATE TABLE Weather (
    observation_time    DATETIME2(0)    NOT NULL PRIMARY KEY,
    [date]              DATE            NOT NULL REFERENCES [Date]([date]),
    temperature         DECIMAL(4,1) NULL,
    dew_point           DECIMAL(4,1) NULL,
    wind_chill          DECIMAL(4,1) NULL,
    precip_amount       DECIMAL(5,1) NULL,
    wind_speed          DECIMAL(5,1) NULL,
    visibility          DECIMAL(4,1) NULL,
    weather_type        VARCHAR(60)  NULL
);
GO

IF OBJECT_ID('pulokhma.Stop_Event', 'U') IS NULL
CREATE TABLE Stop_Event (
    event_id            BIGINT          NOT NULL PRIMARY KEY,
    schedule_time       DATETIME2(0)    NOT NULL,
    schedule_type       VARCHAR(10)     NOT NULL CHECK (schedule_type IN ('Weekday', 'Saturday', 'Sunday')),
    route_number        VARCHAR(10)     NOT NULL,
    route_destination   VARCHAR(100)    NOT NULL,
    sequence_number     INT             NOT NULL,
    [date]              DATE            NOT NULL REFERENCES [Date]([date]),
    observation_time    DATETIME2(0)    NOT NULL REFERENCES Weather(observation_time),
    FOREIGN KEY (route_number, route_destination, sequence_number) REFERENCES Route_Stop(route_number, route_destination, sequence_number)
);
GO

IF OBJECT_ID('pulokhma.Performance_Event', 'U') IS NULL
CREATE TABLE Performance_Event (
    event_id  BIGINT NOT NULL PRIMARY KEY REFERENCES Stop_Event(event_id),
    deviation INT    NOT NULL
);
GO

IF OBJECT_ID('pulokhma.Pass_Up_Event', 'U') IS NULL
CREATE TABLE Pass_Up_Event (
    event_id  BIGINT NOT NULL PRIMARY KEY REFERENCES Stop_Event(event_id),
    pass_up_type    VARCHAR(100) NOT NULL CHECK (pass_up_type IN ('Bus Full', 'Wheelchair Accommodation'))
);
GO