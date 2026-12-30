import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_21
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunHistoricalJobRequestAttributes: Hashable, Sendable, JSON.Coded {
        @Named("fromRule")
        public var fromRule: Datadog.JobDefinitionFromRule?
        @Named("jobDefinition")
        public var jobDefinition: Datadog.JobDefinition?
        @Named("signalOutput")
        public var signalOutput: Bool?

        @inline(never)
        public init(fromRule: Datadog.JobDefinitionFromRule? = nil, jobDefinition: Datadog.JobDefinition? = nil, signalOutput: Bool? = nil) {
            self.fromRule = fromRule
            self.jobDefinition = jobDefinition
            self.signalOutput = signalOutput
        }
    }
}
