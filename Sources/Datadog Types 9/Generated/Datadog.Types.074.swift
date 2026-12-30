public import Coder
public import Datadog_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayBudgetCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var capacityMicrocents: Int64
        public var enforcement: Datadog.AiGatewayBudgetCreateAttributes.Enforcement
        public var name: String
        public var windowPolicy: Datadog.AiGatewayBudgetCreateAttributes.WindowPolicy
        public var bindings: [Datadog.AiGatewayBudgetInitialBinding]?
        public var selector: [Datadog.AiGatewayBudgetSelectorEntry]?
        public var tags: [String: String]?
        public var teamId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var trackExisting: Bool?
        public var userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var warningThreshold: Double?

        public init(
            capacityMicrocents: Int64,
            enforcement: Datadog.AiGatewayBudgetCreateAttributes.Enforcement,
            name: String,
            windowPolicy: Datadog.AiGatewayBudgetCreateAttributes.WindowPolicy,
            bindings: [Datadog.AiGatewayBudgetInitialBinding]? = nil,
            selector: [Datadog.AiGatewayBudgetSelectorEntry]? = nil,
            tags: [String: String]? = nil,
            teamId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            trackExisting: Bool? = nil,
            userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            warningThreshold: Double? = nil
        ) {
            self.capacityMicrocents = capacityMicrocents
            self.enforcement = enforcement
            self.name = name
            self.windowPolicy = windowPolicy
            self.bindings = bindings
            self.selector = selector
            self.tags = tags
            self.teamId = teamId
            self.trackExisting = trackExisting
            self.userId = userId
            self.warningThreshold = warningThreshold
        }
    }
}

extension Datadog.AiGatewayBudgetCreateAttributes.Enforcement {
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

extension Datadog.AiGatewayBudgetCreateAttributes.WindowPolicy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DAILY": .daily
            case "WEEKLY": .weekly
            case "MONTHLY": .monthly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .daily: "DAILY"
        case .weekly: "WEEKLY"
        case .monthly: "MONTHLY"
        case .other(let value): value
        }
    }
}

extension Datadog.AiGatewayBudgetCreateAttributes {
    public enum Enforcement: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case block
        case notify
        case other(String)
    }
}

extension Datadog.AiGatewayBudgetCreateAttributes {
    public enum WindowPolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case daily
        case weekly
        case monthly
        case other(String)
    }
}
