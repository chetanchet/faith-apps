import Foundation

public enum SubscriptionPlan: String, Codable, Sendable, CaseIterable, Identifiable {
    case weekly
    case annual

    public var id: String { rawValue }

    public var displayName: String {
        switch self {
        case .weekly: return "Weekly"
        case .annual: return "Annual"
        }
    }
}

public struct SubscriptionProduct: Hashable, Sendable, Identifiable {
    public var id: String
    public var plan: SubscriptionPlan
    public var displayName: String
    public var displayPrice: String
    public var periodLabel: String
    public var trialLabel: String?
    public var isBestValue: Bool

    public init(
        id: String,
        plan: SubscriptionPlan,
        displayName: String,
        displayPrice: String,
        periodLabel: String,
        trialLabel: String?,
        isBestValue: Bool
    ) {
        self.id = id
        self.plan = plan
        self.displayName = displayName
        self.displayPrice = displayPrice
        self.periodLabel = periodLabel
        self.trialLabel = trialLabel
        self.isBestValue = isBestValue
    }
}

public enum EntitlementState: Equatable, Sendable {
    case unknown
    case free
    case trial
    case subscribed
    case expired

    public var isPremium: Bool {
        self == .trial || self == .subscribed
    }
}

@MainActor
public protocol SubscriptionManaging: AnyObject {
    var entitlement: EntitlementState { get }
    var products: [SubscriptionProduct] { get }
    func loadProducts() async
    func purchase(_ plan: SubscriptionPlan) async throws
    func restore() async throws
    func refreshEntitlements() async
}

public enum SubscriptionError: Error, LocalizedError, Equatable {
    case productUnavailable
    case purchaseCancelled
    case pending
    case unverified
    case underlying(String)

    public var errorDescription: String? {
        switch self {
        case .productUnavailable: return "This plan is not available yet."
        case .purchaseCancelled: return "Purchase cancelled."
        case .pending: return "Purchase is pending approval."
        case .unverified: return "The App Store could not verify this purchase."
        case .underlying(let message): return message
        }
    }
}

@MainActor
public final class MockSubscriptionManager: SubscriptionManaging {
    public var entitlement: EntitlementState
    public var products: [SubscriptionProduct]
    public var purchasedPlan: SubscriptionPlan?

    public init(brand: FaithBrandConfig, entitlement: EntitlementState = .free) {
        self.entitlement = entitlement
        self.products = [
            SubscriptionProduct(
                id: brand.weeklyProductID,
                plan: .weekly,
                displayName: "Weekly",
                displayPrice: "$4.99",
                periodLabel: "per week",
                trialLabel: "3-day free trial",
                isBestValue: false
            ),
            SubscriptionProduct(
                id: brand.annualProductID,
                plan: .annual,
                displayName: "Annual",
                displayPrice: "$29.99",
                periodLabel: "per year",
                trialLabel: "7-day free trial",
                isBestValue: true
            )
        ]
    }

    public func loadProducts() async {}

    public func purchase(_ plan: SubscriptionPlan) async throws {
        purchasedPlan = plan
        entitlement = .trial
    }

    public func restore() async throws {
        if purchasedPlan != nil {
            entitlement = .subscribed
        }
    }

    public func refreshEntitlements() async {}
}
