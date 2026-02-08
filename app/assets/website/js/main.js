let allProperties = JSON.parse(localStorage.getItem('allProperties')) || [
    {
        _id: '1',
        title: 'Luxury 5 Bedroom Villa in DHA Phase 6',
        description: 'Beautiful 5 bedroom villa with modern amenities, swimming pool, and garden.',
        price: 85000000,
        category: 'sale',
        propertyType: 'villa',
        city: 'Karachi',
        area: 'DHA Phase 6',
        address: 'Street 12, DHA Phase 6, Karachi',
        bedrooms: 5,
        bathrooms: 6,
        size: 5000,
        images: ['https://images.unsplash.com/photo-1613490493576-7fde63acd811?w=800'],
        features: ['Swimming Pool', 'Garden', 'Parking', 'Security', 'Gym'],
        ownerName: 'Ahmed Khan',
        ownerPhone: '0300-1234567',
        ownerEmail: 'ahmed@example.com',
        userId: 'demo',
        datePosted: new Date('2024-01-15').toISOString(),
        viewCount: 245,
        featured: true
    },
    {
        _id: '2',
        title: 'Modern 3 Bedroom Apartment in Bahria Town',
        description: 'Spacious 3 bedroom apartment with all modern facilities.',
        price: 35000,
        category: 'rent',
        propertyType: 'apartment',
        city: 'Lahore',
        area: 'Bahria Town',
        address: 'Sector C, Bahria Town, Lahore',
        bedrooms: 3,
        bathrooms: 3,
        size: 1800,
        images: ['https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?w=800'],
        features: ['Elevator', 'Parking', 'Security', 'Backup Generator'],
        ownerName: 'Fatima Ali',
        ownerPhone: '0321-9876543',
        ownerEmail: 'fatima@example.com',
        userId: 'demo',
        datePosted: new Date('2024-01-20').toISOString(),
        viewCount: 189,
        featured: false
    },
    {
        _id: '3',
        title: '4 Bedroom House for Rent in Gulberg',
        description: 'Well-maintained 4 bedroom house in prime location.',
        price: 55000,
        category: 'rent',
        propertyType: 'house',
        city: 'Lahore',
        area: 'Gulberg',
        address: 'Block M, Gulberg III, Lahore',
        bedrooms: 4,
        bathrooms: 4,
        size: 2500,
        images: ['https://images.unsplash.com/photo-1568605114967-8130f3a36994?w=800'],
        features: ['Garden', 'Parking', 'Servant Quarter'],
        ownerName: 'Ayesha Malik',
        ownerPhone: '0300-7777777',
        ownerEmail: 'ayesha@example.com',
        userId: 'demo',
        datePosted: new Date('2024-01-18').toISOString(),
        viewCount: 156,
        featured: true
    },
    {
        _id: '4',
        title: 'Beautiful 3 Bedroom House for Sale in Model Town',
        description: 'Newly constructed house with modern design.',
        price: 45000000,
        category: 'sale',
        propertyType: 'house',
        city: 'Lahore',
        area: 'Model Town',
        address: 'Block B, Model Town, Lahore',
        bedrooms: 3,
        bathrooms: 3,
        size: 2000,
        images: ['https://images.unsplash.com/photo-1600585154340-be6161a56a0c?w=800'],
        features: ['Modern Kitchen', 'Parking', 'Garden'],
        ownerName: 'Ali Hassan',
        ownerPhone: '0333-4444444',
        ownerEmail: 'ali@example.com',
        userId: 'demo',
        datePosted: new Date('2024-01-22').toISOString(),
        viewCount: 312,
        featured: false
    },
    {
        _id: '5',
        title: '2 Bedroom Apartment for Rent in Clifton',
        description: 'Cozy apartment with sea view.',
        price: 45000,
        category: 'rent',
        propertyType: 'apartment',
        city: 'Karachi',
        area: 'Clifton',
        address: 'Block 5, Clifton, Karachi',
        bedrooms: 2,
        bathrooms: 2,
        size: 1200,
        images: ['https://images.unsplash.com/photo-1545324418-cc1a3fa10c00?w=800'],
        features: ['Sea View', 'Parking', 'Security'],
        ownerName: 'Sara Ahmed',
        ownerPhone: '0321-5555555',
        ownerEmail: 'sara@example.com',
        userId: 'demo',
        datePosted: new Date('2024-01-25').toISOString(),
        viewCount: 98,
        featured: true
    },
    {
        _id: '6',
        title: 'Spacious 5 Bedroom House for Sale in F-7',
        description: 'Large family house in prime Islamabad location.',
        price: 95000000,
        category: 'sale',
        propertyType: 'house',
        city: 'Islamabad',
        area: 'F-7',
        address: 'Street 25, F-7/3, Islamabad',
        bedrooms: 5,
        bathrooms: 5,
        size: 4500,
        images: ['https://images.unsplash.com/photo-1600596542815-ffad4c1539a9?w=800'],
        features: ['Large Garden', 'Parking', 'Servant Quarter', 'Study Room'],
        ownerName: 'Imran Khan',
        ownerPhone: '0300-9999999',
        ownerEmail: 'imran@example.com',
        userId: 'demo',
        datePosted: new Date('2024-01-10').toISOString(),
        viewCount: 421,
        featured: false
    },
    {
        _id: '7',
        title: 'Luxury Villa with Pool in DHA Phase 8',
        description: 'Ultra-modern villa with private swimming pool and gym.',
        price: 150000000,
        category: 'sale',
        propertyType: 'villa',
        city: 'Karachi',
        area: 'DHA Phase 8',
        address: 'Street 5, DHA Phase 8, Karachi',
        bedrooms: 6,
        bathrooms: 7,
        size: 6500,
        images: ['https://images.unsplash.com/photo-1512917774080-9991f1c4c750?w=800'],
        features: ['Swimming Pool', 'Gym', 'Home Theater', 'Smart Home', 'Garden'],
        ownerName: 'Kamran Sheikh',
        ownerPhone: '0300-1111111',
        ownerEmail: 'kamran@example.com',
        userId: 'demo',
        datePosted: new Date('2024-01-12').toISOString(),
        viewCount: 567,
        featured: true
    },
    {
        _id: '8',
        title: '3 Bedroom Penthouse in Emaar Tower',
        description: 'Stunning penthouse with panoramic city views.',
        price: 120000,
        category: 'rent',
        propertyType: 'apartment',
        city: 'Karachi',
        area: 'Clifton',
        address: 'Emaar Tower, Clifton, Karachi',
        bedrooms: 3,
        bathrooms: 4,
        size: 3000,
        images: ['https://images.unsplash.com/photo-1515263487990-61b07816b324?w=800'],
        features: ['Penthouse', 'City View', 'Gym', 'Pool', 'Concierge'],
        ownerName: 'Hina Tariq',
        ownerPhone: '0321-2222222',
        ownerEmail: 'hina@example.com',
        userId: 'demo',
        datePosted: new Date('2024-01-28').toISOString(),
        viewCount: 134,
        featured: false
    },
    {
        _id: '9',
        title: '4 Bedroom Farmhouse in Bedian Road',
        description: 'Peaceful farmhouse with large land.',
        price: 65000000,
        category: 'sale',
        propertyType: 'house',
        city: 'Lahore',
        area: 'Bedian Road',
        address: 'Bedian Road, Lahore',
        bedrooms: 4,
        bathrooms: 4,
        size: 8000,
        images: ['https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?w=800'],
        features: ['Farmland', 'Orchard', 'Parking', 'Servant Quarter'],
        ownerName: 'Usman Ghani',
        ownerPhone: '0300-3333333',
        ownerEmail: 'usman@example.com',
        userId: 'demo',
        datePosted: new Date('2024-01-14').toISOString(),
        viewCount: 278,
        featured: true
    }
];
let cities = ['Karachi', 'Lahore', 'Islamabad'];
let selectedCategory = 'sale';
let currentUser = JSON.parse(localStorage.getItem('currentUser')) || null;
let userFavorites = JSON.parse(localStorage.getItem('userFavorites')) || [];

// Save properties to localStorage whenever changed
function saveProperties() {
    localStorage.setItem('allProperties', JSON.stringify(allProperties));
}

// Toggle favorite
function toggleFavorite(propertyId) {
    if (!currentUser) {
        alert('Please login to save favorites');
        window.location.href = 'login.html';
        return;
    }
    
    const index = userFavorites.indexOf(propertyId);
    if (index > -1) {
        userFavorites.splice(index, 1);
    } else {
        userFavorites.push(propertyId);
    }
    localStorage.setItem('userFavorites', JSON.stringify(userFavorites));
}

// Increment view count
function incrementViewCount(propertyId) {
    const property = allProperties.find(p => p._id === propertyId);
    if (property) {
        property.viewCount = (property.viewCount || 0) + 1;
        saveProperties();
    }
}

// Get time ago
function getTimeAgo(dateString) {
    const date = new Date(dateString);
    const now = new Date();
    const seconds = Math.floor((now - date) / 1000);
    
    if (seconds < 60) return 'Just now';
    if (seconds < 3600) return Math.floor(seconds / 60) + ' minutes ago';
    if (seconds < 86400) return Math.floor(seconds / 3600) + ' hours ago';
    if (seconds < 2592000) return Math.floor(seconds / 86400) + ' days ago';
    return Math.floor(seconds / 2592000) + ' months ago';
}

document.addEventListener('DOMContentLoaded', () => {
    loadProperties();
    loadCities();
    
    // Initialize tabs
    document.querySelectorAll('.tab-btn').forEach(btn => {
        btn.addEventListener('click', () => {
            document.querySelectorAll('.tab-btn').forEach(b => b.classList.remove('active'));
            btn.classList.add('active');
            selectedCategory = btn.dataset.tab;
        });
    });
    
    // Search on Enter
    document.getElementById('searchInput')?.addEventListener('keypress', (e) => {
        if (e.key === 'Enter') searchProperties();
    });
});

async function loadProperties() {
    displayFeaturedProperties(allProperties.slice(0, 9));
    updateStats();
}

async function loadCities() {
    const cityFilter = document.getElementById('cityFilter');
    if (cityFilter) {
        cities.forEach(city => {
            const option = document.createElement('option');
            option.value = city;
            option.textContent = city;
            cityFilter.appendChild(option);
        });
    }
}

function displayFeaturedProperties(properties) {
    const grid = document.getElementById('featuredProperties');
    if (!grid) return;
    
    if (properties.length === 0) {
        grid.innerHTML = '<p style="text-align: center; grid-column: 1/-1; color: var(--gray);">No properties found</p>';
        return;
    }
    
    const propertyImages = [
        'https://images.unsplash.com/photo-1568605114967-8130f3a36994?w=800',
        'https://images.unsplash.com/photo-1613490493576-7fde63acd811?w=800',
        'https://images.unsplash.com/photo-1545324418-cc1a3fa10c00?w=800',
        'https://images.unsplash.com/photo-1512917774080-9991f1c4c750?w=800',
        'https://images.unsplash.com/photo-1600596542815-ffad4c1539a9?w=800',
        'https://images.unsplash.com/photo-1600585154340-be6161a56a0c?w=800'
    ];
    
    grid.innerHTML = properties.map((property, index) => `
        <div class="property-card animate-on-scroll" onclick="viewProperty('${property._id}')">
            <div class="property-image">
                <img src="${property.images[0] || propertyImages[index % propertyImages.length]}" 
                     alt="${property.title}"
                     onerror="this.src='${propertyImages[index % propertyImages.length]}'">
                <span class="badge badge-${property.category}">${property.category}</span>
            </div>
            <div class="property-info">
                <h3>${property.title}</h3>
                <p class="location"><i class="fas fa-map-marker-alt"></i> ${property.area}, ${property.city}</p>
                <div class="property-features">
                    ${property.bedrooms ? `<span><i class="fas fa-bed"></i> ${property.bedrooms} Beds</span>` : ''}
                    ${property.bathrooms ? `<span><i class="fas fa-bath"></i> ${property.bathrooms} Baths</span>` : ''}
                    ${property.size ? `<span><i class="fas fa-ruler-combined"></i> ${property.size} sqft</span>` : ''}
                </div>
                <div class="property-footer">
                    <span class="price">PKR ${property.price.toLocaleString()}</span>
                    <span class="type">${property.propertyType}</span>
                </div>
            </div>
        </div>
    `).join('');
    
    const animatedElements = document.querySelectorAll('.animate-on-scroll');
    const observer = new IntersectionObserver((entries) => {
        entries.forEach(entry => {
            if (entry.isIntersecting) {
                entry.target.classList.add('visible');
            }
        });
    }, { threshold: 0.1 });
    animatedElements.forEach(el => observer.observe(el));
}

function updateStats() {
    const totalPropertiesEl = document.getElementById('totalProperties');
    const totalCitiesEl = document.getElementById('totalCities');
    
    if (totalPropertiesEl) {
        animateCounter(totalPropertiesEl, allProperties.length);
    }
    
    if (totalCitiesEl) {
        animateCounter(totalCitiesEl, cities.length);
    }
}

function animateCounter(element, target) {
    let current = 0;
    const increment = target / 50;
    const timer = setInterval(() => {
        current += increment;
        if (current >= target) {
            element.textContent = target;
            clearInterval(timer);
        } else {
            element.textContent = Math.floor(current);
        }
    }, 30);
}

function searchProperties() {
    const city = document.getElementById('cityFilter')?.value || '';
    const propertyType = document.getElementById('propertyType')?.value || '';
    const search = document.getElementById('searchInput')?.value || '';
    
    let filtered = allProperties;
    
    if (selectedCategory === 'buy' || selectedCategory === 'sale') {
        filtered = filtered.filter(p => p.category === 'sale');
    } else if (selectedCategory === 'rent') {
        filtered = filtered.filter(p => p.category === 'rent');
    }
    
    if (city) filtered = filtered.filter(p => p.city === city);
    if (propertyType) filtered = filtered.filter(p => p.propertyType === propertyType);
    if (search) {
        const searchLower = search.toLowerCase();
        filtered = filtered.filter(p => 
            p.title.toLowerCase().includes(searchLower) ||
            p.area.toLowerCase().includes(searchLower) ||
            p.city.toLowerCase().includes(searchLower)
        );
    }
    
    displayFeaturedProperties(filtered);
}

function filterByType(type) {
    window.location.href = `properties.html?type=${type}`;
}

function viewProperty(id) {
    window.location.href = `property-detail.html?id=${id}`;
}


