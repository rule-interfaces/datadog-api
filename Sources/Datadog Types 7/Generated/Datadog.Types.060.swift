import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringRuleNewValueOptions: Hashable, Sendable, JSON.Coded {
        @Named("forgetAfter")
        public var forgetAfter: Int32?
        @Named("instantaneousBaseline")
        public var instantaneousBaseline: Bool?
        @Named("instantaneousBaselineTimeoutMinutes")
        public var instantaneousBaselineTimeoutMinutes: Int32?
        @Named("learningDuration")
        public var learningDuration: Int32?
        @Named("learningMethod")
        public var learningMethod: Datadog.SecurityMonitoringRuleNewValueOptions.LearningMethod?
        @Named("learningThreshold")
        public var learningThreshold: Int32?

        public init(
            forgetAfter: Int32? = nil,
            instantaneousBaseline: Bool? = nil,
            instantaneousBaselineTimeoutMinutes: Int32? = nil,
            learningDuration: Int32? = nil,
            learningMethod: Datadog.SecurityMonitoringRuleNewValueOptions.LearningMethod? = nil,
            learningThreshold: Int32? = nil
        ) {
            self.forgetAfter = forgetAfter
            self.instantaneousBaseline = instantaneousBaseline
            self.instantaneousBaselineTimeoutMinutes = instantaneousBaselineTimeoutMinutes
            self.learningDuration = learningDuration
            self.learningMethod = learningMethod
            self.learningThreshold = learningThreshold
        }
    }
}

extension Datadog.SecurityMonitoringRuleNewValueOptions.LearningMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "duration": .duration
            case "threshold": .threshold
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .duration: "duration"
        case .threshold: "threshold"
        case .other(let value): value
        }
    }
}

extension Datadog.SecurityMonitoringRuleNewValueOptions {
    public enum LearningMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case duration
        case threshold
        case other(String)
    }
}
