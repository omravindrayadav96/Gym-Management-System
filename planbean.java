package com.bean;

public class planbean {
	private String plan_id;
	private String plan_name;
	private int duration_months;
	private double price;
	public String getPlan_id() {
		return plan_id;
	}
	public void setPlan_id(String plan_id) {
		this.plan_id = plan_id;
	}
	public String getPlan_name() {
		return plan_name;
	}
	public void setPlan_name(String plan_name) {
		this.plan_name = plan_name;
	}
	public int getDuration_months() {
		return duration_months;
	}
	public void setDuration_months(int duration_months) {
		this.duration_months = duration_months;
	}
	public double getPrice() {
		return price;
	}
	public void setPrice(double price) {
		this.price = price;
	}
	

}