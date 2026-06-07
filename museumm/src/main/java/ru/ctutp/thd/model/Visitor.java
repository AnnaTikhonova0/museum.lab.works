package ru.ctutp.thd.model;

public class Visitor {
    private int id;
    private String name;
    private String languageCode;
    private Integer deviceId;

    public Visitor(int id, String name, String languageCode, Integer deviceId) {
        this.id = id;
        this.name = name;
        this.languageCode = languageCode;
        this.deviceId = deviceId;
    }

    public int getId() { return id; }
    public String getName() { return name; }
    public String getLanguageCode() { return languageCode; }
    public Integer getDeviceId() { return deviceId; }

    @Override
    public String toString() {
        return "Visitor{id=" + id + ", name='" + name + "', languageCode='" + languageCode + "', deviceId=" + deviceId + "}";
    }
}