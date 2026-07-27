package ai;

public class EmergencyPriority {

    public int calculatePriority(

            int units,

            boolean stockAvailable,

            boolean rareBlood){

        int score = 0;

        score += units * 15;

        if(!stockAvailable){

            score += 30;

        }

        if(rareBlood){

            score += 20;

        }

        return Math.min(score,100);

    }

    public String priorityLabel(int score){

        if(score>=80)
            return "Critical";

        if(score>=60)
            return "High";

        if(score>=40)
            return "Medium";

        return "Low";

    }

}