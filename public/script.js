/**
 * Display formatted JSON response in the result box
 * @param {Object} data - The data to display
 */
function displayResult(data) {
    const resultBox = document.getElementById('result');
    resultBox.textContent = JSON.stringify(data, null, 2);
    resultBox.style.color = '#27ae60';
}

/**
 * Display error message in the result box
 * @param {string} error - The error message to display
 */
function displayError(error) {
    const resultBox = document.getElementById('result');
    resultBox.textContent = `Error: ${error}`;
    resultBox.style.color = '#e74c3c';
}

/**
 * Test the health endpoint
 */
async function testHealth() {
    try {
        const response = await fetch('/api/health');
        const data = await response.json();
        displayResult(data);
    } catch (error) {
        displayError(error.message);
    }
}

/**
 * Test the users endpoint
 */
async function testUsers() {
    try {
        const response = await fetch('/api/users');
        const data = await response.json();
        displayResult(data);
    } catch (error) {
        displayError(error.message);
    }
}

/**
 * Test the echo endpoint with sample text
 */
async function testEcho() {
    const text = 'Hello from Haskell!';
    try {
        const response = await fetch(`/api/echo/${encodeURIComponent(text)}`);
        const data = await response.json();
        displayResult(data);
    } catch (error) {
        displayError(error.message);
    }
}

/**
 * Handle user form submission
 * @param {Event} event - The form submission event
 */
async function handleUserSubmit(event) {
    event.preventDefault();
    
    const formData = new FormData(event.target);
    const user = {
        userId: parseInt(formData.get('userId')),
        userName: formData.get('userName'),
        userEmail: formData.get('userEmail')
    };
    
    try {
        const response = await fetch('/api/users', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json'
            },
            body: JSON.stringify(user)
        });
        
        const data = await response.json();
        displayResult(data);
        
        if (data.success) {
            event.target.reset();
        }
    } catch (error) {
        displayError(error.message);
    }
}

// Set up form submission handler when the DOM is loaded
document.addEventListener('DOMContentLoaded', () => {
    const userForm = document.getElementById('userForm');
    userForm.addEventListener('submit', handleUserSubmit);
});

