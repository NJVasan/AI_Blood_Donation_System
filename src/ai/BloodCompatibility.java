package ai;

import java.util.HashMap;
import java.util.Map;

public class BloodCompatibility {

    private static final Map<String, String[]> compatibility = new HashMap<>();

    static {

        compatibility.put("O-", new String[]{"O-"});

        compatibility.put("O+", new String[]{"O-","O+"});

        compatibility.put("A-", new String[]{"O-","A-"});

        compatibility.put("A+", new String[]{"O-","O+","A-","A+"});

        compatibility.put("B-", new String[]{"O-","B-"});

        compatibility.put("B+", new String[]{"O-","O+","B-","B+"});

        compatibility.put("AB-", new String[]{
                "O-","A-","B-","AB-"
        });

        compatibility.put("AB+", new String[]{
                "O-","O+",
                "A-","A+",
                "B-","B+",
                "AB-","AB+"
        });

    }

    public static boolean isCompatible(String donor, String patient){

        String[] list = compatibility.get(patient);

        if(list==null)
            return false;

        for(String bg : list){

            if(bg.equalsIgnoreCase(donor))
                return true;

        }

        return false;

    }

}