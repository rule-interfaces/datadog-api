public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsPatchExperimentV2ResponseDataAttributesDatadogFlagConfigurationEntryPoint: Hashable, Sendable, JSON.Coded {
        public var filters: [[Datadog.ExperimentsDatadogEntryPointFilter]]
        public var measureId: String

        public init(filters: [[Datadog.ExperimentsDatadogEntryPointFilter]], measureId: String) {
            self.filters = filters
            self.measureId = measureId
        }
    }
}
