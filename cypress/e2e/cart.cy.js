describe("Fastorder shopping cart", () => {
  it("shows kiosk products in the shopping cart", () => {
    cy.visit("/Plantillaweb/cliente", {
      onBeforeLoad(win) {
        win.localStorage.setItem("kioskRestauranteActivo", "burgerking");
        win.localStorage.removeItem("fastorder_carrito_items");
      },
    });

    cy.get("#kioskBarItemsCount").should("contain", "vacía");
    cy.get(".btn-kiosk-add-quick").eq(0).click();
    cy.get(".btn-kiosk-add-quick").eq(1).click();
    cy.window().its("localStorage.fastorder_carrito_items").should("not.be.empty");
    cy.get("#kioskBarItemsCount").should("contain", "2 productos seleccionados");
    cy.contains("button", "Ver Mi Carrito").click();
    cy.get("#drawerItemsList .skyrise-tr").should("have.length", 2);
    cy.get("#drawerItemsList").should("contain", "Whopper Clásica");
    cy.get("#drawerItemsList").should("contain", "Whopper Doble con Queso");
    cy.get("#drawerTotalText").should("contain", "S/ 46.26");
  });
});
