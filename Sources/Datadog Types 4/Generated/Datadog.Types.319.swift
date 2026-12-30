public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IoCSignalSeverityCount: Hashable, Sendable, JSON.Coded {
        public var count: Int64?
        public var severity: String?

        public init(count: Int64? = nil, severity: String? = nil) {
            self.count = count
            self.severity = severity
        }
    }
}
