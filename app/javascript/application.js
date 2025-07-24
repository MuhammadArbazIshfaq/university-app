// Configure your import map in config/importmap.rb. Read more: https://github.com/rails/importmap-rails
import "@hotwired/turbo-rails";
import "controllers";

// Wait for Materialize to load from CDN
function waitForMaterialize() {
  if (typeof M !== "undefined") {
    console.log("Materialize loaded successfully!");
    initializeMaterialize();
  } else {
    console.log("Waiting for Materialize to load...");
    setTimeout(waitForMaterialize, 100);
  }
}

// Initialize Materialize CSS components when DOM is loaded
document.addEventListener("DOMContentLoaded", function () {
  console.log("DOM loaded, checking for Materialize...");
  waitForMaterialize();
});

// Initialize Materialize components after Turbo navigation
document.addEventListener("turbo:load", function () {
  console.log("Turbo loaded, checking for Materialize...");
  waitForMaterialize();
});

function initializeMaterialize() {
  console.log("Initializing Materialize components...");

  // Initialize dropdowns
  var dropdowns = document.querySelectorAll(".dropdown-trigger");
  if (dropdowns.length > 0) {
    console.log("Found " + dropdowns.length + " dropdown triggers");
    M.Dropdown.init(dropdowns, {
      hover: false,
      coverTrigger: false,
      constrainWidth: false,
      closeOnClick: true,
    });
    console.log("Dropdowns initialized");
  } else {
    console.log("No dropdown triggers found");
  }

  // Initialize sidenav
  var sidenavs = document.querySelectorAll(".sidenav");
  if (sidenavs.length > 0) {
    M.Sidenav.init(sidenavs);
    console.log("Sidenav initialized");
  }

  // Initialize other Materialize components
  var modals = document.querySelectorAll(".modal");
  if (modals.length > 0) {
    M.Modal.init(modals);
    console.log("Modals initialized");
  }

  var collapsibles = document.querySelectorAll(".collapsible");
  if (collapsibles.length > 0) {
    M.Collapsible.init(collapsibles);
    console.log("Collapsibles initialized");
  }
}
