public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityFiltersResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.SecurityFilter]?
        public var meta: Datadog.SecurityFilterMeta?

        public init(data: [Datadog.SecurityFilter]? = nil, meta: Datadog.SecurityFilterMeta? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
