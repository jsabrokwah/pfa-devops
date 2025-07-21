# Personal Finance Application

---

## 1. Brief Introduction

### What is the Personal Finance Application?

The Personal Finance Application is a **comprehensive full-stack web platform** designed to empower users in managing their financial activities. Built with Angular 17+ and Spring Boot, it provides a secure, intuitive experience for tracking accounts, recording transactions, intelligent budgeting, and achieving financial goals through savings management.

### Problem Statement

**Traditional financial management challenges:**
- Scattered financial data across multiple platforms
- Lack of real-time budget tracking and spending control mechanisms
- Complex interfaces that don't encourage regular financial engagement
- Limited goal-setting capabilities with actionable savings plans
- Security concerns with sensitive financial data
- No automated constraints to prevent overspending

### Our Solution

A **centralized, secure, and intelligent financial platform** that provides:
- Comprehensive transaction management with automated categorization
- Smart budget monitoring with spending constraints and real-time alerts
- Goal-oriented savings pots with progress visualization
- Secure authentication with industry-standard JWT implementation
- Modular, scalable architecture for future enhancements
- PWA-ready design for mobile accessibility

---

## 2. Key Features

### Core Functionalities

#### 🔐 **Enterprise-Grade Authentication & User Management**
- **Secure JWT Implementation**: Stateless authentication with refresh token mechanism for enhanced security and scalability
- **Advanced Password Security**: BCrypt encoding with secure password reset flow using time-limited email tokens
- **Role-Based Access Control**: Spring Security integration with `@PreAuthorize` annotations ensuring users access only their own data
- **Comprehensive User Profile Management**: Account creation, login/logout, profile updates, and secure password change functionality
- **Centralized Exception Handling**: Consistent error responses for authentication issues through `GlobalExceptionHandler`

#### 💳 **Advanced Transaction Management**
- **Multi-Type Transaction Support**: Record income, expenses, and transfers with comprehensive categorization
- **Real-Time Balance Calculations**: Automatic balance updates reflecting all transaction activities
- **Smart Search & Filtering**: Advanced filtering by date ranges, categories, amounts, and transaction descriptions
- **Transaction History**: Complete audit trail with detailed transaction records and modification tracking

#### 📊 **Intelligent Budget System with Spending Controls**
- **Constraint-Based Budgeting**: Set maximum spending limits per category with automatic transaction blocking when limits are reached
- **Real-Time Budget Monitoring**: Visual progress tracking with color-coded indicators showing spending against allocated amounts
- **Smart Budget Protection**: Prevents budget limit reductions below already-spent amounts during editing
- **Category-Driven Controls**: All transactions are categorized, ensuring budget constraints are applied before transaction approval
- **Dynamic Budget Updates**: Real-time overview of budget utilization with transaction breakdowns

#### 🎯 **Savings Pots - Goal-Oriented Financial Planning**
- **Target-Based Savings**: Create custom savings goals with specific target amounts and personalized names
- **Fund Management System**: Add money to pots by transferring from main account balance with withdrawal capabilities for intended purposes
- **Progress Visualization**: Visual representations showing completion status toward savings targets
- **Smart Target Management**: Update savings targets with constraints preventing reductions below current saved amounts
- **Real-Time Updates**: Instant pot balance updates reflecting all funding and withdrawal activities

#### 📈 **Financial Dashboard & Analytics**
- **Comprehensive Overview**: Real-time financial health metrics with total balance, income, and expense summaries
- **Visual Financial Insights**: Interactive charts showing spending patterns and category-wise breakdowns
- **Recurring Bill Management**: Track upcoming and paid bills with automated reminders
- **Transaction Trends**: Historical analysis of income vs. expense patterns

---

## 3. Technical Architecture

### Frontend Architecture (Angular 17+)

#### **Modular Design for Scalability**
- **Feature-Based Organization**: Separate modules for transactions, budgets, pots, and user management
- **Shared Resources**: Centralized components, services, and utilities in dedicated shared modules
- **Core Services**: Authentication, API communication, and state management in core module
- **Layout Components**: Reusable UI components ensuring consistent user experience

#### **Modern Development Practices**
- **Reactive Programming**: RxJS integration for efficient state management and real-time updates
- **Lazy Loading**: Route-based code splitting for optimal performance and faster initial load times
- **Strong Typing**: Comprehensive TypeScript models ensuring type safety across the application
- **SCSS Architecture**: Modular styling with SCSS partials for maintainable and consistent design

#### **Progressive Web App (PWA) Ready**
- **Mobile Responsiveness**: Optimized layouts for various screen sizes and devices
- **Offline Capabilities**: Service worker integration for offline access to critical features
- **Performance Optimization**: Efficient bundle sizes and caching strategies

### Backend Architecture (Spring Boot)

#### **Security-First Design**
- **JWT Authentication**: Stateless token-based authentication with access and refresh token implementation
- **Password Security**: BCrypt hashing with salt for secure password storage
- **Session Management**: Secure session handling with token invalidation and blacklisting capabilities
- **Data Protection**: Role-based access ensuring users can only interact with their own financial data

#### **Database Design & Optimization**
- **Spring Data JPA**: Efficient ORM implementation with PostgreSQL for complex financial data relationships
- **Transaction Integrity**: ACID compliance ensuring data consistency across budget constraints and pot transactions
- **Performance Optimization**: Strategic indexing and query optimization for real-time financial calculations

#### **Business Logic Implementation**
- **Budget Constraint Engine**: Automatic spending limit enforcement with transaction validation
- **Pot Management System**: Secure fund transfer mechanisms between accounts and savings goals
- **Real-Time Calculations**: Efficient balance and budget utilization calculations

---

## 4. Live Demo

### Application Access
**Frontend URL:** https://www.pfa.verlockt.com

### Demo Flow

#### **Secure User Onboarding**
- **User Registration**: Secure account creation with email validation and password strength requirements
- **JWT Authentication**: Token-based login with automatic session management
- **Profile Management**: User profile customization with secure password change functionality

#### **Smart Transaction Management**
- **Add Transactions**: Record income/expenses with automatic categorization and balance updates
- **Budget Validation**: Automatic checking against budget limits before transaction approval
- **Transaction History**: Complete audit trail with search and filtering capabilities
- **Real-Time Updates**: Instant balance and budget recalculation after each transaction

#### **Intelligent Budget Control**
- **Create Budget**: Set spending limits with custom color themes and category selection
- **Spending Constraints**: Automatic transaction blocking when budget limits are reached
- **Budget Monitoring**: Visual progress indicators with real-time spending vs. allocated comparisons
- **Protected Editing**: Prevents budget reductions below current spending levels

#### **Goal-Oriented Savings Management**
- **Create Savings Pot**: Set custom savings targets with personalized names and target amounts
- **Fund Allocation**: Transfer money from main account to savings pots with transaction tracking
- **Withdrawal Management**: Secure withdrawal process for accessing saved funds
- **Progress Tracking**: Visual completion indicators and savings milestone celebrations

#### **Financial Dashboard Intelligence**
- **Real-Time Metrics**: Live updates of total balance, monthly income/expenses, and savings progress
- **Visual Analytics**: Interactive charts showing spending patterns and budget utilization
- **Bill Management**: Automated tracking of recurring expenses and payment due dates
- **Financial Health Score**: Overall financial wellness indicators based on spending and saving patterns

---

## 5. Technical Overview - DevOps Architecture

### Infrastructure Architecture

#### **Multi-Tier AWS Architecture**

```
┌─────────────────────────────────────────────────────────────┐
│                    Internet Gateway                          │
└─────────────────────┬───────────────────────────────────────┘
                      │
    ┌─────────────────▼───────────────────────────────────────┐
    │               Public Subnets                            │
    │  ┌─────────────────┐    ┌─────────────────────────────┐ │
    │  │ Application     │    │    NAT Gateway             │ │
    │  │ Load Balancer   │    │                            │ │
    │  └─────────────────┘    └─────────────────────────────┘ │
    └─────────────────┬───────────────────────────────────────┘
                      │
    ┌─────────────────▼───────────────────────────────────────┐
    │               Private Subnets                           │
    │  ┌─────────────────┐  ┌─────────────────────────────────┐│
    │  │ ECS Fargate     │  │     RDS PostgreSQL             ││
    │  │ (Spring Boot    │  │     (Multi-AZ)                 ││
    │  │ + Redis)        │  │                                ││
    │  └─────────────────┘  └─────────────────────────────────┘│
    │                                                         │
    │  ┌─────────────────────────────────────────────────────┐│
    │  │        Management EC2 Instance                      ││
    │  │        (Grafana + Monitoring Tools)                 ││
    │  └─────────────────────────────────────────────────────┘│
    └─────────────────────────────────────────────────────────┘
```

#### **Frontend Layer - AWS Amplify**
- **Global CDN Distribution** for low-latency access worldwide
- **Integrated CI/CD Pipeline** connected directly to Git repositories
- **Branch-based Deployments** for parallel development environments
- **Automatic SSL Certificate Management** and domain configuration
- **PWA Support**: Service worker configuration for offline capabilities

#### **Backend Layer - ECS Fargate**
- **Serverless Container Management** eliminating EC2 instance overhead
- **Auto-scaling Policies** based on CPU and memory utilization
- **Multi-AZ Deployment** across availability zones for high availability
- **Redis Container Integration** for JWT token management and session caching

#### **Database Layer - RDS PostgreSQL**
- **Multi-AZ Deployment** with automated failover capabilities
- **Automated Backups** with 7-day retention and point-in-time recovery
- **Encryption at Rest and in Transit** using AWS KMS and SSL/TLS
- **Performance Monitoring** through CloudWatch Enhanced Monitoring

#### **Storage Layer - S3**
- **Secure File Storage** for user-uploaded documents and profile images
- **Lifecycle Management Policies** for cost-effective storage optimization
- **Cross-Origin Access Configuration** for frontend integration
- **Server-side Encryption** using AWS KMS for data protection

---

### DevOps Pipeline Architecture

#### **Centralized CI/CD Workflow Pattern**

Our DevOps strategy implements a **"trigger workflow and wait"** pattern that consolidates GitHub Actions workflows across all repositories:

```
Frontend Repo     Backend Repo     DevOps Repo
     │                 │               │
     ▼                 ▼               ▼
┌─────────────┐   ┌─────────────┐   ┌─────────────────┐
│   PR Merge  │   │   PR Merge  │   │  Workflow       │
│   Trigger   │   │   Trigger   │   │  Dispatcher     │
└──────┬──────┘   └──────┬──────┘   └─────┬───────────┘
       │                 │                │
       └─────────────────┼────────────────┘
                         │
                         ▼
              ┌─────────────────────┐
              │  Centralized        │
              │  Workflow           │
              │  Execution          │
              └─────────────────────┘
```

#### **Branch-Specific Deployment Strategies**

**Feature → Dev Pipeline:**
- Automated testing with unit and integration test suites
- Security scanning for dependencies and code vulnerabilities
- Deployment to development environment with feature flag support
- Slack notifications for team awareness and collaboration

**Dev → Staging Pipeline:**
- Strict security gates with vulnerability blocking for HIGH/CRITICAL issues
- Performance testing and load validation with realistic data sets
- Blue-green deployment strategy for zero-downtime updates
- Comprehensive monitoring activation with alerting configuration

#### **Security Integration**

**Trivy Security Scanning:**
- **Repository Scan**: Detects vulnerabilities in dependencies and application code
- **Docker Image Scan**: Scans built containers before deployment to environments
- **Environment-specific Gates**:
  - Development: Warning-only mode for rapid iteration
  - Staging: Strict blocking for HIGH/CRITICAL vulnerabilities

---

### Service Selection Rationale

#### **Why Angular 17+ for Frontend?**
- **Modern Framework**: Latest features including standalone components and improved performance
- **Strong Typing**: TypeScript integration ensuring robust code quality
- **PWA Support**: Built-in service worker and caching capabilities
- **Reactive Programming**: RxJS integration for efficient state management
- **Modular Architecture**: Lazy loading and feature modules for scalability

#### **Why Spring Boot for Backend?**
- **Enterprise Security**: Spring Security integration with comprehensive authentication features
- **Database Integration**: Spring Data JPA for efficient ORM and complex query handling
- **Microservice Ready**: Designed for scalability and service decomposition
- **Production-Ready**: Built-in monitoring, health checks, and operational features

#### **Why ECS Fargate for Backend?**
- **Serverless Containers**: No EC2 instance management required
- **Auto-scaling**: Native scaling based on application metrics
- **Security Isolation**: Task-level isolation with IAM role integration
- **Cost Optimization**: Pay-per-use model for actual compute resources

#### **Why RDS PostgreSQL?**
- **Financial Data Optimization**: Advanced indexing and query capabilities for complex financial calculations
- **ACID Compliance**: Essential for financial transaction integrity
- **JSON Support**: Flexible data storage for evolving financial product features
- **Multi-AZ Availability**: Built-in high availability with automated failover

#### **Why Containerized Redis?**
- **JWT Token Management**: Secure token storage and invalidation capabilities
- **Session Caching**: High-performance session management for stateless authentication
- **Real-Time Updates**: Efficient caching for budget and pot calculations
- **Scaling Alignment**: Scales automatically with application containers

---

### Monitoring & Observability

#### **Comprehensive Monitoring Stack**

**Primary Infrastructure:**
- **Monitoring Server**: EC2 instance (`pfa-dev-monitoring`)
- **IP Address**: 18.201.37.250
- **Region**: eu-west-1a

#### **Application Performance Monitoring**

**Grafana Dashboard Configuration:**
- **Data Source**: AWS CloudWatch (`pfa-aws-cloudwatch`)
- **Real-time Metrics**: CPU, memory, network usage across all services
- **Business Metrics**: Transaction processing times, user authentication events, budget constraint violations
- **Database Monitoring**: Query performance, connection pool utilization, and transaction throughput

**CloudWatch Integration:**
- **Infrastructure Metrics**: ECS task health, RDS performance, and load balancer statistics
- **Custom Application Metrics**: Budget utilization rates, pot funding frequency, and user engagement patterns
- **Centralized Logging**: ECS Fargate logs with structured JSON for efficient querying
- **Alerting System**: SNS notifications for critical threshold breaches and security events

#### **Financial Application Specific Monitoring**

**Business Logic Alerts:**
- Budget constraint violations and spending limit breaches
- Suspicious transaction patterns and security anomalies
- User authentication failures and token expiration events
- Database transaction rollbacks and data integrity issues

**Performance Optimization:**
- Real-time balance calculation performance tracking
- JWT token refresh rates and authentication latency
- Database query optimization for financial calculations
- Frontend rendering performance for dashboard components

---

### Security Implementation

#### **Multi-Layer Security Architecture**

**Network Security:**
- **VPC Design**: Multi-tier subnet architecture with strict ingress/egress rules
- **Security Groups**: Principle of least privilege with port-specific access controls
- **NAT Gateways**: Secure outbound internet access for private backend services
- **SSL/TLS Encryption**: End-to-end encryption for all client-server communication

**Application Security:**
- **JWT Authentication**: Stateless token-based authentication with refresh token rotation
- **BCrypt Password Hashing**: Industry-standard password protection with salt
- **Input Validation**: Comprehensive client and server-side validation for financial data
- **Redis Session Management**: Secure token storage with automatic expiration

**Financial Data Protection:**
- **Encryption at Rest**: AWS KMS integration for database and file storage
- **Transaction Integrity**: ACID compliance ensuring financial data consistency
- **Audit Trail**: Complete transaction logging with CloudTrail integration
- **Access Control**: Role-based permissions ensuring data isolation between users

**Security Monitoring:**
- **Failed Authentication Tracking**: Automated alerts for suspicious login attempts
- **Transaction Pattern Analysis**: Monitoring for unusual spending or transfer patterns
- **Token Security**: JWT token blacklisting and refresh token rotation
- **Compliance Logging**: Comprehensive audit trails for financial data access

---

### Infrastructure as Code

#### **Terraform Implementation**

**Configuration Management:**
- Complete infrastructure defined in Terraform with version control
- Environment-specific configurations for development, staging, and production
- S3 backend with DynamoDB locking for team collaboration and state management
- Modular design enabling reusable components across environments

**Deployment Automation:**
- Automated infrastructure provisioning with validation and testing
- Environment parity ensuring consistent deployments across all stages
- Rollback capabilities for infrastructure changes and disaster recovery
- Cost optimization through automated resource lifecycle management

---

### Cost Optimization Strategy

#### **Resource Efficiency**

**Auto-scaling Configuration:**
- ECS services scale based on actual user demand and transaction volume
- Minimum capacity maintenance for availability during low-traffic periods
- Scale-down policies during off-peak hours for cost optimization
- Reserved instances for predictable baseline workloads

**Storage Optimization:**
- S3 lifecycle policies for automatic transition to cheaper storage classes
- Intelligent tiering based on user document access patterns
- Automated cleanup of temporary files and outdated backups
- Retention policies balancing compliance requirements and storage costs

#### **Monitoring-Driven Optimization**

**Cost Visibility:**
- Real-time cost monitoring through CloudWatch with budget alerts
- Resource utilization tracking and rightsizing recommendations
- Idle resource identification with automated cleanup policies
- Performance vs. cost analysis for infrastructure optimization decisions

---

## Technology Stack Summary

### **Frontend**
- **Framework**: Angular 17+ with TypeScript for modern development
- **State Management**: RxJS for reactive programming and real-time updates
- **UI Framework**: Angular Material with custom SCSS for consistent styling
- **PWA Features**: Service workers for offline capability and mobile optimization
- **Hosting**: AWS Amplify with global CDN and automated deployments

### **Backend**
- **Framework**: Java Spring Boot with Spring Security
- **Authentication**: JWT with refresh token mechanism and BCrypt password encoding
- **Database**: Spring Data JPA with PostgreSQL for complex financial data relationships
- **Caching**: Redis for session management and real-time calculations
- **Containerization**: Docker with ECS Fargate for serverless container deployment

### **Infrastructure**
- **Cloud Provider**: Amazon Web Services (AWS)
- **Orchestration**: ECS Fargate for container management and auto-scaling
- **Database**: RDS PostgreSQL with Multi-AZ deployment and automated backups
- **Storage**: S3 for secure file storage with lifecycle management
- **Monitoring**: CloudWatch + Grafana for comprehensive observability

### **DevOps**
- **CI/CD**: GitHub Actions with centralized workflow pattern
- **Infrastructure as Code**: Terraform for automated provisioning and management
- **Security Scanning**: Trivy for vulnerability detection and compliance
- **Monitoring**: Grafana + CloudWatch for operational visibility and alerting
- **Communication**: Slack integration for team notifications and incident response

---

## Project Impact & Benefits

### **For Users**
- **Financial Control**: Smart budget constraints preventing overspending with real-time monitoring
- **Goal Achievement**: Structured savings approach with visual progress tracking and milestone celebrations
- **Security Confidence**: Enterprise-grade authentication protecting sensitive financial data
- **User Experience**: Intuitive interface encouraging regular financial management engagement
- **Mobile Accessibility**: PWA features enabling financial management on any device

### **For Development Team**
- **Scalable Architecture**: Modular design supporting feature expansion and team growth
- **Automated Operations**: CI/CD pipeline reducing manual deployment overhead and errors
- **Comprehensive Monitoring**: Proactive issue detection and resolution capabilities
- **Security Integration**: Automated vulnerability scanning and compliance checking
- **Cost Optimization**: Infrastructure automation reducing operational expenses

### **For Business**
- **Reduced Operational Overhead**: Managed services minimizing infrastructure management
- **Enhanced Security Compliance**: Multi-layer security architecture for financial data protection
- **Scalable Growth Support**: Auto-scaling infrastructure supporting user base expansion
- **Comprehensive Audit Trails**: Complete transaction logging for regulatory compliance
- **Performance Optimization**: Real-time monitoring enabling proactive performance management

---

## Future Enhancements

### **Technical Roadmap**
- **Advanced Analytics**: Machine learning integration for spending pattern analysis and financial recommendations
- **Third-party Integrations**: Bank account synchronization and transaction import capabilities
- **Multi-currency Support**: International transaction handling with real-time exchange rates
- **Advanced Goal Setting**: Milestone-based savings with automated funding and celebration features
- **Social Features**: Family budget sharing and collaborative financial goal setting

### **Infrastructure Evolution**
- **Cross-region Deployment**: Disaster recovery implementation with automated failover
- **Advanced APM**: Application Performance Monitoring with distributed tracing
- **Kubernetes Migration**: Enhanced container orchestration for complex deployments
- **Serverless Functions**: Lambda integration for specific use cases like automated bill reminders
- **Advanced Security**: Integration with AWS Security Hub and automated compliance checking

### **Mobile and Accessibility**
- **Native Mobile Apps**: iOS and Android applications with biometric authentication
- **Voice Integration**: Voice-controlled transaction entry and balance inquiries
- **Accessibility Features**: Screen reader support and keyboard navigation optimization
- **Offline Capabilities**: Enhanced offline functionality with data synchronization

---

## Questions & Discussion

### **Key Discussion Points**
1. How does the intelligent budget constraint system improve users' financial discipline?
2. What are the security advantages of the JWT implementation with refresh token rotation?
3. How does the savings pot feature encourage goal-oriented financial behavior?
4. What are the benefits of the centralized CI/CD workflow for development efficiency?
5. How does the monitoring stack contribute to both technical and business insights?

### **Technical Deep Dives**
- **Budget Constraint Engine**: How real-time transaction validation prevents overspending
- **JWT Security Implementation**: Stateless authentication with automatic token refresh
- **Pot Management System**: Secure fund transfers and goal progress tracking
- **DevOps Automation**: Centralized workflow pattern and security integration

### **Demo Environment Access**
- **Application**: https://www.pfa.verlockt.com
- **Monitoring Dashboard**: Available on EC2 instance (team access)
- **GitHub Repository**: Centralized DevOps workflows and comprehensive documentation
