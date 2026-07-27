package ai;

import java.util.List;

import model.Donor;

public class RecommendationEngine {

    public Donor recommendDonor(
            String patientBloodGroup,
            String city,
            List<Donor> donors){

        for(Donor donor : donors){

            if(donor.getAvailability().equalsIgnoreCase("Available")){

                if(BloodCompatibility.isCompatible(
                        donor.getBloodGroup(),
                        patientBloodGroup)){

                    if(donor.getCity().equalsIgnoreCase(city)){

                        return donor;

                    }

                }

            }

        }

        for(Donor donor : donors){

            if(donor.getAvailability().equalsIgnoreCase("Available")){

                if(BloodCompatibility.isCompatible(
                        donor.getBloodGroup(),
                        patientBloodGroup)){

                    return donor;

                }

            }

        }

        return null;

    }

}