public import Coder
public import Datadog_Types_1
public import Datadog_Types_3
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake)
    public struct ExperimentsBanditPolicyHistoryV2DTODataAttributes: Hashable, Sendable, JSON.Coded {
        public var appliedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var configVersion: Int64
        public var isActive: Bool
        public var kind: Datadog.ExperimentsBanditPolicyHistoryV2DTODataAttributes.Kind
        public var policyNumber: Int64
        public var reason: Datadog.ExperimentsBanditPolicyHistoryV2DTODataAttributes.Reason
        public var variants: [Datadog.ExperimentsBanditPolicyVariantV2]
        public var refreshId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            appliedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            configVersion: Int64,
            isActive: Bool,
            kind: Datadog.ExperimentsBanditPolicyHistoryV2DTODataAttributes.Kind,
            policyNumber: Int64,
            reason: Datadog.ExperimentsBanditPolicyHistoryV2DTODataAttributes.Reason,
            variants: [Datadog.ExperimentsBanditPolicyVariantV2],
            refreshId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.appliedAt = appliedAt
            self.configVersion = configVersion
            self.isActive = isActive
            self.kind = kind
            self.policyNumber = policyNumber
            self.reason = reason
            self.variants = variants
            self.refreshId = refreshId
        }
    }
}

extension Datadog.ExperimentsBanditPolicyHistoryV2DTODataAttributes.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "WARMUP": .warmup
            case "ADAPTIVE": .adaptive
            case "FALLBACK": .fallback
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .warmup: "WARMUP"
        case .adaptive: "ADAPTIVE"
        case .fallback: "FALLBACK"
        case .other(let value): value
        }
    }
}

extension Datadog.ExperimentsBanditPolicyHistoryV2DTODataAttributes.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVATION": .activation
            case "REFRESH": .refresh
            case "ARM_CHANGE": .armChange
            case "SCHEDULED_END": .scheduledEnd
            case "STOP": .stop
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .activation: "ACTIVATION"
        case .refresh: "REFRESH"
        case .armChange: "ARM_CHANGE"
        case .scheduledEnd: "SCHEDULED_END"
        case .stop: "STOP"
        case .other(let value): value
        }
    }
}

extension Datadog.ExperimentsBanditPolicyHistoryV2DTODataAttributes {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case warmup
        case adaptive
        case fallback
        case other(String)
    }
}

extension Datadog.ExperimentsBanditPolicyHistoryV2DTODataAttributes {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case activation
        case refresh
        case armChange
        case scheduledEnd
        case stop
        case other(String)
    }
}
