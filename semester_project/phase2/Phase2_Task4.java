// Keller Payne
import java.io.*;
import java.util.*;

public class Phase2_Task4 {

	public static List<String> question9(List<Nurse> nurseList, List<Bed> bedList){
		List<String> results = new ArrayList<>();

		for (int i = 0; i < nurseList.size(); i++) {
			Nurse nurse = nurseList.get(i);
			boolean hasBed = false;

			for (int j = 0; j < bedList.size(); j++){
				Bed bed = bedList.get(j);

				if (bed.nurseID != null && bed.nurseID.trim().equals(nurse.id.trim())) {
					hasBed = true;
					break;
				}
			}

			if (hasBed) {
				boolean alreadyAdded = false;
				for (int k = 0; k < results.size(); k++) {
					if (results.get(k).equals(nurse.name)) {
						alreadyAdded = true;
						break;
					}
				}

				if (!alreadyAdded) {
					results.add(nurse.name);
				}
			}
		}

		return results;
	}


	public static Map<String, Integer> question10(List<Timecard> timecardList) {
		Map<String, Integer> hours = new HashMap<>();

		for (int i = 0; i < timecardList.size(); i++) {
			Timecard timecard = timecardList.get(i);
			if(hours.containsKey(timecard.physicianID)) {
				hours.put(timecard.physicianID, hours.get(timecard.physicianID) + timecard.hours);
			} else {
				hours.put(timecard.physicianID, timecard.hours);
			}
		}

		return hours;
	}


	public static void main(String[] args) {
		List<Nurse> nursesList = new ArrayList<>();
		List<Bed> bedList = new ArrayList<>();
		List<Timecard> timecardList = new ArrayList<>();

		try {
			BufferedReader nurseReader = new BufferedReader(new FileReader("nurse.txt"));
			BufferedReader bedReader = new BufferedReader(new FileReader("bed.txt"));
			BufferedReader timecardReader = new BufferedReader(new FileReader("timecard.txt"));
			String inputNurse;
			String inputBed;
			String inputTimecard;

			while ((inputNurse = nurseReader.readLine())!= null) {
				String[] nurseData = inputNurse.split(",");
				for (int i = 0; i < nurseData.length; i++) {
					nurseData[i] = nurseData[i].trim();
				}

				nursesList.add(new Nurse(nurseData[0], nurseData[1], Double.parseDouble(nurseData[2]), nurseData[3]));
			}

			while ((inputBed = bedReader.readLine())!= null) {
				String[] bedData = inputBed.split(",");
				for (int i = 0; i < bedData.length; i++) {
					bedData[i] = bedData[i].trim();
				}

				bedList.add(new Bed(bedData[0], bedData[1], bedData[2], bedData[3], bedData[4]));
			}

			while ((inputTimecard = timecardReader.readLine())!= null) {
				String[] timecardData = inputTimecard.split(",");
				for (int i = 0; i < timecardData.length; i++) {
					timecardData[i] = timecardData[i].trim();
				}
				timecardList.add(new Timecard(timecardData[0], timecardData[1], Integer.parseInt(timecardData[2].trim())));
			}
		} catch (IOException e) {
			System.out.println("Error: " + e.getMessage());
		}


		List<String> namesOfNurses = question9(nursesList, bedList);
		System.out.println("Nurses who monitor at least one bed: ");
		for (String name : namesOfNurses) {
			System.out.println(" -- " + name);
		}


		Map<String, Integer> hoursPhysiciansWorked = question10(timecardList);
		System.out.println("Hours worked by each physician: ");
		for (String id : hoursPhysiciansWorked.keySet()) {
			System.out.println("PhysicianID: " + id + " Total Hours: " + hoursPhysiciansWorked.get(id));
		}

	}

	static class Nurse {
		String id;
		String name;
		double salary;
		String supervisorID;

		public Nurse(String id, String name, double salary, String supervisorID) {
			this.id = id;
			this.name = name;
			this.salary = salary;
			this.supervisorID = supervisorID;
		}
	}

	static class Bed {
		String bedNumber;
		String roomNumber;
		String unit;
		String patientNumber;
		String nurseID;

		public Bed(String bedNumber, String roomNumber, String unit, String patientNumber, String nurseID) {
			this.bedNumber = bedNumber;
			this.roomNumber = roomNumber;
			this.unit = unit;
			this.patientNumber = patientNumber;
			this.nurseID = nurseID;
		}
	}

	static class Timecard {
		String physicianID;
		String date;
		int hours;

		public Timecard(String physicianID, String date, int hours) {
			this.physicianID = physicianID;
			this.date = date;
			this.hours = hours;
		}
	}
}