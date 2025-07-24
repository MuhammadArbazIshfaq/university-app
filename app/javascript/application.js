// Configure your import map in config/importmap.rb. Read more: https://github.com/rails/importmap-rails
import "@hotwired/turbo-rails";
import "controllers";
import "materialize-css";

// Initialize Materialize CSS components
document.addEventListener("DOMContentLoaded", function () {
  // Initialize sidenav
  var elems = document.querySelectorAll(".sidenav");
  var instances = M.Sidenav.init(elems);

  // Initialize other Materialize components as needed
  var dropdowns = document.querySelectorAll(".dropdown-trigger");
  var dropdownInstances = M.Dropdown.init(dropdowns);
});
