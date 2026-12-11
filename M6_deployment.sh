# Docker & Docker Compose Installation Validation
echo "Starting Deployment Checks"

if ! command -v docker; then 
    echo "Docker is not installed."
    echo "Docker Installing ..."

    sudo apt update
    sudo apt install docker.io -y
else
    echo "Docker is installed."
fi

if ! docker compose version; then 
    echo "Docker Compose is not installed."
    echo "Docker Compose Installing..."

    sudo apt update
    sudo apt install docker-compose-v2 -y
else
    echo "Docker Compose is installed."
fi 

if ! docker info; then
    echo "error: Docker is not running"
    exit 1
fi

echo "Docker has been successfully installed and is running"  

# Directory navigation to check for docker-compose.yml

