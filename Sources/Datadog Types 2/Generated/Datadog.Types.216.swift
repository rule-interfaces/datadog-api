public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DowntimeMonitorIdentifierTags: Hashable, Sendable, JSON.Coded {
        public var monitorTags: [String]
        @Rest
        public var additional: [String: JSON]

        public init(monitorTags: [String], additional: [String: JSON] = [:]) {
            self.monitorTags = monitorTags
            self.additional = additional
        }
    }
}
