package com.telusuko.JobApp.repo;



import java.util.ArrayList;


import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.telusuko.JobApp.model.JobPost;
@Repository
public interface JobRepo extends JpaRepository<JobPost,Integer>{
	
}

/*List<JobPost> jobs=new ArrayList<>(); ;
public List<JobPost> getAllJobs()
{
	return jobs;
}

public void addJob(JobPost job)
{
	jobs.add(job);
	System.out.println(jobs);
}*/
