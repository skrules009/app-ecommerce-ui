"# 🛒 TakeCart — Ecommerce Solutions UI

A full-featured React + Redux Toolkit single-page ecommerce application with product listing, product detail views, shopping cart, multi-step checkout, and Azure AD authentication.

**Status**: ✅ Phase 3 Ready | Redux + API Integration Complete

---

## 📚 Documentation

This project has 3 main documentation files. Start here:

### 1. **Quick Start** (This File)
What you're reading now - project overview and getting started.

### 2. **[ARCHITECTURE_AND_SETUP.md](./ARCHITECTURE_AND_SETUP.md)** 
Complete technical documentation including:
- Project structure & architecture
- API integration guide
- Redux state management
- Component integration patterns
- All 31+ Redux thunks reference
- Authentication (MSAL) setup
- Configuration guide

### 3. **[TROUBLESHOOTING_AND_DEBUG.md](./TROUBLESHOOTING_AND_DEBUG.md)**
Debugging and common issues including:
- Quick fixes for common errors
- Redux issues & solutions
- API integration problems
- Authentication troubleshooting
- Testing issues
- Debugging tools & techniques

---

## Tech Stack

| Component | Library | Version | Purpose |
|-----------|---------|---------|---------|
| **Frontend** | React | 19.2.4 | UI framework |
| **State Management** | Redux Toolkit | 2.11.2 | Global state |
| **HTTP Client** | Axios | 1.15.2 | API calls with interceptors |
| **Routing** | React Router DOM | 7.13.2 | Client-side routing |
| **Authentication** | MSAL (Azure AD) | 5.4+ | Enterprise authentication |
| **Testing** | Jest + RTL | 16.3.2 | Unit & component tests |

---

## Quick Start

### Prerequisites
- Node.js ≥ 18
- npm ≥ 9
- Azure AD application (for authentication)

### Installation

```bash
# Install dependencies
npm install

# Setup environment variables
# Create .env.local with MSAL configuration (see ARCHITECTURE_AND_SETUP.md)

# Start development server
npm start          # http://localhost:3000
```

### Build & Deploy

```bash
# Production build
npm run build      # Creates /build directory

# Run tests
npm test           # Jest test suite
```

---

## Project Overview

### Key Features

✅ **Product Catalog** - Browse products, filter & search  
✅ **Shopping Cart** - Add/remove items, calculate totals  
✅ **Multi-step Checkout** - Shipping & payment forms  
✅ **User Authentication** - Azure AD (MSAL) integration  
✅ **Order Management** - View orders & history  
✅ **Responsive Design** - Mobile-friendly UI  
✅ **Dark Mode** - Theme toggle support  
✅ **Error Handling** - Global error boundaries  

### Architecture Overview

```
Frontend (React + Redux)
        ↓
Redux Thunks (Async Actions)
        ↓
API Service Layer (Business Logic)
        ↓
Axios Interceptors (HTTP + Auth)
        ↓
Backend Microservices (C# / .NET 8)
        ↓
SQL Server + RabbitMQ
```

---

## Project Structure

```
src/
├── components/          # React components
│   ├── Common/         # Navbar, Footer, ProtectedRoute
│   ├── Products/       # Product components
│   └── ...
├── pages/              # Page-level components
├── redux/              # Redux state management
│   ├── store.js        # Store configuration
│   └── slices/         # Reducers + thunks (31+)
├── api/                # API integration layer
│   ├── axiosInstance.js    # HTTP client factory
│   ├── msalTokenManager.js # Token management
│   └── services/           # API service interfaces
├── config/             # Configuration
│   └── apiConfig.js    # API URLs
├── styles/             # CSS
└── App.js              # Main app component
```

---

## Redux & API Integration

### 📦 All Available Thunks

**31+ Redux thunks** are available across 8 domains:

- **Auth** (16): login, register, password reset, 2FA, sessions
- **Products** (4): fetch, filter, create, update
- **Cart** (5): fetch, add, remove, update, clear
- **Checkout** (2): validate, submit
- **Payment** (2): methods, process
- **Orders** (2): fetch, details
- **Inventory** (1): check stock
- **Search** (1): full-text search

See [ARCHITECTURE_AND_SETUP.md](./ARCHITECTURE_AND_SETUP.md) for detailed usage examples.

### Backend Services (6 Microservices)

Connected via API Gateway (APIM):
- Catalog Service (Products)
- Cart Service (Shopping cart)
- Payment Service (Transactions)
- Inventory Service (Stock)
- Search Service (Full-text)
- Customer Service (Profiles)

---

## Configuration

### Environment Setup

Create `.env.local` with Azure AD credentials:

```env
REACT_APP_CLIENT_ID=your-azure-ad-client-id
REACT_APP_AUTHORITY=https://login.microsoftonline.com/your-tenant-id
REACT_APP_API_SCOPE=https://apim-nagp-demo-001.azure-api.net/.default
REACT_APP_REDIRECT_URI=http://localhost:3000
```

### API Base URLs

Configure in `src/config/apiConfig.js`:

```javascript
const API_BASE_URLS = {
  CATALOG: 'https://apim-nagp-demo-001.azure-api.net/api/product/api',
  CART: 'https://apim-nagp-demo-001.azure-api.net/api',
  // ... other services
};
```

See [ARCHITECTURE_AND_SETUP.md](./ARCHITECTURE_AND_SETUP.md) for full configuration details.

---

## Usage Examples

### 1. Fetch and Display Products

```javascript
import { useDispatch, useSelector } from 'react-redux';
import { fetchProducts } from '../redux/slices/productSlice';

function Products() {
  const dispatch = useDispatch();
  const { items, isLoading, error } = useSelector(state => state.products);

  useEffect(() => {
    dispatch(fetchProducts());
  }, [dispatch]);

  if (isLoading) return <LoadingSpinner />;
  if (error) return <ErrorMessage error={error} />;

  return (
    <div className="products-grid">
      {items.map(product => (
        <ProductCard key={product.id} product={product} />
      ))}
    </div>
  );
}
```

### 2. Add to Cart

```javascript
import { addToCart } from '../redux/slices/cartSlice';

function ProductDetail({ productId }) {
  const dispatch = useDispatch();

  const handleAddToCart = (quantity) => {
    dispatch(addToCart({
      productId,
      quantity,
    }));
  };

  return <button onClick={() => handleAddToCart(1)}>Add to Cart</button>;
}
```

### 3. Protected Routes (Authentication Required)

```javascript
import ProtectedRoute from './ProtectedRoute';
import Checkout from '../pages/Checkout';

// In routing
<Route
  path="/checkout"
  element={
    <ProtectedRoute>
      <Checkout />
    </ProtectedRoute>
  }
/>
```

---

## Testing

### Run Tests

```bash
npm test                         # Interactive mode
npm test -- --coverage           # With coverage report
npm test -- --watchAll=false     # Single run (CI mode)
```

### Test Example

```javascript
import { render, screen, waitFor } from '@testing-library/react';
import App from './App';

test('renders TakeCart brand in navbar', async () => {
  render(<App />);
  
  await waitFor(() => {
    const elements = screen.getAllByText(/TakeCart/i);
    expect(elements.length).toBeGreaterThan(0);
  });
});
```

---

## Deployment

### Production Build

```bash
npm run build
# Output: ./build/ (optimized for production)
```

### Environment Configuration

For production, update `.env.production`:

```env
REACT_APP_CLIENT_ID=prod-client-id
REACT_APP_AUTHORITY=https://login.microsoftonline.com/prod-tenant
REACT_APP_REDIRECT_URI=https://your-domain.com
```

---

## Common Workflows

### Add a New Component with Redux

1. Create component in `src/components/`
2. Create/update Redux slice in `src/redux/slices/`
3. Add async thunks for API calls
4. Register reducer in `src/redux/store.js`
5. Use `useDispatch` & `useSelector` in component
6. Write tests

See [ARCHITECTURE_AND_SETUP.md](./ARCHITECTURE_AND_SETUP.md) for step-by-step guide.

### Integrate a New API Service

1. Create service file in `src/api/services/`
2. Export service in `src/api/services/index.js`
3. Create Redux slice with thunks
4. Update `src/config/apiConfig.js` if needed
5. Use thunks in components

### Debug API Issues

1. Check Network tab in DevTools
2. Verify token in Authorization header
3. Check server response status & error message
4. Enable request/response logging: Check console with `[ServiceName]` prefix
5. See [TROUBLESHOOTING_AND_DEBUG.md](./TROUBLESHOOTING_AND_DEBUG.md)

---

## Troubleshooting

### Common Issues

**"Cannot read property 'items' of undefined"**  
→ Redux reducer not registered. See [TROUBLESHOOTING_AND_DEBUG.md](./TROUBLESHOOTING_AND_DEBUG.md#issue-cannot-read-property-items-of-undefined)

**"401 Unauthorized"**  
→ Token not added to request. Check MSAL setup & auth header. See [TROUBLESHOOTING_AND_DEBUG.md](./TROUBLESHOOTING_AND_DEBUG.md#issue-request-failing-with-401-unauthorized)

**Tests failing with mock errors**  
→ Missing jest mocks. See test file mocks & [TROUBLESHOOTING_AND_DEBUG.md](./TROUBLESHOOTING_AND_DEBUG.md#testing-issues)

**API returns 404**  
→ Wrong port or endpoint path. Check `apiConfig.js`. See [TROUBLESHOOTING_AND_DEBUG.md](./TROUBLESHOOTING_AND_DEBUG.md#issue-api-returns-404-not-found)

👉 **See [TROUBLESHOOTING_AND_DEBUG.md](./TROUBLESHOOTING_AND_DEBUG.md) for comprehensive debugging guide.**

---

## Project Structure
│   ├── Common/          # Navbar, Footer, Breadcrumb, ProtectedRoute,
│   │                    #   ErrorBoundary, Notifications
│   └── Products/        # ImageGallery, ProductInfoPanel, VariantsSelector,
│                        #   AddToCartSection, ProductActionsBar, ProductCard,
│                        #   ProductDescription, ShippingInfo, ProductRating,
│                        #   ReviewsSection, RelatedProducts, QuickViewModal
├── data/
│   └── products.js      # Static product catalogue (50+ items)
├── pages/
│   ├── Products.js      # Home / product listing with search, filter, sort
│   ├── ProductDetail.js # Full product detail page
│   ├── Cart.js          # Shopping cart
│   ├── Checkout.js      # Multi-step checkout (Shipping → Payment → Review)
│   ├── OrderConfirmation.js
│   ├── Login.js
│   └── Register.js
├── redux/
│   ├── store.js
│   └── slices/
│       ├── authSlice.js      # User authentication state
│       ├── productSlice.js   # Product catalogue, filters, search, pagination
│       ├── cartSlice.js      # Shopping cart with variant-aware line items
│       ├── orderSlice.js     # Order history and current order
│       ├── checkoutSlice.js  # Multi-step checkout state
│       └── uiSlice.js        # Dark mode, sidebar, notifications
├── styles/               # Per-page / per-section CSS files
├── utils/
│   └── imageHelpers.js   # getImageUrl, getColorValue, getStarArray, formatPrice
├── App.js                # Root component, routing, theme binding
└── index.js
```

---

## Features

### Shopping
- **Product listing** — search, category filter, price range filter, rating filter, in-stock filter, sort, and pagination
- **Product detail** — image gallery with lightbox, variant selection (size/colour), quantity selector, add to cart, customer reviews with voting and write-a-review form, related products, quick-view modal
- **Shopping cart** — quantity controls, item removal, automatic shipping/tax calculation, free-shipping threshold indicator

### Checkout
- Multi-step checkout: **Shipping → Payment → Review → Confirmation**
- Form validation at each step
- Mock payment processing (demo mode)

### Authentication
- Login and Register pages with client-side form validation
- Protected routes (Checkout, Order Confirmation) redirect to Login if unauthenticated
- Auth token persisted in `localStorage` via Redux store `preloadedState`

### UI/UX
- **Dark mode** — toggled from the Navbar; CSS custom properties automatically restyle all components
- **Toast notifications** — non-blocking alerts for share errors, size-guide prompts, report actions
- **Responsive design** — mobile-first layouts, hamburger Navbar, adaptive grids

---

## Authentication (Demo Mode)

This project uses **mock authentication** — there is no backend. Any well-formed email address + password of 6+ characters will sign you in. A JWT-like token is stored in `localStorage`.

---

## Environment Variables

No environment variables are required to run the project. All data is sourced from the static `src/data/products.js` file.

---

## Known Limitations

- **No real backend** — all data is static; orders are stored only in Redux state and are lost on page refresh.
- **`@testing-library/user-event` v13** — kept at v13 due to CRA compatibility; upgrade to v14+ when migrating away from CRA.
- **`web-vitals` v2** — kept at v2 to avoid breaking the `getFID` import in `reportWebVitals.js` (removed in v3).
" 
