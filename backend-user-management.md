# What, How, Why: Authentication & User Management

## 1. Why (The Purpose/Core Belief)

- **Why it exists**: To establish a secure and trustworthy foundation for personal financial data. Financial information is highly sensitive, and users need absolute confidence that their data is private, protected from unauthorized access, and managed exclusively by them.

- **Core Value**: To provide users with security, privacy, and exclusive control over their financial information, ensuring that only they can access and manage their personal finances within the application. It builds trust and enables personalized financial management by recognizing and authenticating each unique user.

## 2. How (The Process/Differentiating Factors)

- **How it's achieved**: By implementing industry-standard security practices and robust mechanisms for user identity verification and session management.

  - **Secure Credential Handling**: Passwords are never stored directly but are securely encoded using `BCryptPasswordEncoder` before storage, protecting against data breaches.

  - **Stateless Authentication (JWT)**: Utilizes JSON Web Tokens (JWTs) for API authentication, enabling scalable, stateless sessions. This means the server doesn't need to store session data, improving performance and simplifying horizontal scaling.

  - **Refresh Token Mechanism**: Employs refresh tokens alongside short-lived access tokens to enhance security (limiting exposure of access tokens) while maintaining a seamless user experience (avoiding frequent re-logins).

  - **Password Recovery Flow**: Provides a secure "Forgot Password" process involving unique, time-limited reset tokens sent via email, ensuring that only the legitimate user can regain access to their account even if their password is forgotten.

  - **Role-Based Access Control**: Differentiates user privileges (e.g., `USER` role) using Spring Security's `@PreAuthorize`, ensuring users only interact with their own data and authorized functionalities.

  - **Custom User Details Service**: Integrates seamlessly with Spring Security by loading user-specific authentication and authorization details from the database.

  - **Centralized Exception Handling**: Uses `GlobalExceptionHandler` to provide consistent and informative error responses for authentication and user-related issues (e.g., duplicate email, invalid credentials, expired tokens).

## 3. What (The Tangible Features)

- **What it provides**: The concrete functionalities available to users and managed by the system.

  - **User Registration**: Allows new users to securely create an account with a unique email and password.

  - **User Login**: Authenticates existing users, granting them access to the application's features and issuing an access token and refresh token.

  - **User Logout**: Terminates the user's session, invalidating refresh tokens and potentially blacklisting access tokens to prevent further unauthorized use.

  - **User Profile Management**: Enables users to view and update their personal profile information (e.g., name, profile image URL).

  - **Password Change**: Allows logged-in users to update their password securely.

  - **Password Reset**: Provides a mechanism for users to regain access to their account if they forget their password, involving email-based token verification.

  - **Token Refresh**: Allows the client to obtain a new access token using a refresh token without requiring the user to re-enter credentials.
