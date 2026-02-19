#!/usr/bin/env python3
"""
Test suite for DevOps Demo Application
"""

import unittest
import sys
import os

# Add src directory to path
sys.path.insert(0, os.path.join(os.path.dirname(__file__), '..', 'src'))

from main import Application


class TestApplication(unittest.TestCase):
    """Test cases for Application class."""
    
    def setUp(self):
        """Set up test fixtures."""
        self.app = Application()
    
    def test_app_initialization(self):
        """Test that Application initializes correctly."""
        self.assertEqual(self.app.name, "DevOps Git Demo")
        self.assertEqual(self.app.version, "1.0.0")
    
    def test_get_info(self):
        """Test get_info method returns correct structure."""
        info = self.app.get_info()
        self.assertIn('name', info)
        self.assertIn('version', info)
        self.assertIn('timestamp', info)
        self.assertEqual(info['name'], "DevOps Git Demo")
        self.assertEqual(info['version'], "1.0.0")
    
    def test_run_method(self):
        """Test that run method returns 0 on success."""
        result = self.app.run()
        self.assertEqual(result, 0)


class TestConfig(unittest.TestCase):
    """Test cases for configuration."""
    
    def test_config_file_exists(self):
        """Test that config.ini file exists."""
        config_path = os.path.join(os.path.dirname(__file__), '..', 'config.ini')
        self.assertTrue(os.path.exists(config_path))


if __name__ == '__main__':
    unittest.main()
