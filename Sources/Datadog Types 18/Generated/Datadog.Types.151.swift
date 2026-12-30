public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectColumnsConfig: Hashable, Sendable, JSON.Coded {
        public var columns: [Datadog.ProjectColumnsConfigColumnsItems]?

        public init(columns: [Datadog.ProjectColumnsConfigColumnsItems]? = nil) {
            self.columns = columns
        }
    }
}
