public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommitmentsAzurePrePurchasePlanCommitment: Hashable, Sendable, JSON.Coded {
        public var commitmentId: String
        public var name: String
        public var type: String
        public var cost: Double?
        public var discount: Double?
        public var expirationDate: String?
        public var purchasedUnits: Double?
        public var realizedSavingsInPeriod: Double?
        public var remaining: Double?
        public var remainingPercent: Double?
        public var startDate: String?
        public var status: Datadog.CommitmentsAzurePrePurchasePlanCommitment.Status?
        public var termLengthMonths: Int64?
        public var unitLabel: String?
        public var used: Double?
        public var usedInPeriod: Double?
        public var wasted: Double?

        public init(
            commitmentId: String,
            name: String,
            type: String,
            cost: Double? = nil,
            discount: Double? = nil,
            expirationDate: String? = nil,
            purchasedUnits: Double? = nil,
            realizedSavingsInPeriod: Double? = nil,
            remaining: Double? = nil,
            remainingPercent: Double? = nil,
            startDate: String? = nil,
            status: Datadog.CommitmentsAzurePrePurchasePlanCommitment.Status? = nil,
            termLengthMonths: Int64? = nil,
            unitLabel: String? = nil,
            used: Double? = nil,
            usedInPeriod: Double? = nil,
            wasted: Double? = nil
        ) {
            self.commitmentId = commitmentId
            self.name = name
            self.type = type
            self.cost = cost
            self.discount = discount
            self.expirationDate = expirationDate
            self.purchasedUnits = purchasedUnits
            self.realizedSavingsInPeriod = realizedSavingsInPeriod
            self.remaining = remaining
            self.remainingPercent = remainingPercent
            self.startDate = startDate
            self.status = status
            self.termLengthMonths = termLengthMonths
            self.unitLabel = unitLabel
            self.used = used
            self.usedInPeriod = usedInPeriod
            self.wasted = wasted
        }
    }
}

extension Datadog.CommitmentsAzurePrePurchasePlanCommitment.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "expired": .expired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .expired: "expired"
        case .other(let value): value
        }
    }
}

extension Datadog.CommitmentsAzurePrePurchasePlanCommitment {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case expired
        case other(String)
    }
}
