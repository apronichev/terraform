# Terraform Stacks Demo Project

This project demonstrates how to use the new **Terraform Stacks** feature (currently available on HCP Terraform).

## Project Structure

- `modules/`: Contains standard Terraform modules used as components.
- `components.tfcomponent.hcl`: Defines the stack's infrastructure by instantiating components.
- `providers.tfcomponent.hcl`: Configures providers (e.g., AWS) for the stack.
- `variables.tfcomponent.hcl`: Declares stack-level variables.
- `deployments.tfdeploy.hcl`: Defines specific instances (environments) of the stack with their own configurations.

## How it Works

Unlike traditional Terraform, which uses root modules and workspaces, Terraform Stacks allows you to:
1. Define a set of components that make up your infrastructure.
2. Configure providers at the stack level.
3. Define multiple deployments (e.g., `development`, `production`) in a single file.
4. Pass different values to each deployment.

## Prerequisites

- An account on **HCP Terraform** (formerly Terraform Cloud).
- Access to the **Terraform Stacks** beta/feature.

## Usage

1. **Connect to HCP Terraform**: Upload this repository to a GitHub/GitLab/Bitbucket repo and link it to a new Stack in HCP Terraform.
2. **Configure Authentication**: Ensure your HCP Terraform organization has the necessary cloud credentials (e.g., AWS IAM Role via OIDC) to provision resources.
3. **Trigger a Plan/Apply**: HCP Terraform will automatically detect the configuration files and create plans for each deployment defined.

## Local Development and Testing

While Stacks are currently executed in HCP Terraform, you can use the standard Terraform CLI (v1.9+) to validate your configuration locally:

1. **Initialize the stack**:
   ```bash
   terraform stacks init
   ```

2. **Generate the provider lockfile**:
   ```bash
   terraform stacks providers-lock
   ```

3. **Validate the configuration**:
   ```bash
   terraform stacks validate
   ```

### Testing Individual Modules

You can also use the standard `terraform test` command within each module's directory to verify their logic independently:

```bash
cd modules/simple-s3-bucket
terraform init
terraform test
```

## IDE Integration & Features

When working with this project in GoLand or IntelliJ IDEA (with the Terraform plugin), you can benefit from:

- **Full Code Completion**: Get suggestions for components, variables, and deployment blocks in `.tfcomponent.hcl` and `.tfdeploy.hcl` files.
- **Structural Overview**: Use the Structure tool window to see a hierarchy of your stack's components and deployments.
- **Easy Navigation**: Jump between a component definition in `components.tfcomponent.hcl` and its underlying module source in `modules/` with a single click.
- **Visual Deployment Management**: The IDE identifies your `deployment` blocks, making it easier to manage complex multi-environment setups without getting lost.
- **In-place Documentation**: Hover over stack-specific keywords to see documentation and expected types.
