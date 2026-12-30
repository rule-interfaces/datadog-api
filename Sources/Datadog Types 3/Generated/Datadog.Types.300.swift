public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HostMapWidgetGroupBy: Hashable, Sendable, JSON.Coded {
        public var column: String
        public var key: String?

        public init(column: String, key: String? = nil) {
            self.column = column
            self.key = key
        }
    }
}
