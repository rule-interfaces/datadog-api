public import Coder
public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_3
public import Datadog_Types_9
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Allocation: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var environmentIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]
        public var guardrailMetrics: [Datadog.GuardrailMetric]
        public var key: String
        public var name: String
        public var orderPosition: Int64
        public var targetingRules: [Datadog.TargetingRule]
        public var type: Datadog.Allocation.TypeValue
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var variantWeights: [Datadog.VariantWeight]
        public var banditId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var experimentId: String?
        public var exposureSchedule: Datadog.AllocationExposureSchedule?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            environmentIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>],
            guardrailMetrics: [Datadog.GuardrailMetric],
            key: String,
            name: String,
            orderPosition: Int64,
            targetingRules: [Datadog.TargetingRule],
            type: Datadog.Allocation.TypeValue,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            variantWeights: [Datadog.VariantWeight],
            banditId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            experimentId: String? = nil,
            exposureSchedule: Datadog.AllocationExposureSchedule? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.createdAt = createdAt
            self.environmentIds = environmentIds
            self.guardrailMetrics = guardrailMetrics
            self.key = key
            self.name = name
            self.orderPosition = orderPosition
            self.targetingRules = targetingRules
            self.type = type
            self.updatedAt = updatedAt
            self.variantWeights = variantWeights
            self.banditId = banditId
            self.experimentId = experimentId
            self.exposureSchedule = exposureSchedule
            self.id = id
        }
    }
}

extension Datadog.Allocation.TypeValue {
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

extension Datadog.Allocation {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case featureGate
        case canary
        case other(String)
    }
}
