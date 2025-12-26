

/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */

import java.io.Serializable;
import java.util.Date;
/**
 *
 * @author A C E R
 */
public class ProfileBean implements Serializable{
    
    private String name;
    private String studentId;
    private String program;
    private String email;
    private String hobbies;
    private String introduction;
    private Date createdAt;
    
    public ProfileBean(){
        this.name = "";
        this.studentId = "";
        this.program = "";
        this.email = "";
        this.introduction = "";
        this.createdAt = new Date();
    }
    
    public String getName(){
        return name;
    }
    public void setName(String name){
        this.name = name;
    }    
    
    public String getStudentId(){
        return studentId;
    }
    public void setStudentId(String studentId){
        this.studentId = studentId;
    }
    
    public String getProgram(){
        return program;
    }
    public void setProgram(String program){
        this.program = program;
    }
    
    public String getEmail(){
        return email;
    }
    public void setEmail(String email){
        this.email = email;
    }
    
    public String getHobbies(){
        return hobbies;
    }
    public void setHobbies(String hobbies){
        this.hobbies = hobbies;
    }
    
    public String getIntroduction(){
        return introduction;
    }
    public void setIntroduction(String introduction){
        this.introduction = introduction;
    }
    
    public Date getCreatedAt(){
        return createdAt;
    }
    public void setCreatedAt(Date createdAt){
        this.createdAt = createdAt;
    }
    
    @Override
    public String toString() {
        return "ProfileBean{" + 
               "name='" + name + '\'' +
               ", studentId='" + studentId + '\'' +
               ", program='" + program + '\'' +
               ", email='" + email + '\'' +
               ", hobbies='" + hobbies + '\'' +
               ", introduction='" + introduction + '\'' +
               ", createdAt=" + createdAt +
               '}';
    }
}
