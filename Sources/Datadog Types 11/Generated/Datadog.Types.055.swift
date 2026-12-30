public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsBanditV2ReadMetaDTO: Hashable, Sendable, JSON.Coded {
        public var warnings: [Datadog.ExperimentsBanditV2WarningDTO]?

        public init(warnings: [Datadog.ExperimentsBanditV2WarningDTO]? = nil) {
            self.warnings = warnings
        }
    }
}
