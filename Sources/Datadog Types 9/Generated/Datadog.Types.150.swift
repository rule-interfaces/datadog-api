public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayBudgetAttributes: Hashable, Sendable, JSON.Coded {
        public var capacityMicrocents: Int64
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var createdBy: String
        public var enabled: Bool
        public var enforcement: Datadog.AiGatewayBudgetAttributes.Enforcement
        public var name: String
        public var tags: [String: String]
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var warningThreshold: Double
        public var windowPolicy: Datadog.AiGatewayBudgetAttributes.WindowPolicy
        public var monitorId: Int64?
        public var scopeRestricted: Bool?
        public var scopeUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var selector: [Datadog.AiGatewayBudgetSelectorEntry]?
        public var teamId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var trackExistingStatus: Datadog.AiGatewayBudgetAttributes.TrackExistingStatus?
        public var userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            capacityMicrocents: Int64,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdBy: String,
            enabled: Bool,
            enforcement: Datadog.AiGatewayBudgetAttributes.Enforcement,
            name: String,
            tags: [String: String],
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            warningThreshold: Double,
            windowPolicy: Datadog.AiGatewayBudgetAttributes.WindowPolicy,
            monitorId: Int64? = nil,
            scopeRestricted: Bool? = nil,
            scopeUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            selector: [Datadog.AiGatewayBudgetSelectorEntry]? = nil,
            teamId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            trackExistingStatus: Datadog.AiGatewayBudgetAttributes.TrackExistingStatus? = nil,
            userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.capacityMicrocents = capacityMicrocents
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.enabled = enabled
            self.enforcement = enforcement
            self.name = name
            self.tags = tags
            self.updatedAt = updatedAt
            self.warningThreshold = warningThreshold
            self.windowPolicy = windowPolicy
            self.monitorId = monitorId
            self.scopeRestricted = scopeRestricted
            self.scopeUpdatedAt = scopeUpdatedAt
            self.selector = selector
            self.teamId = teamId
            self.trackExistingStatus = trackExistingStatus
            self.userId = userId
        }
    }
}

extension Datadog.AiGatewayBudgetAttributes.Enforcement {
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

extension Datadog.AiGatewayBudgetAttributes.TrackExistingStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "succeeded": .succeeded
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .succeeded: "succeeded"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Datadog.AiGatewayBudgetAttributes.WindowPolicy {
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

extension Datadog.AiGatewayBudgetAttributes {
    public enum Enforcement: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case block
        case notify
        case other(String)
    }
}

extension Datadog.AiGatewayBudgetAttributes {
    public enum TrackExistingStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case succeeded
        case failed
        case other(String)
    }
}

extension Datadog.AiGatewayBudgetAttributes {
    public enum WindowPolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case daily
        case weekly
        case monthly
        case other(String)
    }
}
