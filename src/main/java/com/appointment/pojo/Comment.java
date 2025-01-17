package com.appointment.pojo;


public class Comment {

  private String id;
  private long rating;
  private String comment;
  private String userId;
  private String expertId;


  public String getId() {
    return id;
  }

  public void setId(String id) {
    this.id = id;
  }


  public long getRating() {
    return rating;
  }

  public void setRating(long rating) {
    this.rating = rating;
  }


  public String getComment() {
    return comment;
  }

  public void setComment(String comment) {
    this.comment = comment;
  }


  public String getUserId() {
    return userId;
  }

  public void setUserId(String userId) {
    this.userId = userId;
  }


  public String getExpertId() {
    return expertId;
  }

  public void setExpertId(String expertId) {
    this.expertId = expertId;
  }

}
