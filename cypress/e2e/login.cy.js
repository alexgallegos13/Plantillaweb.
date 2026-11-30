// Pruebas de la pantalla de inicio de sesión.
// No usan credenciales reales ni modifican datos de la base.
describe("Inicio de sesión", () => {
  it("muestra el formulario de login", () => {
    cy.visit("/login");

    cy.contains("h1", "Iniciar sesión").should("be.visible");
    cy.get("#usuario").should("be.visible");
    cy.get("#password").should("be.visible");
    cy.contains("button", "Ingresar al sistema").should("be.visible");
  });

  it("envía al login a quien entra al dashboard sin sesión", () => {
    cy.visit("/dashboard");

    cy.location("pathname").should("eq", "/login");
  });

  it("rechaza un usuario o contraseña incorrectos", () => {
    cy.visit("/login");

    cy.get("#usuario").type("usuario_inexistente_cypress");
    cy.get("#password").type("clave-incorrecta");
    cy.contains("button", "Ingresar al sistema").click();

    cy.location("pathname").should("eq", "/login");
    cy.get(".swal2-title").should("have.text", "Usuario o contraseña incorrectos");
  });

  // Ejercicio práctico del manual (Paso 11)
  it("indica cómo recuperar la contraseña", () => {
    cy.visit("/login");

    cy.get("#linkOlvido").click();

    cy.get(".swal2-title").should("have.text", "Recuperar contraseña");
  });
});

