import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_14
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringRuleOptions: Hashable, Sendable, JSON.Coded {
        @Named("anomalyDetectionOptions")
        public var anomalyDetectionOptions: Datadog.SecurityMonitoringRuleAnomalyDetectionOptions?
        @Named("complianceRuleOptions")
        public var complianceRuleOptions: Datadog.CloudConfigurationComplianceRuleOptions?
        @Named("decreaseCriticalityBasedOnEnv")
        public var decreaseCriticalityBasedOnEnv: Bool?
        @Named("detectionMethod")
        public var detectionMethod: Datadog.SecurityMonitoringRuleOptions.DetectionMethod?
        @Named("evaluationWindow")
        public var evaluationWindow: Int32?
        @Named("hardcodedEvaluatorType")
        public var hardcodedEvaluatorType: String?
        @Named("impossibleTravelOptions")
        public var impossibleTravelOptions: Datadog.SecurityMonitoringRuleImpossibleTravelOptions?
        @Named("keepAlive")
        public var keepAlive: Int32?
        @Named("maxSignalDuration")
        public var maxSignalDuration: Int32?
        @Named("newValueOptions")
        public var newValueOptions: Datadog.SecurityMonitoringRuleNewValueOptions?
        @Named("relatedSignalsFields")
        public var relatedSignalsFields: [String]?
        @Named("sequenceDetectionOptions")
        public var sequenceDetectionOptions: Datadog.SecurityMonitoringRuleSequenceDetectionOptions?
        @Named("thirdPartyRuleOptions")
        public var thirdPartyRuleOptions: Datadog.SecurityMonitoringRuleThirdPartyOptions?

        public init(
            anomalyDetectionOptions: Datadog.SecurityMonitoringRuleAnomalyDetectionOptions? = nil,
            complianceRuleOptions: Datadog.CloudConfigurationComplianceRuleOptions? = nil,
            decreaseCriticalityBasedOnEnv: Bool? = nil,
            detectionMethod: Datadog.SecurityMonitoringRuleOptions.DetectionMethod? = nil,
            evaluationWindow: Int32? = nil,
            hardcodedEvaluatorType: String? = nil,
            impossibleTravelOptions: Datadog.SecurityMonitoringRuleImpossibleTravelOptions? = nil,
            keepAlive: Int32? = nil,
            maxSignalDuration: Int32? = nil,
            newValueOptions: Datadog.SecurityMonitoringRuleNewValueOptions? = nil,
            relatedSignalsFields: [String]? = nil,
            sequenceDetectionOptions: Datadog.SecurityMonitoringRuleSequenceDetectionOptions? = nil,
            thirdPartyRuleOptions: Datadog.SecurityMonitoringRuleThirdPartyOptions? = nil
        ) {
            self.anomalyDetectionOptions = anomalyDetectionOptions
            self.complianceRuleOptions = complianceRuleOptions
            self.decreaseCriticalityBasedOnEnv = decreaseCriticalityBasedOnEnv
            self.detectionMethod = detectionMethod
            self.evaluationWindow = evaluationWindow
            self.hardcodedEvaluatorType = hardcodedEvaluatorType
            self.impossibleTravelOptions = impossibleTravelOptions
            self.keepAlive = keepAlive
            self.maxSignalDuration = maxSignalDuration
            self.newValueOptions = newValueOptions
            self.relatedSignalsFields = relatedSignalsFields
            self.sequenceDetectionOptions = sequenceDetectionOptions
            self.thirdPartyRuleOptions = thirdPartyRuleOptions
        }
    }
}

extension Datadog.SecurityMonitoringRuleOptions.DetectionMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "threshold": .threshold
            case "new_value": .newValue
            case "anomaly_detection": .anomalyDetection
            case "impossible_travel": .impossibleTravel
            case "hardcoded": .hardcoded
            case "third_party": .thirdParty
            case "anomaly_threshold": .anomalyThreshold
            case "sequence_detection": .sequenceDetection
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .threshold: "threshold"
        case .newValue: "new_value"
        case .anomalyDetection: "anomaly_detection"
        case .impossibleTravel: "impossible_travel"
        case .hardcoded: "hardcoded"
        case .thirdParty: "third_party"
        case .anomalyThreshold: "anomaly_threshold"
        case .sequenceDetection: "sequence_detection"
        case .other(let value): value
        }
    }
}

extension Datadog.SecurityMonitoringRuleOptions {
    public enum DetectionMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case threshold
        case newValue
        case anomalyDetection
        case impossibleTravel
        case hardcoded
        case thirdParty
        case anomalyThreshold
        case sequenceDetection
        case other(String)
    }
}
