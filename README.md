# Flask EC2 CICD Pipeline

This project demonstrates a CI/CD pipeline for a Flask application that gets deployed to an EC2 instance using Jenkins.

## Project Structure

```
flask_ec2_cicd/
├── Dockerfile           # Docker configuration
├── Jenkinsfile         # Jenkins pipeline definition
├── README.md           # This file
├── app.py              # Flask application
├── deploy/             # Deployment scripts
│   └── deploy_ec2.sh   # Script to run on EC2
└── requirements.txt    # Python dependencies
```

## Prerequisites

- Docker installed on your local machine and EC2 instance
- Jenkins server with Docker plugin installed
- An EC2 instance with Docker installed
- SSH access to the EC2 instance

## Jenkins Setup

1. Install required plugins:
   - Docker Pipeline
   - Credentials Binding
   - SSH Agent

2. Add the following credentials in Jenkins:
   - `ec2_user`: Username for EC2 instance (e.g., `ec2-user` or `ubuntu`)
   - `ec2_host`: IP or hostname of your EC2 instance
   - `ec2_ssh_key`: SSH private key for accessing the EC2 instance

## EC2 Setup

1. Install Docker on the EC2 instance:
   ```bash
   # For Amazon Linux 2
   sudo yum update -y
   sudo amazon-linux-extras install docker -y
   sudo service docker start
   sudo usermod -a -G docker ec2-user
   ```

2. Configure security group to allow traffic on port 5000

## Local Development

1. Build the Docker image:
   ```bash
   docker build -t flask-app .
   ```

2. Run the container:
   ```bash
   docker run -p 5000:5000 flask-app
   ```

3. Access the application at http://localhost:5000

## Jenkins Pipeline

The Jenkins pipeline performs the following steps:
1. Checkout the code from SCM
2. Run unit tests (if any)
3. Build a Docker image
4. Save the image as a tar file
5. Transfer the image and deployment script to EC2
6. Deploy the application on EC2

## Deployment

The deployment is handled by the `deploy_ec2.sh` script which:
1. Loads the Docker image from the tar file
2. Stops and removes any existing container
3. Runs the new container
4. Cleans up temporary files

## Accessing the Application

Once deployed, the application will be available at:
```
http://<EC2_PUBLIC_IP>:5000
```

## License

This project is open source and available under the [MIT License](LICENSE).
