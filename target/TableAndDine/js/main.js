/**
 * Table and Dine - JavaScript Helpers
 */

function fillAdminCredentials() {
    var emailField = document.getElementById("loginEmail");
    var passField = document.getElementById("loginPassword");
    if (emailField && passField) {
        emailField.value = "admin@tableanddine.com";
        passField.value = "admin123";
    }
}

function fillCustomerCredentials() {
    var emailField = document.getElementById("loginEmail");
    var passField = document.getElementById("loginPassword");
    if (emailField && passField) {
        emailField.value = "rahul@gmail.com";
        passField.value = "customer123";
    }
}

function selectTableCard(tableId, capacity, tableNumber) {
    document.querySelectorAll('.table-selection-card').forEach(function(card) {
        card.classList.remove('selected');
    });
    var target = document.getElementById('table-card-' + tableId);
    if (target) {
        target.classList.add('selected');
    }
    var hiddenInput = document.getElementById('selectedTableId');
    if (hiddenInput) {
        hiddenInput.value = tableId;
    }
    var label = document.getElementById('selectedTableDisplay');
    if (label) {
        label.innerText = tableNumber + " (Max: " + capacity + " Guests)";
    }
}
