import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringRuleAnomalyDetectionOptions: Hashable, Sendable, JSON.Coded {
        @Named("bucketDuration")
        public var bucketDuration: Int32?
        @Named("detectionTolerance")
        public var detectionTolerance: Int32?
        @Named("instantaneousBaseline")
        public var instantaneousBaseline: Bool?
        @Named("learningDuration")
        public var learningDuration: Int32?
        @Named("learningPeriodBaseline")
        public var learningPeriodBaseline: Int64?
        @Rest
        public var additional: [String: JSON]

        public init(
            bucketDuration: Int32? = nil,
            detectionTolerance: Int32? = nil,
            instantaneousBaseline: Bool? = nil,
            learningDuration: Int32? = nil,
            learningPeriodBaseline: Int64? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.bucketDuration = bucketDuration
            self.detectionTolerance = detectionTolerance
            self.instantaneousBaseline = instantaneousBaseline
            self.learningDuration = learningDuration
            self.learningPeriodBaseline = learningPeriodBaseline
            self.additional = additional
        }
    }
}
