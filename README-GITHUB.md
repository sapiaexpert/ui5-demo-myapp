# 🚀 UI5 Demo Application - My First SAPUI5 App

A modern SAPUI5 application built with TypeScript, featuring best practices and clean architecture.

## 📋 Overview

This is a basic SAPUI5 TypeScript application created as a demonstration of UI5 development capabilities. It showcases:

- ✅ TypeScript implementation
- ✅ Modern UI5 project structure
- ✅ Internationalization (i18n)
- ✅ Component-based architecture
- ✅ Unit and integration tests
- ✅ ESLint code quality checks

## 🛠️ Technologies

- **Framework:** SAPUI5 1.141.1
- **Language:** TypeScript
- **Build Tool:** UI5 CLI
- **Package Manager:** NPM
- **Testing:** QUnit, OPA5
- **Linting:** ESLint

## 📦 Prerequisites

- Node.js >= 20.11.x
- NPM >= 8.0.0

## 🚀 Quick Start

### Installation

```bash
# Clone the repository
git clone https://github.com/YOUR-USERNAME/ui5-demo-myapp.git
cd ui5-demo-myapp

# Install dependencies
npm install
```

### Development

```bash
# Start development server
npm start

# Open in browser
# http://localhost:8080/index.html
```

### Build

```bash
# Build for production
npm run build

# Output will be in dist/ folder
```

### Testing

```bash
# Run all tests
npm test

# Run linter
npm run lint
```

## 📂 Project Structure

```
com.demo.myapp/
├── webapp/
│   ├── controller/          # Controllers
│   │   ├── App.controller.ts
│   │   ├── BaseController.ts
│   │   └── Main.controller.ts
│   ├── view/                # XML Views
│   │   ├── App.view.xml
│   │   └── Main.view.xml
│   ├── model/               # Data models and formatters
│   │   ├── formatter.ts
│   │   └── models.ts
│   ├── i18n/                # Translations
│   │   ├── i18n.properties
│   │   └── i18n_en.properties
│   ├── test/                # Tests
│   │   ├── integration/     # Integration tests (OPA5)
│   │   └── unit/           # Unit tests (QUnit)
│   ├── Component.ts         # Main component
│   ├── manifest.json        # App descriptor
│   └── index.html          # Entry point
├── ui5.yaml                 # UI5 tooling config
├── package.json             # Dependencies
└── tsconfig.json           # TypeScript config
```

## 🎯 Features

### Current Features
- ✅ Basic UI5 application structure
- ✅ TypeScript support
- ✅ i18n internationalization
- ✅ Responsive design
- ✅ Unit tests
- ✅ Integration tests
- ✅ ESLint configuration
- ✅ Hot reload in development

### Planned Features
- 🔄 OData service integration
- 🔄 Additional views (Detail, List)
- 🔄 Navigation between views
- 🔄 Form validation
- 🔄 Error handling
- 🔄 CI/CD pipeline

## 📖 Documentation

- [SAPUI5 Documentation](https://ui5.sap.com/)
- [TypeScript Documentation](https://www.typescriptlang.org/)
- [UI5 Tooling](https://sap.github.io/ui5-tooling/)

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

1. Fork the project
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'feat: add some amazing feature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📝 License

This project is licensed under the Apache 2.0 License - see the [LICENSE](LICENSE) file for details.

## 👥 Authors

- **Your Name** - *Initial work*

## 🙏 Acknowledgments

- SAP for SAPUI5 framework
- UI5 Community
- Open Source Contributors

## 📞 Support

For support and questions:
- Create an issue in this repository
- Check the [SAPUI5 Community](https://community.sap.com/topics/ui5)

---

Made with ❤️ using SAPUI5 and TypeScript
