const { defineConfig } = require("cypress");

module.exports = defineConfig({
  e2e: {
    // Dirección de la app: cy.visit("/login") abre http://localhost:8080/login
    baseUrl: "http://localhost:8080",
    // Dónde están las pruebas
    specPattern: "cypress/e2e/**/*.cy.js",
    // Por ahora no hacen falta comandos compartidos
    supportFile: false,
    // Sin capturas ni videos: el resultado se lee en el reporte
    screenshotOnRunFailure: false,
    video: false,
  },
});

