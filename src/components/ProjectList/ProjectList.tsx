"use client";

import { useProjects } from "@/hooks/useProjects";

export default function ProjectList() {
  const { data: projects } = useProjects();

  if (!projects || projects.length === 0) return <p>No projects found.</p>;

  return (
    <div>
      <h1>Projects</h1>
      <ul>
        {projects?.map((project) => (
          <li key={project.id}>
            <strong>{project.name}</strong> (Unit: {project.unitId})<br />
            Status: {project.status}
            <br />
            Created By: {project.createdBy ?? "Unknown"}
            <br />
            Description: {project.description ?? "No description"}
            <br />
            Documents: {project.Document.length}
          </li>
        ))}
      </ul>
    </div>
  );
}
