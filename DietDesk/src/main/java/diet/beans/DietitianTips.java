package diet.beans;

import java.sql.Date;

public class DietitianTips {
	private int tipid;
	private String email, content;
	private Date date;
	public int getTipid() {
		return tipid;
	}
	public void setTipid(int tipid) {
		this.tipid = tipid;
	}
	public String getEmail() {
		return email;
	}
	public void setEmail(String email) {
		this.email = email;
	}
	public String getContent() {
		return content;
	}
	public void setContent(String content) {
		this.content = content;
	}
	public Date getDate() {
		return date;
	}
	public void setDate(Date date) {
		this.date = date;
	}
	public DietitianTips(String email, String content, Date date) {
		super();
		this.email = email;
		this.content = content;
		this.date = date;
	}
	public DietitianTips() {
		super();
		// TODO Auto-generated constructor stub
	}
	
}
