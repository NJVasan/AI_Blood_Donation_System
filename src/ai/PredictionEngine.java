package ai;

import model.Inventory;

public class PredictionEngine {

    public String predict(Inventory inventory){

        if(inventory.getUnits()<10){

            return "Critical Stock";

        }

        if(inventory.getUnits()<30){

            return "Running Low";

        }

        if(inventory.getUnits()<60){

            return "Moderate";

        }

        return "Healthy";

    }

}