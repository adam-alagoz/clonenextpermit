"use client";
import { useQuery } from "@tanstack/react-query";
import axios from "axios";
import React from "react";

export interface Document {
  id: string;
}

export interface Project {
  id: string;
  unitId: string;
  name: string;
  createdAt: string;
  status: string;
  createdBy: string;
  description: string;
  Document: Document[];
}
const useProjects = () => {
  return useQuery<Project[], Error>({
    queryKey: ["projects"],
    queryFn: async () => {
      const { data } = await axios.get("/api/projects");
      return data;
    },
  });
};

export { useProjects };
