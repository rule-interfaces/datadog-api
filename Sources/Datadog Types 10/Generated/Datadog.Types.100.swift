public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DdsqlTabularQueryRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var query: String
        public var time: Datadog.DdsqlTabularQueryTimeWindow
        public var rowLimit: Int64?

        public init(query: String, time: Datadog.DdsqlTabularQueryTimeWindow, rowLimit: Int64? = nil) {
            self.query = query
            self.time = time
            self.rowLimit = rowLimit
        }
    }
}
