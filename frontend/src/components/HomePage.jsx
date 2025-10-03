// src/pages/HomePage.jsx
import React, { useEffect } from 'react';
import '../styles/HomePage.css'; // Ensure case matches (HomePage.css)

const HomePage = () => {
  useEffect(() => {
    // Add homepage-body class to body
    document.body.classList.add('homepage-body');
    return () => {
      // Remove class on unmount to avoid affecting other pages
      document.body.classList.remove('homepage-body');
    };
  }, []);

  return (
    <div className="home-page">
      <div className="home-header">
        <h1>Welcome to Our Reporting System</h1>
        <p>Streamline academic reporting for students, professors, and administrators.</p>
      </div>
      <div className="home-buttons">
        <button className="btn btn-primary">Get Started</button>
        <button className="btn btn-secondary">Learn More</button>
      </div>
      <div className="home-intro">
        <p>Our platform provides a seamless, professional solution for managing and tracking academic progress.</p>
      </div>
    </div>
  );
};

export default HomePage;