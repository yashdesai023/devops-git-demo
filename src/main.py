#!/usr/bin/env python3
"""
DevOps Version Control Demo Application

This is a sample application demonstrating proper code structure
for a DevOps project using Git version control.
"""

import logging
import sys
from datetime import datetime


class Application:
    """Main application class for DevOps demo."""
    
    def __init__(self):
        self.name = "DevOps Git Demo"
        self.version = "1.0.0"
        self.setup_logging()
    
    def setup_logging(self):
        """Configure logging for the application."""
        logging.basicConfig(
            level=logging.INFO,
            format='%(asctime)s - %(name)s - %(levelname)s - %(message)s',
            handlers=[
                logging.StreamHandler(sys.stdout),
                logging.FileHandler('app.log')
            ]
        )
        self.logger = logging.getLogger(self.name)
    
    def get_info(self):
        """Return application information."""
        return {
            'name': self.name,
            'version': self.version,
            'timestamp': datetime.now().isoformat()
        }
    
    def run(self):
        """Run the main application."""
        self.logger.info(f"Starting {self.name} v{self.version}")
        
        info = self.get_info()
        self.logger.info(f"Application Info: {info}")
        
        print("=" * 50)
        print(f"Application: {info['name']}")
        print(f"Version: {info['version']}")
        print(f"Timestamp: {info['timestamp']}")
        print("=" * 50)
        print("\nThis project demonstrates Git version control best practices.")
        print("See README.md and docs/ for documentation.")
        print("=" * 50)
        
        self.logger.info("Application completed successfully")
        return 0


def main():
    """Entry point for the application."""
    app = Application()
    return app.run()


if __name__ == "__main__":
    sys.exit(main())
