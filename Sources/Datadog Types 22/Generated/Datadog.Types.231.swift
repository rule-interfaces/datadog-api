public import Coder
public import Datadog_Types_1
public import Datadog_Types_20
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayModelGroupAttributes: Hashable, Sendable, JSON.Coded {
        public var allowFastMode: Bool
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var models: [Datadog.AiGatewayModelGroupModel]
        public var name: String
        public var providers: [Datadog.AiGatewayModelGroupProvider]
        public var routingRules: [Datadog.AiGatewayModelGroupRoutingRule]
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var expired: Bool?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var maxReasoningLevel: Datadog.AiGatewayModelGroupAttributes.MaxReasoningLevel?
        public var modelIds: [Int64]?
        public var modelsRestricted: Bool?
        public var providerIds: [Int64]?
        public var providersRestricted: Bool?
        public var revision: Int64?
        public var routingRulesRestricted: Bool?

        public init(
            allowFastMode: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            models: [Datadog.AiGatewayModelGroupModel],
            name: String,
            providers: [Datadog.AiGatewayModelGroupProvider],
            routingRules: [Datadog.AiGatewayModelGroupRoutingRule],
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            expired: Bool? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            maxReasoningLevel: Datadog.AiGatewayModelGroupAttributes.MaxReasoningLevel? = nil,
            modelIds: [Int64]? = nil,
            modelsRestricted: Bool? = nil,
            providerIds: [Int64]? = nil,
            providersRestricted: Bool? = nil,
            revision: Int64? = nil,
            routingRulesRestricted: Bool? = nil
        ) {
            self.allowFastMode = allowFastMode
            self.createdAt = createdAt
            self.models = models
            self.name = name
            self.providers = providers
            self.routingRules = routingRules
            self.updatedAt = updatedAt
            self.expired = expired
            self.expiresAt = expiresAt
            self.maxReasoningLevel = maxReasoningLevel
            self.modelIds = modelIds
            self.modelsRestricted = modelsRestricted
            self.providerIds = providerIds
            self.providersRestricted = providersRestricted
            self.revision = revision
            self.routingRulesRestricted = routingRulesRestricted
        }
    }
}

extension Datadog.AiGatewayModelGroupAttributes.MaxReasoningLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "minimal": .minimal
            case "low": .low
            case "medium": .medium
            case "high": .high
            case "xhigh": .xhigh
            case "max": .max
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .minimal: "minimal"
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .xhigh: "xhigh"
        case .max: "max"
        case .other(let value): value
        }
    }
}

extension Datadog.AiGatewayModelGroupAttributes {
    public enum MaxReasoningLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case minimal
        case low
        case medium
        case high
        case xhigh
        case max
        case other(String)
    }
}
