package model;

public class Inventory {

    private int inventoryId;
    private String bloodGroup;
    private int units;
    private String lastUpdated;

    public Inventory() {
    }

    public Inventory(int inventoryId, String bloodGroup, int units, String lastUpdated) {
        this.inventoryId = inventoryId;
        this.bloodGroup = bloodGroup;
        this.units = units;
        this.lastUpdated = lastUpdated;
    }

    public int getInventoryId() {
        return inventoryId;
    }

    public void setInventoryId(int inventoryId) {
        this.inventoryId = inventoryId;
    }

    public String getBloodGroup() {
        return bloodGroup;
    }

    public void setBloodGroup(String bloodGroup) {
        this.bloodGroup = bloodGroup;
    }

    public int getUnits() {
        return units;
    }

    public void setUnits(int units) {
        this.units = units;
    }

    public String getLastUpdated() {
        return lastUpdated;
    }

    public void setLastUpdated(String lastUpdated) {
        this.lastUpdated = lastUpdated;
    }
}