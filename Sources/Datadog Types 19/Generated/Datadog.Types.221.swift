public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityFilterVersionAttributes: Hashable, Sendable, JSON.Coded {
        public var date: Int64
        public var filters: [Datadog.SecurityFilterVersionEntry]
        public var version: Int32

        public init(date: Int64, filters: [Datadog.SecurityFilterVersionEntry], version: Int32) {
            self.date = date
            self.filters = filters
            self.version = version
        }
    }
}
