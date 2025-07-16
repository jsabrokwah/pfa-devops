# Task Failure Fixes

## 1. Fix Redis Repository Configuration

Add to your Spring Boot application.properties:
```properties
# Disable Redis repository scanning
spring.data.redis.repositories.enabled=false
```

## 2. Fix Redis Memory Overcommit

Update ECS task definition to add kernel parameters:
```hcl
# In modules/ecs/main.tf, add to container definition:
linuxParameters = {
  initProcessEnabled = true
  sharedMemorySize = 64
}

# Add sysctl parameters
systemControls = [
  {
    namespace = "vm.overcommit_memory"
    value = "1"
  }
]
```

## 3. Add Database Health Check

Update task definition with proper health checks:
```hcl
healthCheck = {
  command = ["CMD-SHELL", "curl -f http://localhost:8080/actuator/health || exit 1"]
  interval = 30
  timeout = 5
  retries = 3
  startPeriod = 60
}
```

## 4. Fix Container Dependencies

Ensure Redis starts before the backend:
```hcl
dependsOn = [
  {
    containerName = "redis"
    condition = "HEALTHY"
  }
]
```