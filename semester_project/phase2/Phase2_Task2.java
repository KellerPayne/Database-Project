// Keller Payne

import java.io.*;
import java.util.Scanner;

public class Phase2_Task2 {
	String tableName;
	String inputFile;
	String outputFile;
	boolean wasSuccessful;

	public Phase2_Task2() {
		this.wasSuccessful = false;
	}

	public void setNames(String name) {
		this.tableName = name;
		this.inputFile = name + ".txt";
		this.outputFile = name + ".sql";
	}

	public void getTableName() {
		Scanner inputReader = new Scanner(System.in);
		String input = "";

		while (input.isEmpty()) {
			System.out.println("Please enter the file name: ");
			input = inputReader.nextLine().trim();

			if (input.isEmpty()) {
				System.out.println("File name cannot be empty. Please enter the file name: ");
				input = inputReader.nextLine().trim();
			}
		}
		setNames(input);
	}

	public boolean isInteger(String value) {
		try {
			Integer.parseInt(value);
			return true;
		} catch (NumberFormatException e) {
			return false;
		}
	}

	public boolean isFloat(String value) {
		try {
			Float.parseFloat(value);
			return true;
		} catch (NumberFormatException e) {
			return false;
		}
	}

	public String formatQuotes(String value) {
		return value.replace("'", "''");
	}

	public String formatInput(String value) {
		if (value.equalsIgnoreCase("NULL") || value.isEmpty()) {
			return "NULL";
		} else if (isInteger(value)) {
			return value;
		} else if (isFloat(value)) {
			return value;
		} else {
			return "'" + formatQuotes(value) + "'";
		}
	}

	public void createSQL() {
		BufferedReader inputReader = null; 
		BufferedWriter outputWriter = null; 
		
		try {
			
			inputReader = new BufferedReader(new FileReader(inputFile));
			outputWriter = new BufferedWriter(new FileWriter(outputFile));

			System.out.println("Processing file: " + inputFile);

			String inputLine;

			while ((inputLine = inputReader.readLine()) != null) {
				String[] sections = inputLine.split(",");
				StringBuilder dataToInsert = new StringBuilder();

				dataToInsert.append("INSERT INTO ").append(tableName).append(" VALUES (");

				for (int i = 0; i < sections.length; i++) {
					String rawValue = sections[i].trim();
					String formattedSection = formatInput(rawValue);

					dataToInsert.append(formattedSection);

					if (i < sections.length - 1) {
						dataToInsert.append(", ");
					} 
				}

				dataToInsert.append(");");
				outputWriter.write(dataToInsert.toString());
				outputWriter.newLine();
			}

			outputWriter.newLine();
			outputWriter.write("COMMIT;");
			outputWriter.newLine();
			outputWriter.flush();
			System.out.println("SQL file created successfully! File name is: " + outputFile);
			wasSuccessful = true;
			nextTable();

		} catch (FileNotFoundException e) {
			System.out.println("Input file not found: " + inputFile);
			wasSuccessful = false;
		} catch (IOException e) {
			System.out.println("Error: " + e.getMessage());
			wasSuccessful = false;
		} finally {
			try {
				if (inputReader != null) {
					inputReader.close();
				}

				if (outputWriter != null) {
					outputWriter.close();
				}
			} catch (IOException e) {
				System.out.println("Error: " + e.getMessage());
			}
		}
	}

	public void nextTable() {
		Scanner scanner = new Scanner(System.in);
		String input;
		System.out.println("Do you wish to continue? Enter 'y' for yes or 'n' for no.");
		input = scanner.nextLine().trim();

		if (input.equals("y")) {
			wasSuccessful = false;
			getTableName();
			createSQL();
		} else if (input.equals("n")) {
			System.out.println("Program closing.");
			System.exit(0);
		} else {
			System.out.println("Please enter a valid response: ");
			input = scanner.nextLine().trim();
		}

	}

	public static void main(String[] args) {

		String userInput = "";
		

		if (args.length > 0) {
			userInput = args[0];
		}

		Phase2_Task2 converter = new Phase2_Task2();

		if (userInput.isEmpty()) {
			converter.getTableName();
		} else {
			converter.setNames(userInput);
		}



		converter.createSQL();
	}
}