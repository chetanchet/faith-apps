import Foundation
#if canImport(StoreKit)
import StoreKit
#endif
#if canImport(Combine)
import Combine
#endif

#if canImport(StoreKit) && canImport(Combine)
@MainActor
public final class SubscriptionManager: ObservableObject, SubscriptionManaging {
    @Published public private(set) var entitlement: EntitlementState = .unknown
    @Published public private(set) var products: [SubscriptionProduct] = []
    @Published public private(set) var isLoading = false
    @Published public var lastError: String?

    public let brand: FaithBrandConfig
    private var storeProducts: [Product] = []
    private var updatesTask: Task<Void, Never>?

    public init(brand: FaithBrandConfig) {
        self.brand = brand
        updatesTask = Task { [weak self] in
            await self?.listenForTransactions()
        }
    }

    deinit {
        updatesTask?.cancel()
    }

    public func loadProducts() async {
        isLoading = true
        defer { isLoading = false }
        do {
            let ids = [brand.weeklyProductID, brand.annualProductID]
            storeProducts = try await Product.products(for: ids)
            products = storeProducts.compactMap(Self.mapProduct).sorted { lhs, rhs in
                lhs.plan == .annual && rhs.plan != .annual
            }
            if products.isEmpty {
                products = MockSubscriptionManager(brand: brand).products
            }
            await refreshEntitlements()
        } catch {
            lastError = error.localizedDescription
            products = MockSubscriptionManager(brand: brand).products
        }
    }

    public func purchase(_ plan: SubscriptionPlan) async throws {
        let productID = plan == .weekly ? brand.weeklyProductID : brand.annualProductID
        guard let product = storeProducts.first(where: { $0.id == productID }) else {
            #if targetEnvironment(simulator)
            entitlement = .trial
            return
            #else
            throw SubscriptionError.productUnavailable
            #endif
        }
        let result = try await product.purchase()
        switch result {
        case .success(let verification):
            let transaction = try checkVerified(verification)
            await transaction.finish()
            await refreshEntitlements()
        case .userCancelled:
            throw SubscriptionError.purchaseCancelled
        case .pending:
            throw SubscriptionError.pending
        @unknown default:
            throw SubscriptionError.underlying("Unknown purchase result.")
        }
    }

    public func restore() async throws {
        try await AppStore.sync()
        await refreshEntitlements()
    }

    public func refreshEntitlements() async {
        var found: EntitlementState = .free
        for await result in Transaction.currentEntitlements {
            guard let transaction = try? checkVerified(result) else { continue }
            let ids = [brand.weeklyProductID, brand.annualProductID]
            guard ids.contains(transaction.productID) else { continue }
            if transaction.revocationDate != nil {
                found = .expired
                continue
            }
            if let expiration = transaction.expirationDate, expiration < Date() {
                found = .expired
                continue
            }
            found = .subscribed
        }
        entitlement = found
    }

    private func listenForTransactions() async {
        for await result in Transaction.updates {
            if let transaction = try? checkVerified(result) {
                await transaction.finish()
                await refreshEntitlements()
            }
        }
    }

    private func checkVerified<T>(_ result: VerificationResult<T>) throws -> T {
        switch result {
        case .unverified:
            throw SubscriptionError.unverified
        case .verified(let value):
            return value
        }
    }

    private static func mapProduct(_ product: Product) -> SubscriptionProduct? {
        let plan: SubscriptionPlan
        if product.id.hasSuffix(".weekly") {
            plan = .weekly
        } else if product.id.hasSuffix(".annual") {
            plan = .annual
        } else {
            return nil
        }
        let trial: String?
        if let offer = product.subscription?.introductoryOffer, offer.paymentMode == .freeTrial {
            trial = "Free trial included"
        } else {
            trial = plan == .annual ? "7-day free trial" : "3-day free trial"
        }
        return SubscriptionProduct(
            id: product.id,
            plan: plan,
            displayName: plan.displayName,
            displayPrice: product.displayPrice,
            periodLabel: plan == .weekly ? "per week" : "per year",
            trialLabel: trial,
            isBestValue: plan == .annual
        )
    }
}
#else
@MainActor
public final class SubscriptionManager: SubscriptionManaging {
    public private(set) var entitlement: EntitlementState = .free
    public private(set) var products: [SubscriptionProduct] = []
    public let brand: FaithBrandConfig

    public init(brand: FaithBrandConfig) {
        self.brand = brand
        self.products = MockSubscriptionManager(brand: brand).products
    }

    public func loadProducts() async {}
    public func purchase(_ plan: SubscriptionPlan) async throws { entitlement = .trial }
    public func restore() async throws {}
    public func refreshEntitlements() async {}
}
#endif
