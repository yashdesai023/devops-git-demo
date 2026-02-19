# DevOps Version Control Project

This repository demonstrates Git best practices for DevOps workflows, including branching strategies, pull requests, and proper documentation.

## Project Overview

This project showcases a complete Git workflow for DevOps projects, covering:
- Repository initialization and setup
- Branch management (main, dev, feature branches)
- Pull request workflows
- Commit best practices
- Tagging for releases
- Proper documentation

## Repository Structure

```
.
├── README.md           # Project overview and setup instructions
├── .gitignore          # Files and directories to ignore
├── docs/               # Documentation directory
│   ├── GIT_WORKFLOW.md # Git workflow documentation
│   └── TASKS.md        # Task completion details
├── src/                # Source code directory
│   └── main.py         # Main application file
└── scripts/            # Utility scripts
    └── deploy.sh       # Deployment script
```

## Git Workflow

This project follows a structured Git workflow:

1. **main branch**: Production-ready code
2. **dev branch**: Development and integration branch
3. **feature branches**: Individual features and bug fixes

## Getting Started

### Prerequisites

- Git installed on your system
- GitHub account

### Setup Instructions

1. Clone the repository:
   ```bash
   git clone <repository-url>
   cd version-control
   ```

2. Check out the dev branch for development:
   ```bash
   git checkout dev
   ```

3. Create a new feature branch:
   ```bash
   git checkout -b feature/your-feature-name
   ```

## Contributing

1. Create a new branch from `dev`:
   ```bash
   git checkout dev
   git pull origin dev
   git checkout -b feature/your-feature
   ```

2. Make your changes and commit:
   ```bash
   git add .
   git commit -m "Add descriptive commit message"
   ```

3. Push to GitHub:
   ```bash
   git push origin feature/your-feature
   ```

4. Create a Pull Request on GitHub

## Branches

- `main`: Stable production branch
- `dev`: Development integration branch
- `feature/*`: Feature-specific branches

## Tags

- `v1.0`: Initial release

## Documentation

See the `docs/` directory for detailed documentation:
- `GIT_WORKFLOW.md`: Complete Git workflow explanation
- `TASKS.md`: Task completion checklist

## License

This project is for educational purposes.
