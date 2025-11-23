package com.telusuko.JobApp.service;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.telusuko.JobApp.model.JobPost;
import com.telusuko.JobApp.repo.JobRepo;
@Service
public class JobService {
	@Autowired
	private JobRepo repo;
	public void addJob(JobPost jobPost) {
		repo.save(jobPost);
	}
    public List<JobPost> getAllJobs()
    {
		return repo.findAll();
    
    }
    public JobPost getJob(int post_Id)
    {
    	return repo.findById(post_Id).orElse(new JobPost());
    }
    public void updateJob(JobPost jobPost)
    {
    	repo.save(jobPost);
    }
    public void deleteJob(int post_Id)
    {
    	repo.deleteById(post_Id);
    }
}
