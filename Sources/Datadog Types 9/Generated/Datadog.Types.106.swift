public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayModelGroupCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var allowFastMode: Bool?
        public var bindings: [Datadog.AiGatewayModelGroupBinding]?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var maxReasoningLevel: Datadog.AiGatewayModelGroupCreateAttributes.MaxReasoningLevel?
        public var modelIds: [Int64]?
        public var providerIds: [Int64]?
        public var routingRuleSlugs: [String]?

        public init(
            name: String,
            allowFastMode: Bool? = nil,
            bindings: [Datadog.AiGatewayModelGroupBinding]? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            maxReasoningLevel: Datadog.AiGatewayModelGroupCreateAttributes.MaxReasoningLevel? = nil,
            modelIds: [Int64]? = nil,
            providerIds: [Int64]? = nil,
            routingRuleSlugs: [String]? = nil
        ) {
            self.name = name
            self.allowFastMode = allowFastMode
            self.bindings = bindings
            self.expiresAt = expiresAt
            self.maxReasoningLevel = maxReasoningLevel
            self.modelIds = modelIds
            self.providerIds = providerIds
            self.routingRuleSlugs = routingRuleSlugs
        }
    }
}

extension Datadog.AiGatewayModelGroupCreateAttributes.MaxReasoningLevel {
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

extension Datadog.AiGatewayModelGroupCreateAttributes {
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
