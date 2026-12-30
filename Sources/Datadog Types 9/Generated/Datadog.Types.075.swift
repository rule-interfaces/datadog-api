public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayBudgetUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var applyToCurrentPeriod: Bool?
        public var capacityMicrocents: Int64?
        public var enabled: Bool?
        public var enforcement: Datadog.AiGatewayBudgetUpdateAttributes.Enforcement?
        public var expectedScopeUpdatedAt: String?
        public var name: String?
        public var reason: String?
        public var selector: [Datadog.AiGatewayBudgetSelectorEntry]?
        public var tags: [String: String]?
        public var teamId: String?
        public var trackExisting: Bool?
        public var userId: String?
        public var warningThreshold: Double?

        public init(
            applyToCurrentPeriod: Bool? = nil,
            capacityMicrocents: Int64? = nil,
            enabled: Bool? = nil,
            enforcement: Datadog.AiGatewayBudgetUpdateAttributes.Enforcement? = nil,
            expectedScopeUpdatedAt: String? = nil,
            name: String? = nil,
            reason: String? = nil,
            selector: [Datadog.AiGatewayBudgetSelectorEntry]? = nil,
            tags: [String: String]? = nil,
            teamId: String? = nil,
            trackExisting: Bool? = nil,
            userId: String? = nil,
            warningThreshold: Double? = nil
        ) {
            self.applyToCurrentPeriod = applyToCurrentPeriod
            self.capacityMicrocents = capacityMicrocents
            self.enabled = enabled
            self.enforcement = enforcement
            self.expectedScopeUpdatedAt = expectedScopeUpdatedAt
            self.name = name
            self.reason = reason
            self.selector = selector
            self.tags = tags
            self.teamId = teamId
            self.trackExisting = trackExisting
            self.userId = userId
            self.warningThreshold = warningThreshold
        }
    }
}

extension Datadog.AiGatewayBudgetUpdateAttributes.Enforcement {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BLOCK": .block
            case "NOTIFY": .notify
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .block: "BLOCK"
        case .notify: "NOTIFY"
        case .other(let value): value
        }
    }
}

extension Datadog.AiGatewayBudgetUpdateAttributes {
    public enum Enforcement: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case block
        case notify
        case other(String)
    }
}
