package ru.ctutp.thd.model;

public class DigitalTwin {
    private int id;
    private String contentType;
    private String fileLink;
    private Integer exhibitId;
    private String languageCode;

    public DigitalTwin(String contentType, String fileLink, Integer exhibitId, String languageCode) {
        this.contentType = contentType;
        this.fileLink = fileLink;
        this.exhibitId = exhibitId;
        this.languageCode = languageCode;
    }

    // геттеры и сеттеры (для batch нужны)
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getContentType() { return contentType; }
    public String getFileLink() { return fileLink; }
    public Integer getExhibitId() { return exhibitId; }
    public String getLanguageCode() { return languageCode; }

    @Override
    public String toString() {
        return "DigitalTwin{contentType='" + contentType + "', fileLink='" + fileLink + "'}";
    }
}