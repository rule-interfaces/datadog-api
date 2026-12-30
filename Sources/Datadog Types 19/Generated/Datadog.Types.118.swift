public import Coder
public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_15
public import Datadog_Types_3
public import Datadog_Types_9
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpsertAllocationRequest: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var name: String
        public var type: Datadog.UpsertAllocationRequest.TypeValue
        public var experimentId: String?
        public var exposureSchedule: Datadog.ExposureScheduleRequest?
        public var guardrailMetrics: [Datadog.GuardrailMetricRequest]?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var targetingRules: [Datadog.TargetingRuleRequest]?
        public var variantWeights: [Datadog.VariantWeightRequest]?

        public init(
            key: String,
            name: String,
            type: Datadog.UpsertAllocationRequest.TypeValue,
            experimentId: String? = nil,
            exposureSchedule: Datadog.ExposureScheduleRequest? = nil,
            guardrailMetrics: [Datadog.GuardrailMetricRequest]? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            targetingRules: [Datadog.TargetingRuleRequest]? = nil,
            variantWeights: [Datadog.VariantWeightRequest]? = nil
        ) {
            self.key = key
            self.name = name
            self.type = type
            self.experimentId = experimentId
            self.exposureSchedule = exposureSchedule
            self.guardrailMetrics = guardrailMetrics
            self.id = id
            self.targetingRules = targetingRules
            self.variantWeights = variantWeights
        }
    }
}

extension Datadog.UpsertAllocationRequest.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FEATURE_GATE": .featureGate
            case "CANARY": .canary
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .featureGate: "FEATURE_GATE"
        case .canary: "CANARY"
        case .other(let value): value
        }
    }
}

extension Datadog.UpsertAllocationRequest {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case featureGate
        case canary
        case other(String)
    }
}
