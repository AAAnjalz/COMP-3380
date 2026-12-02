
package ca.umanitoba.transit;

import java.nio.file.Paths;
import java.sql.Connection;

public class Main {

    public static void main(String[] args) throws Exception {

        try (Connection connection =
                     DatabaseConnection.getConnection()) {

            System.out.println("Connected to SQL Server!");

            System.out.println(
                    "Starting Pass_Up_Event table import...");

            CsvImporter.importPassUpEvents(
                    connection,
                    Paths.get("data", "pass_up.csv"));
        }

        System.out.println("Program finished.");
    }
}

