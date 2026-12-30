public import Coder
public import Datadog_Types_1
public import Datadog_Types_17
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsHoldoutV2DTODataAttributes: Hashable, Sendable, JSON.Coded {
        public var analysisEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var analysisStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var configuration: Datadog.ExperimentsHoldoutConfigurationV2?
        public var experimentInclusionEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var experimentInclusionStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var exposureSqlModelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var holdoutType: Datadog.ExperimentsHoldoutV2DTODataAttributes.HoldoutType?
        public var key: String?
        public var name: String?
        public var state: Datadog.ExperimentsHoldoutV2DTODataAttributes.State?
        public var statusQuoWeight: Double?
        public var subjectTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var trafficAllocation: Double?
        public var usesDatadogFeatureFlags: Bool?

        public init(
            analysisEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            analysisStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            configuration: Datadog.ExperimentsHoldoutConfigurationV2? = nil,
            experimentInclusionEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            experimentInclusionStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            exposureSqlModelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            holdoutType: Datadog.ExperimentsHoldoutV2DTODataAttributes.HoldoutType? = nil,
            key: String? = nil,
            name: String? = nil,
            state: Datadog.ExperimentsHoldoutV2DTODataAttributes.State? = nil,
            statusQuoWeight: Double? = nil,
            subjectTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            trafficAllocation: Double? = nil,
            usesDatadogFeatureFlags: Bool? = nil
        ) {
            self.analysisEnd = analysisEnd
            self.analysisStart = analysisStart
            self.configuration = configuration
            self.experimentInclusionEnd = experimentInclusionEnd
            self.experimentInclusionStart = experimentInclusionStart
            self.exposureSqlModelId = exposureSqlModelId
            self.holdoutType = holdoutType
            self.key = key
            self.name = name
            self.state = state
            self.statusQuoWeight = statusQuoWeight
            self.subjectTypeId = subjectTypeId
            self.trafficAllocation = trafficAllocation
            self.usesDatadogFeatureFlags = usesDatadogFeatureFlags
        }
    }
}

extension Datadog.ExperimentsHoldoutV2DTODataAttributes.HoldoutType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GLOBAL": .global
            case "SELECTIVE": .selective
            case "UNKNOWN": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .global: "GLOBAL"
        case .selective: "SELECTIVE"
        case .unknown: "UNKNOWN"
        case .other(let value): value
        }
    }
}

extension Datadog.ExperimentsHoldoutV2DTODataAttributes.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING": .pending
            case "INCLUDING": .including
            case "WAITING_FOR_ANALYSIS": .waitingForAnalysis
            case "ANALYSING": .analysing
            case "COMPLETE": .complete
            case "ARCHIVED": .archived
            case "UNKNOWN": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "PENDING"
        case .including: "INCLUDING"
        case .waitingForAnalysis: "WAITING_FOR_ANALYSIS"
        case .analysing: "ANALYSING"
        case .complete: "COMPLETE"
        case .archived: "ARCHIVED"
        case .unknown: "UNKNOWN"
        case .other(let value): value
        }
    }
}

extension Datadog.ExperimentsHoldoutV2DTODataAttributes {
    public enum HoldoutType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case global
        case selective
        case unknown
        case other(String)
    }
}

extension Datadog.ExperimentsHoldoutV2DTODataAttributes {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case including
        case waitingForAnalysis
        case analysing
        case complete
        case archived
        case unknown
        case other(String)
    }
}
