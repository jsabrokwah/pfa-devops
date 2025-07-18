# Personal Finance DevOps

This repository centralizes DevOps configurations across the Personal Finance project, including Infrastructure as Code (IaC), Configuration as Code (CaC), and CI/CD workflows.

## Centralized GitHub Actions Workflows

This repository uses the "trigger workflow and wait" pattern to consolidate GitHub Actions workflows across all repositories in the Personal Finance project.

### Workflow Structure

- `.github/workflows/` - Contains all centralized workflows
  - `slack-notification.yml` - Reusable workflow for sending Slack notifications
  - `pr-merged.yml` - Consolidated workflow for handling PR merge notifications
  - `workflow-dispatcher.yml` - Central event router that handles repository dispatch events

### Branch-Specific Workflows

The centralized workflow structure supports different branch transitions:

1. **Feature → Dev Workflows**:

   - Trigger when PRs are merged into the `dev` branch
   - Event types: `frontend-feature-to-dev-merged`, `backend-feature-to-dev-merged`

2. **Dev → Staging Workflows**:
   - Trigger when PRs from `dev` are merged into the `staging` branch
   - Event types: `frontend-dev-to-staging-merged`, `backend-dev-to-staging-merged`

### Workflow Execution Flow

1. **Event triggers** in individual repos (e.g., PR merge in frontend)
2. **Repository dispatch** sends event data to this central repo with branch-specific event types
3. **Workflow dispatcher** receives the event and triggers the appropriate workflow based on the event type
4. **Centralized workflow** executes with the provided parameters and repository/branch context

### Required Secrets

To use these workflows, ensure the following secrets are configured in your GitHub repositories:

- `SLACK_WEBHOOK_URL` - Webhook URL for Slack notifications (in the personal-finance-devops repo)
- `REPO_ACCESS_TOKEN` - GitHub token with repo scope for cross-repo access (in the frontend and backend repos)

### Adding New Workflows

#### Adding a New Repository

1. Create a trigger workflow in the new repository:

   ```yaml
   name: Trigger DevOps Workflow - Feature to Dev
   on:
     pull_request:
       types: [closed]
       branches:
         - dev
   jobs:
     trigger-centralized-workflow:
       if: github.event.pull_request.merged == true
       # ... rest of the workflow
   ```

2. Update the workflow dispatcher in this repo:
   - Add new event type in the `types` list
   - Add a new handler job for the event

#### Adding a New Branch Transition

1. Create branch-specific trigger workflows in each repository
2. Follow the naming convention: `<repo>-<source>-to-<target>-merged`
3. Add appropriate conditions to verify the source and target branches
4. Update the workflow dispatcher with the new event types

#### Adding a New Workflow Type

1. Create a new reusable workflow in this repository (e.g., `deployment.yml`)
2. Add new event types to the repository_dispatch trigger in the workflow dispatcher
3. Add handler jobs with event-specific conditions

## Security Scanning and Notifications

### Trivy Security Scanning

The CI/CD workflows include Trivy security scanning at two critical stages:

1. **Repository Scan**: Runs after code checkout to detect vulnerabilities in dependencies and code
   - Configured to identify HIGH and CRITICAL vulnerabilities
   - Runs as a separate job with dedicated outputs

2. **Docker Image Scan**: Runs after image build to detect vulnerabilities in the final container
   - Scans the built Docker image before deployment
   - Captures detailed vulnerability reports

### Environment-Specific Security Gates

- **Feature → Dev Pipeline**: 
  - Security scans are configured as warnings only
  - Deployment proceeds even if vulnerabilities are detected
  - Team is notified via Slack but pipeline continues

- **Dev → Staging Pipeline**:
  - Security scans are strict gates
  - Pipeline fails if HIGH or CRITICAL vulnerabilities are detected
  - Deployment is blocked until security issues are resolved

### Slack Notifications

The workflows use the official Slack GitHub Action (`slackapi/slack-github-action@v2.1.1`) for notifications:

- **Security Scan Notifications**: Alert the team when security vulnerabilities are found
  - Include PR details, commit information, and links to full scan reports
  - Use different icons and messaging based on severity and environment

- **Build and Deployment Notifications**: Inform the team about build and deployment status
  - Success notifications for completed deployments
  - Failure notifications with detailed error information

### Adding Custom Security Policies

To customize security scanning:

1. Modify the Trivy scan severity levels in the workflow files:
   ```yaml
   trivy fs --scanners vuln --exit-code 1 --severity HIGH,CRITICAL --ignore-unfixed .
   ```

2. Adjust the notification messaging in the Slack payload sections

3. Change the conditional logic for deployment jobs to implement different security gates
