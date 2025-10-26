// ============================================
// Event Management System - Client-Side Scripts
// ============================================

// Form Validation
document.addEventListener('DOMContentLoaded', function () {

    // Registration Form Validation
    const registerForm = document.querySelector('form[action="register"]');
    if (registerForm) {
        registerForm.addEventListener('submit', function (e) {
            const password = document.querySelector('input[name="password"]').value;
            const phone = document.querySelector('input[name="phone"]').value;

            // Password validation
            if (password.length < 6) {
                e.preventDefault();
                alert('Password must be at least 6 characters long!');
                return false;
            }

            // Phone validation
            if (!/^\d{10}$/.test(phone)) {
                e.preventDefault();
                alert('Please enter a valid 10-digit phone number!');
                return false;
            }
        });
    }

    // Event Form Validation
    const eventForm = document.querySelector('form[action="event"]');
    if (eventForm) {
        eventForm.addEventListener('submit', function (e) {
            const eventDate = new Date(document.querySelector('input[name="eventDate"]').value);
            const today = new Date();
            today.setHours(0, 0, 0, 0);

            if (eventDate < today) {
                e.preventDefault();
                alert('Event date cannot be in the past!');
                return false;
            }

            const totalSeats = parseInt(document.querySelector('input[name="totalSeats"]').value);
            if (totalSeats < 1) {
                e.preventDefault();
                alert('Total seats must be at least 1!');
                return false;
            }

            const ticketPrice = parseFloat(document.querySelector('input[name="ticketPrice"]').value);
            if (ticketPrice < 0) {
                e.preventDefault();
                alert('Ticket price cannot be negative!');
                return false;
            }
        });
    }

    // Booking Form Validation
    const bookingForm = document.querySelector('form[action="booking"]');
    if (bookingForm) {
        bookingForm.addEventListener('submit', function (e) {
            const tickets = parseInt(document.querySelector('input[name="tickets"]').value);
            const maxTickets = parseInt(document.querySelector('input[name="tickets"]').max);

            if (tickets < 1) {
                e.preventDefault();
                alert('Please select at least 1 ticket!');
                return false;
            }

            if (tickets > maxTickets) {
                e.preventDefault();
                alert(`Only ${maxTickets} seats available!`);
                return false;
            }

            return confirm(`Confirm booking of ${tickets} ticket(s)?`);
        });
    }
});

// Modal Functions
function showCreateForm() {
    document.getElementById('createEventForm').style.display = 'flex';
}

function hideCreateForm() {
    document.getElementById('createEventForm').style.display = 'none';
}

// Close modal when clicking outside
window.addEventListener('click', function (e) {
    const modal = document.getElementById('createEventForm');
    if (modal && e.target === modal) {
        hideCreateForm();
    }
});

// Auto-hide alerts after 5 seconds
document.addEventListener('DOMContentLoaded', function () {
    const alerts = document.querySelectorAll('.alert');
    alerts.forEach(function (alert) {
        setTimeout(function () {
            alert.style.opacity = '0';
            setTimeout(function () {
                alert.style.display = 'none';
            }, 500);
        }, 5000);
    });
});

// Search Enhancement
const searchForm = document.querySelector('.search-form');
if (searchForm) {
    const searchInput = searchForm.querySelector('input[name="search"]');
    if (searchInput) {
        searchInput.addEventListener('input', function () {
            if (this.value.length > 0) {
                searchForm.querySelector('button').textContent = 'Search';
            } else {
                searchForm.querySelector('button').textContent = 'Show All';
            }
        });
    }
}

// Confirm Delete Actions
function confirmDelete(itemName) {
    return confirm(`Are you sure you want to delete ${itemName}? This action cannot be undone.`);
}

// Format Currency
function formatCurrency(amount) {
    return '₹' + parseFloat(amount).toFixed(2);
}

// Calculate Total Amount (for booking)
function calculateTotal(tickets, pricePerTicket) {
    const total = tickets * pricePerTicket;
    const totalElement = document.getElementById('totalAmount');
    if (totalElement) {
        totalElement.textContent = formatCurrency(total);
    }
}

// Update ticket count and total
const ticketInput = document.querySelector('input[name="tickets"]');
if (ticketInput) {
    const pricePerTicket = parseFloat(ticketInput.dataset.price) || 0;
    ticketInput.addEventListener('input', function () {
        calculateTotal(parseInt(this.value) || 0, pricePerTicket);
    });
}

// Print Ticket Function
function printTicket(registrationId) {
    window.print();
}

// Export Data to CSV (for organizers)
function exportToCSV(tableId, filename) {
    const table = document.getElementById(tableId);
    if (!table) return;

    let csv = [];
    const rows = table.querySelectorAll('tr');

    rows.forEach(function (row) {
        const cols = row.querySelectorAll('td, th');
        const csvRow = [];
        cols.forEach(function (col) {
            csvRow.push('"' + col.textContent.trim() + '"');
        });
        csv.push(csvRow.join(','));
    });

    const csvContent = csv.join('\n');
    const blob = new Blob([csvContent], { type: 'text/csv' });
    const url = window.URL.createObjectURL(blob);
    const a = document.createElement('a');
    a.href = url;
    a.download = filename + '.csv';
    a.click();
    window.URL.revokeObjectURL(url);
}

// Smooth Scroll
document.querySelectorAll('a[href^="#"]').forEach(anchor => {
    anchor.addEventListener('click', function (e) {
        e.preventDefault();
        const target = document.querySelector(this.getAttribute('href'));
        if (target) {
            target.scrollIntoView({
                behavior: 'smooth',
                block: 'start'
            });
        }
    });
});

// Loading Spinner
function showLoading() {
    const spinner = document.createElement('div');
    spinner.id = 'loadingSpinner';
    spinner.innerHTML = '<div class="spinner"></div>';
    spinner.style.cssText = 'position:fixed;top:0;left:0;width:100%;height:100%;background:rgba(0,0,0,0.5);display:flex;align-items:center;justify-content:center;z-index:9999;';
    document.body.appendChild(spinner);
}

function hideLoading() {
    const spinner = document.getElementById('loadingSpinner');
    if (spinner) {
        spinner.remove();
    }
}

// Console message
console.log('%c🎪 EventHub - Event Management System', 'color: #667eea; font-size: 20px; font-weight: bold;');
console.log('%cDeveloped with ❤️ using Java, JSP, and MySQL', 'color: #764ba2; font-size: 14px;');