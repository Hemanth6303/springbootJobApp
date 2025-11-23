package com.telusuko.JobApp;

import java.util.List;


import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import com.telusuko.JobApp.model.JobPost;
import com.telusuko.JobApp.service.JobService;

@Controller
public class JobController {
	
  @Autowired
  private JobService service;
  
  
  @GetMapping({"/","home"})
   public static String home()
   {
	   return "home";
   }
   @GetMapping("addjob")
   public static String addJob()
   {
	   return "addjob";
   }
   @PostMapping("handleForm")
   public String handleForm(JobPost jobPost,Model m)
   {
	   
	   service.addJob(jobPost);
	   m.addAttribute("jobPost", jobPost);
	   return "success";
   }
   @GetMapping("viewalljobs")
   public String viewJobs(Model m)
   {
	   List<JobPost> jobs=service.getAllJobs();
	   m.addAttribute("jobPosts", jobs);
	   return "viewalljobs";
   }
   @GetMapping("deletejob")
   public String viewJobs(int postId)
   {
	   service.deleteJob(postId);
	   return "redirect:/viewalljobs";
	  
   }
}
