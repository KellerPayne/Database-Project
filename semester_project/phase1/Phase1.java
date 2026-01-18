// Keller Payne
import java.io.BufferedReader;
import java.io.BufferedWriter;
import java.io.FileReader;
import java.io.FileWriter;
import java.io.IOException;

public class Phase1 {
	public static void main(String[] args) throws IOException {	// main throws IOException to cover any missed IOExceptions in code
		String fileName = "phase1_fall2025.txt";	// input file as found in working directory
		String outputFileName = "phase1_output.txt";	// decalre output file
		BufferedReader reader = new BufferedReader(new FileReader(fileName));	// declare BufferedReader to read file with new FileReader
		BufferedWriter writer = new BufferedWriter(new FileWriter(outputFileName));	// declare BufferedWriter to write output file with new FileWriter
		try {		// try/catch block since I'm using a BufferedReader and Writer
			String line;	// decalre a new variable to hold each line from input file
			while ((line = reader.readLine()) != null) {	// while there's still information coming in from the input
				String[] parts = line.split(",");	// add that info to an array, splitting each line up at commas
				StringBuilder output = new StringBuilder();	// declare a new StringBuilder to be able to output strings formatted the way I want them
				for (int i = 0; i < parts.length; i++) {	// while i is less than the length of parts
					String value = parts[i].trim();	// remove whitespace for each value stored at i in parts
					try {	// another try/catch block since I am using parseInt and it can throw an exception
						Integer.parseInt(value);	// try to parse value as an integer
						output.append("Integer");	// if that succeeds, add "Integer" to the output line being created with StringBuilder
					} catch (NumberFormatException error1) { // catch NumberFormatException if value can't be parsed as an integer
						try { // nested try since I'm using parseFloat
							Float.parseFloat(value);	// try to parse value as a float
							output.append("Float");		// if that works, add "Float" to the output line being created with StringBuilder
						} catch (NumberFormatException error2) { // catch NumberFormatException if value can't be parsed as a Float
							output.append("String"); // if the code reaches this point, we are to assume the value is a String, thus String is added to the output line
						}
					}

					if (i < parts.length -1) {	// if statement to check if I is less than one less than the length of parts
						output.append(", "); // if it is, add a , to the end since this is the end of the line
					}
				}
				writer.write(output.toString());	// writes the output created with the StringBuilder to the new file
				writer.newLine();	// sets the next bit of information to be written on a new line
			}
		} catch (IOException e) {		// catches an IOException if there's an issue with writing to the file
			System.out.println("Error: " + e.getMessage());	// prints an error message to console
		} finally {		// finally block to close reader and writer using a try/catch block
			try {
				reader.close();
				writer.close();
			} catch (IOException e) {
				System.out.println("Error closing reader or writer " + e.getMessage());
			}
		}
	}
}