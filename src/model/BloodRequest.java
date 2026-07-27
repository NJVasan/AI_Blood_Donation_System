package model;

public class BloodRequest {

    private int requestId;
    private String patientName;
    private String hospitalName;
    private String bloodGroup;
    private String city;
    private int units;
    private String priority;
    private String requestDate;
    private String status;

    public BloodRequest() {

    }

    public BloodRequest(int requestId,
                        String patientName,
                        String hospitalName,
                        String bloodGroup,
                        String city,
                        int units,
                        String priority,
                        String requestDate,
                        String status) {

        this.requestId = requestId;
        this.patientName = patientName;
        this.hospitalName = hospitalName;
        this.bloodGroup = bloodGroup;
        this.city = city;
        this.units = units;
        this.priority = priority;
        this.requestDate = requestDate;
        this.status = status;
    }

    public int getRequestId() {
        return requestId;
    }

    public void setRequestId(int requestId) {
        this.requestId = requestId;
    }

    public String getPatientName() {
        return patientName;
    }

    public void setPatientName(String patientName) {
        this.patientName = patientName;
    }

    public String getHospitalName() {
        return hospitalName;
    }

    public void setHospitalName(String hospitalName) {
        this.hospitalName = hospitalName;
    }

    public String getBloodGroup() {
        return bloodGroup;
    }

    public void setBloodGroup(String bloodGroup) {
        this.bloodGroup = bloodGroup;
    }

    public String getCity() {
        return city;
    }

    public void setCity(String city) {
        this.city = city;
    }

    public int getUnits() {
        return units;
    }

    public void setUnits(int units) {
        this.units = units;
    }

    public String getPriority() {
        return priority;
    }

    public void setPriority(String priority) {
        this.priority = priority;
    }

    public String getRequestDate() {
        return requestDate;
    }

    public void setRequestDate(String requestDate) {
        this.requestDate = requestDate;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

}