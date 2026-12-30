public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SeverityOverrideResponseMeta: Hashable, Sendable, JSON.Coded {
        public var warnings: [Datadog.SeverityOverrideResult]?

        public init(warnings: [Datadog.SeverityOverrideResult]? = nil) {
            self.warnings = warnings
        }
    }
}
