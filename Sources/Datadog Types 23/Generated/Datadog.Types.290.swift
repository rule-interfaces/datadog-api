import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_21
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HistoricalJobResponseAttributes: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: String?
        @Named("createdByHandle")
        public var createdByHandle: String?
        @Named("createdByName")
        public var createdByName: String?
        @Named("createdFromRuleId")
        public var createdFromRuleId: String?
        public var failure: Datadog.HistoricalJobFailure?
        @Named("jobDefinition")
        public var jobDefinition: Datadog.JobDefinition?
        @Named("jobName")
        public var jobName: String?
        @Named("jobStatus")
        public var jobStatus: String?
        @Named("modifiedAt")
        public var modifiedAt: String?
        @Named("progressRate")
        public var progressRate: Double?
        @Named("signalOutput")
        public var signalOutput: Bool?

        @inline(never)
        public init(
            createdAt: String? = nil,
            createdByHandle: String? = nil,
            createdByName: String? = nil,
            createdFromRuleId: String? = nil,
            failure: Datadog.HistoricalJobFailure? = nil,
            jobDefinition: Datadog.JobDefinition? = nil,
            jobName: String? = nil,
            jobStatus: String? = nil,
            modifiedAt: String? = nil,
            progressRate: Double? = nil,
            signalOutput: Bool? = nil
        ) {
            self.createdAt = createdAt
            self.createdByHandle = createdByHandle
            self.createdByName = createdByName
            self.createdFromRuleId = createdFromRuleId
            self.failure = failure
            self.jobDefinition = jobDefinition
            self.jobName = jobName
            self.jobStatus = jobStatus
            self.modifiedAt = modifiedAt
            self.progressRate = progressRate
            self.signalOutput = signalOutput
        }
    }
}
