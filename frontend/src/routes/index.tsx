import { createBrowserRouter } from 'react-router-dom';

import { ProtectedRoute } from '../components/ProtectedRoute';
import { ROLES } from '../constants/roles';
import { AdminLayout } from '../layouts/AdminLayout';
import { CompanyLayout } from '../layouts/CompanyLayout';
import { RootLayout } from '../layouts/RootLayout';

export const router = createBrowserRouter([
  // ── Public / Customer routes ──────────────────────────────────────────────
  {
    path: '/',
    element: <RootLayout />,
    children: [
      // Public routes
      {
        index: true,
        lazy: async () => ({
          Component: (await import('../pages/Home')).HomePage,
        }),
      },
      {
        path: 'products',
        lazy: async () => ({
          Component: (await import('../pages/ProductList')).ProductListPage,
        }),
      },
      {
        path: 'product/:id',
        lazy: async () => ({
          Component: (await import('../pages/ProductDetail')).ProductDetailPage,
        }),
      },
      {
        path: 'search',
        lazy: async () => ({
          Component: (await import('../pages/SearchResultsPage'))
            .SearchResultsPage,
        }),
      },
      {
        path: 'login',
        lazy: async () => ({
          Component: (await import('../pages/Login')).LoginPage,
        }),
      },
      {
        path: 'register',
        lazy: async () => ({
          Component: (await import('../pages/Register')).RegisterPage,
        }),
      },
      {
        path: 'unauthorized',
        lazy: async () => ({
          Component: (await import('../pages/Unauthorized')).UnauthorizedPage,
        }),
      },
      {
        path: 'approval-pending',
        lazy: async () => ({
          Component: (await import('../pages/b2b/BusinessApprovalPendingPage'))
            .BusinessApprovalPendingPage,
        }),
      },
      {
        path: 'payment/vnpay/return',
        lazy: async () => ({
          Component: (await import('../pages/VNPayReturn')).VNPayReturnPage,
        }),
      },
      {
        path: 'verify-email',
        lazy: async () => ({
          Component: (await import('../pages/VerifyEmail')).default,
        }),
      },
      // Protected routes (chỉ cần đăng nhập, không yêu cầu role cụ thể)
      {
        element: <ProtectedRoute />,
        children: [
          {
            path: 'wishlist',
            lazy: async () => ({
              Component: (await import('../pages/Wishlist')).WishlistPage,
            }),
          },
          {
            path: 'cart',
            lazy: async () => ({
              Component: (await import('../pages/Cart')).CartPage,
            }),
          },
          {
            path: 'checkout',
            lazy: async () => ({
              Component: (await import('../pages/Checkout')).CheckoutPage,
            }),
          },
          {
            path: 'account',
            lazy: async () => ({
              Component: (await import('../pages/Account')).AccountPage,
            }),
          },
          {
            path: 'orders/:id',
            lazy: async () => ({
              Component: (await import('../pages/OrderDetail')).OrderDetailPage,
            }),
          },
          {
            path: 'register-business',
            lazy: async () => ({
              Component: (await import('../pages/b2b/BusinessRegistrationPage'))
                .BusinessRegistrationPage,
            }),
          },
          {
            path: 'warranty',
            lazy: async () => ({
              Component: (await import('../pages/WarrantyPage')).WarrantyPage,
            }),
          },
        ],
      },
    ],
  },

  // ── Admin routes ──────────────────────────────────────────────────────────
  {
    // Admin routes - yêu cầu role ADMIN
    path: '/admin',
    element: <ProtectedRoute requiredRole={ROLES.ADMIN} />,
    children: [
      {
        element: <AdminLayout />,
        children: [
          {
            index: true,
            lazy: async () => ({
              Component: (await import('../pages/admin/Dashboard')).Dashboard,
            }),
          },
          {
            path: 'dashboard',
            lazy: async () => ({
              Component: (await import('../pages/admin/Dashboard')).Dashboard,
            }),
          },
          {
            path: 'reports',
            lazy: async () => ({
              Component: (await import('../pages/admin/ReportPage')).default,
            }),
          },

          // Products
          {
            path: 'products',
            lazy: async () => ({
              Component: (await import('../pages/admin/ProductList'))
                .ProductList,
            }),
          },
          {
            path: 'products/new',
            lazy: async () => ({
              Component: (await import('../pages/admin/ProductForm'))
                .ProductForm,
            }),
          },
          {
            path: 'products/:id/edit',
            lazy: async () => ({
              Component: (await import('../pages/admin/ProductForm'))
                .ProductForm,
            }),
          },
          {
            path: 'products/categories',
            lazy: async () => ({
              Component: (await import('../pages/admin/CategoryList'))
                .CategoryList,
            }),
          },
          {
            path: 'products/trademarks',
            lazy: async () => ({
              Component: (await import('../pages/admin/TrademarkList'))
                .TrademarkList,
            }),
          },
          {
            path: 'products/suppliers',
            lazy: async () => ({
              Component: (await import('../pages/admin/SupplierList'))
                .SupplierList,
            }),
          },
          {
            path: 'products/attributes',
            lazy: async () => ({
              Component: (await import('../pages/admin/AttributeList'))
                .AttributeList,
            }),
          },
          {
            path: 'products/price-tiers',
            lazy: async () => ({
              Component: (await import('../pages/admin/PriceTierManagement'))
                .PriceTierManagement,
            }),
          },
          {
            path: 'products/price-tiers/:productId',
            lazy: async () => ({
              Component: (await import('../pages/admin/PriceTierManagement'))
                .PriceTierManagement,
            }),
          },

          // Orders
          {
            path: 'orders',
            lazy: async () => ({
              Component: (await import('../pages/admin/OrderList')).OrderList,
            }),
          },
          {
            path: 'orders/:id',
            lazy: async () => ({
              Component: (await import('../pages/admin/OrderDetail'))
                .OrderDetail,
            }),
          },
          {
            path: 'orders/bulk',
            lazy: async () => ({
              Component: (await import('../pages/admin/BulkOrderList')).default,
            }),
          },
          {
            path: 'orders/bulk/:id',
            lazy: async () => ({
              Component: (await import('../pages/admin/BulkOrderDetail'))
                .default,
            }),
          },
          {
            path: 'orders/vouchers',
            lazy: async () => ({
              Component: (await import('../pages/admin/VoucherList'))
                .VoucherList,
            }),
          },

          // Customers
          {
            path: 'customers',
            lazy: async () => ({
              Component: (await import('../pages/admin/CustomerList'))
                .CustomerList,
            }),
          },
          {
            path: 'customers/:id',
            lazy: async () => ({
              Component: (await import('../pages/admin/CustomerDetail'))
                .CustomerDetail,
            }),
          },
          {
            path: 'customers/companies',
            lazy: async () => ({
              Component: (await import('../pages/admin/CompanyList'))
                .CompanyList,
            }),
          },
          {
            path: 'customers/reviews',
            lazy: async () => ({
              Component: (await import('../pages/admin/ReviewList')).ReviewList,
            }),
          },

          // Settings
          {
            path: 'settings/stores',
            lazy: async () => ({
              Component: (await import('../pages/admin/StoreBranchList'))
                .StoreBranchList,
            }),
          },
          {
            path: 'settings/guarantees',
            lazy: async () => ({
              Component: (await import('../pages/admin/GuaranteeList'))
                .GuaranteeList,
            }),
          },
          {
            path: 'settings/banners',
            lazy: async () => ({
              Component: (await import('../pages/admin/BannerList')).BannerList,
            }),
          },
          {
            path: 'settings/media',
            lazy: async () => ({
              Component: (await import('../pages/admin/MediaLibrary'))
                .MediaLibrary,
            }),
          },

          // Inventory
          {
            path: 'inventory',
            lazy: async () => ({
              Component: (
                await import('../pages/admin/warehouse/StockInventoryPage')
              ).StockInventoryPage,
            }),
          },
          {
            path: 'inventory/import',
            lazy: async () => ({
              Component: (
                await import('../pages/admin/warehouse/StockImportPage')
              ).StockImportPage,
            }),
          },
          {
            path: 'inventory/export',
            lazy: async () => ({
              Component: (
                await import('../pages/admin/warehouse/StockExportPage')
              ).StockExportPage,
            }),
          },
          {
            path: 'inventory/transactions',
            lazy: async () => ({
              Component: (
                await import('../pages/admin/warehouse/StockTransactionPage')
              ).StockTransactionPage,
            }),
          },
        ],
      },
    ],
  },

  // ── Company / B2B routes (role: COMPANY only) ────────────────────────────
  {
    path: '/company',
    element: <ProtectedRoute requiredRole={ROLES.COMPANY} />,
    children: [
      {
        element: <CompanyLayout />,
        children: [
          {
            index: true,
            lazy: async () => ({
              Component: (await import('../pages/b2b/Dashboard'))
                .CompanyDashboard,
            }),
          },
          {
            path: 'orders',
            lazy: async () => ({
              Component: (await import('../pages/b2b/MyOrders')).MyOrders,
            }),
          },
          {
            path: 'orders/new',
            lazy: async () => ({
              Component: (await import('../pages/b2b/BulkOrderCreate'))
                .BulkOrderCreate,
            }),
          },
          {
            path: 'orders/payment-result',
            lazy: async () => ({
              Component: (await import('../pages/b2b/BulkPaymentResult'))
                .BulkPaymentResult,
            }),
          },
          {
            path: 'orders/:id',
            lazy: async () => ({
              Component: (await import('../pages/b2b/OrderDetail')).OrderDetail,
            }),
          },
          {
            path: 'account',
            lazy: async () => ({
              Component: (await import('../pages/b2b/CompanyAccount'))
                .CompanyAccount,
            }),
          },
        ],
      },
    ],
  },
]);
