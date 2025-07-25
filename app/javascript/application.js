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
  // Destroy existing instances before reinitializing
  destroyMaterializeInstances();
  waitForMaterialize();
});

// Additional event listener for Turbo frame loads
document.addEventListener("turbo:frame-load", function () {
  console.log("Turbo frame loaded, checking for Materialize...");
  destroyMaterializeInstances();
  waitForMaterialize();
});

// Handle Turbo render events
document.addEventListener("turbo:render", function () {
  console.log("Turbo rendered, checking for Materialize...");
  destroyMaterializeInstances();
  waitForMaterialize();
});

// Destroy Materialize instances before page unload
document.addEventListener("turbo:before-cache", function () {
  console.log("Destroying Materialize instances before caching...");
  destroyMaterializeInstances();
});

function destroyMaterializeInstances() {
  // Only destroy if Materialize is loaded
  if (typeof M === "undefined") {
    console.log("Materialize not loaded, skipping destroy");
    return;
  }

  console.log("Destroying existing Materialize instances...");

  // Destroy dropdowns
  var dropdowns = document.querySelectorAll(".dropdown-trigger");
  dropdowns.forEach(function (dropdown) {
    var instance = M.Dropdown.getInstance(dropdown);
    if (instance) {
      instance.destroy();
      console.log("Destroyed dropdown instance");
    }
  });

  // Destroy sidenav
  var sidenavs = document.querySelectorAll(".sidenav");
  sidenavs.forEach(function (sidenav) {
    var instance = M.Sidenav.getInstance(sidenav);
    if (instance) {
      instance.destroy();
      console.log("Destroyed sidenav instance");
    }
  });

  // Destroy modals
  var modals = document.querySelectorAll(".modal");
  modals.forEach(function (modal) {
    var instance = M.Modal.getInstance(modal);
    if (instance) {
      instance.destroy();
    }
  });

  // Destroy collapsibles
  var collapsibles = document.querySelectorAll(".collapsible");
  collapsibles.forEach(function (collapsible) {
    var instance = M.Collapsible.getInstance(collapsible);
    if (instance) {
      instance.destroy();
    }
  });
}

function initializeMaterialize() {
  console.log("Initializing Materialize components...");

  // Use a small delay to ensure DOM is fully ready
  setTimeout(function () {
    // Double-check that Materialize is still loaded
    if (typeof M === "undefined") {
      console.log("Materialize not available during initialization");
      return;
    }

    // Initialize dropdowns
    var dropdowns = document.querySelectorAll(".dropdown-trigger");
    console.log("Looking for dropdown triggers...", dropdowns);
    if (dropdowns.length > 0) {
      console.log("Found " + dropdowns.length + " dropdown triggers");

      // Log each dropdown element
      dropdowns.forEach(function (dropdown, index) {
        console.log(
          "Dropdown " + index + ":",
          dropdown,
          "data-target:",
          dropdown.getAttribute("data-target")
        );
      });

      M.Dropdown.init(dropdowns, {
        hover: false,
        coverTrigger: false,
        constrainWidth: false,
        closeOnClick: true,
        alignment: "left",
        autoTrigger: true,
        onOpenStart: function () {
          console.log("Dropdown opening...");
        },
        onCloseStart: function () {
          console.log("Dropdown closing...");
        },
      });
      console.log("Dropdowns initialized successfully");
    } else {
      console.log("No dropdown triggers found in DOM");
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
  }, 100); // Increased delay to 100ms to ensure DOM is ready
}
