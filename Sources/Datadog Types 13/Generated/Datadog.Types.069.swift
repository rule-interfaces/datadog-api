public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProcessSummariesMeta: Hashable, Sendable, JSON.Coded {
        public var page: Datadog.ProcessSummariesMetaPage?

        public init(page: Datadog.ProcessSummariesMetaPage? = nil) {
            self.page = page
        }
    }
}
