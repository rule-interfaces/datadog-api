public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListEnvironmentsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.Environment]
        public var meta: Datadog.EnvironmentsPaginationMeta?

        public init(data: [Datadog.Environment], meta: Datadog.EnvironmentsPaginationMeta? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
