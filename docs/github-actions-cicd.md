

\# GitHub Actions CI/CD



\## Overview



GitHub Actions is used to automate the build and Docker image publishing process for the Student Attendance System.



\## Workflow File



.github/workflows/ci-cd.yml



\## Trigger Events



\- Push to main branch

\- Pull requests targeting main

\- Manual workflow execution



\## CI Process



1\. Checkout source code.

2\. Set up Java 25.

3\. Download Jakarta Servlet API.

4\. Compile Java source files.

5\. Copy MySQL Connector/J.

6\. Generate StudentAttendanceSystem.war.

7\. Build Docker image.



\## CD / Image Publishing Process



1\. Authenticate with GitHub Container Registry.

2\. Generate Docker image tags.

3\. Publish the image to GHCR.



\## Security



\- GitHub Actions GITHUB\_TOKEN is used for registry authentication.

\- Database credentials are stored in the local .env file.

\- .env and database backups are excluded from Git.

\- Workflow permissions are restricted to required access.



\## Result



The application build and Docker image publishing process

is automated using GitHub Actions.



