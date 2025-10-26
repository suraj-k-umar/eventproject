# 🤝 Contributing to Event Management System

Thank you for your interest in contributing! This document provides guidelines for contributing to this project.

---

## 📋 Table of Contents

1. [Code of Conduct](#code-of-conduct)
2. [How to Contribute](#how-to-contribute)
3. [Development Setup](#development-setup)
4. [Coding Standards](#coding-standards)
5. [Commit Guidelines](#commit-guidelines)
6. [Pull Request Process](#pull-request-process)

---

## 📜 Code of Conduct

### Our Standards

- Be respectful and inclusive
- Accept constructive criticism
- Focus on what's best for the project
- Show empathy towards others

---

## 🛠️ How to Contribute

### Types of Contributions

1. **Bug Reports** 🐛
   - Check existing issues first
   - Provide detailed steps to reproduce
   - Include error messages and logs

2. **Feature Requests** ✨
   - Describe the feature clearly
   - Explain the use case
   - Suggest implementation if possible

3. **Code Contributions** 💻
   - Bug fixes
   - New features
   - Performance improvements
   - Documentation updates

4. **Documentation** 📚
   - Fix typos
   - Improve explanations
   - Add examples
   - Translate content

---

## 🚀 Development Setup

### Prerequisites

```bash
# Install required tools
- JDK 11+
- Maven 3.6+
- MySQL 8.0+
- Git
```

### Fork and Clone

```bash
# Fork the repository on GitHub
# Clone your fork
git clone https://github.com/YOUR_USERNAME/EventManagementSystem.git
cd EventManagementSystem

# Add upstream remote
git remote add upstream https://github.com/ORIGINAL_OWNER/EventManagementSystem.git
```

### Setup Development Environment

```bash
# Create database
mysql -u root -p < database/schema.sql

# Build project
mvn clean install

# Run tests
mvn test
```

---

## 📝 Coding Standards

### Java Code Style

```java
// Class naming: PascalCase
public class EventDAO { }

// Method naming: camelCase
public List<Event> getAllEvents() { }

// Constants: UPPER_SNAKE_CASE
private static final String DB_URL = "...";

// Variables: camelCase
int totalSeats = 100;

// Always use braces
if (condition) {
    doSomething();
}

// Add Javadoc for public methods
/**
 * Retrieves all active events from database
 * @return List of Event objects
 */
public List<Event> getAllActiveEvents() { }
```

### JSP/HTML Guidelines

```jsp
<!-- Use proper indentation -->
<div class="container">
    <h1>Title</h1>
    <p>Content</p>
</div>

<!-- Use meaningful class names -->
<div class="event-card">
    <h3 class="event-title">...</h3>
</div>

<!-- Add comments for complex sections -->
<%-- User authentication check --%>
<% if (session.getAttribute("user") != null) { %>
    ...
<% } %>
```

### CSS Guidelines

```css
/* Use consistent naming */
.event-card { }
.event-card__title { }
.event-card--featured { }

/* Group related properties */
.button {
    /* Display */
    display: inline-block;
    
    /* Box Model */
    padding: 1rem;
    margin: 0.5rem;
    
    /* Typography */
    font-size: 1rem;
    color: white;
    
    /* Visual */
    background: blue;
    border-radius: 5px;
}

/* Use comments */
/* Header Navigation Styles */
.navbar { }
```

---

## 📌 Commit Guidelines

### Commit Message Format

```
<type>(<scope>): <subject>

<body>

<footer>
```

### Types

- `feat`: New feature
- `fix`: Bug fix
- `docs`: Documentation changes
- `style`: Code style changes (formatting)
- `refactor`: Code refactoring
- `test`: Adding tests
- `chore`: Maintenance tasks

### Examples

```bash
# Good commit messages
feat(booking): add email confirmation after booking
fix(login): resolve session timeout issue
docs(readme): update deployment instructions
style(css): improve responsive design for mobile

# Bad commit messages
❌ fixed stuff
❌ update
❌ changes
```

### Commit Best Practices

```bash
# Make small, focused commits
git add EventDAO.java
git commit -m "feat(dao): add search events by category method"

# Not: Add all files with vague message
❌ git add .
❌ git commit -m "updates"
```

---

## 🔄 Pull Request Process

### Before Submitting

1. **Update your fork**
```bash
git fetch upstream
git checkout main
git merge upstream/main
```

2. **Create a feature branch**
```bash
git checkout -b feature/add-payment-gateway
```

3. **Make your changes**
```bash
# Edit files
# Add tests
# Update documentation
```

4. **Test thoroughly**
```bash
mvn clean install
mvn test
# Manual testing
```

5. **Commit changes**
```bash
git add .
git commit -m "feat(payment): integrate Razorpay payment gateway"
```

6. **Push to your fork**
```bash
git push origin feature/add-payment-gateway
```

### Creating Pull Request

1. Go to GitHub repository
2. Click "New Pull Request"
3. Select your branch
4. Fill PR template:

```markdown
## Description
Brief description of changes

## Type of Change
- [ ] Bug fix
- [ ] New feature
- [ ] Documentation update

## Testing
How has this been tested?

## Screenshots (if applicable)
Add screenshots here

## Checklist
- [ ] Code follows style guidelines
- [ ] Self-reviewed code
- [ ] Commented complex code
- [ ] Updated documentation
- [ ] No new warnings
- [ ] Added tests
- [ ] All tests pass
```

### After Submitting PR

- Respond to review comments
- Make requested changes
- Keep PR updated with main branch
- Be patient and respectful

---

## 🧪 Testing Guidelines

### Unit Tests

```java
// Example test class
public class EventDAOTest {
    
    @Test
    public void testCreateEvent() {
        EventDAO dao = new EventDAO();
        Event event = new Event(...);
        
        boolean result = dao.createEvent(event);
        
        assertTrue(result);
    }
}
```

### Test Coverage

- Aim for 70%+ code coverage
- Test edge cases
- Test error handling
- Test database operations

---

## 📚 Documentation Guidelines

### Code Comments

```java
// Good comments explain WHY
// Check if seats available before booking
if (availableSeats >= ticketsRequested) {
    processBooking();
}

// Bad comments state the obvious
// ❌ Set available seats to available seats minus tickets booked
availableSeats = availableSeats - ticketsBooked;
```

### README Updates

- Keep examples current
- Update screenshots if UI changes
- Maintain table of contents
- Check all links work

---

## 🎯 Priority Areas for Contribution

### High Priority
- [ ] Email notification system
- [ ] QR code generation for tickets
- [ ] Payment gateway integration
- [ ] Password encryption (BCrypt)
- [ ] Unit tests for all DAOs

### Medium Priority
- [ ] Event categories with icons
- [ ] User profile management
- [ ] Event reviews and ratings
- [ ] Advanced search filters
- [ ] Export reports to PDF

### Low Priority
- [ ] Dark mode support
- [ ] Multi-language support
- [ ] Social media sharing
- [ ] Event recommendations
- [ ] Mobile app

---

## ❓ Questions?

### Where to Ask

- **Bug Reports**: GitHub Issues
- **Feature Requests**: GitHub Issues
- **General Questions**: GitHub Discussions
- **Security Issues**: Email privately

### Response Time

- We aim to respond within 48 hours
- Complex issues may take longer
- Be patient and respectful

---

## 🏆 Recognition

Contributors will be:
- Listed in CONTRIBUTORS.md
- Mentioned in release notes
- Credited in documentation

---

## 📄 License

By contributing, you agree that your contributions will be licensed under the same license as the project (MIT License).

---

## 🙏 Thank You!

Every contribution, no matter how small, is valuable and appreciated!

**Happy Coding! 🚀**