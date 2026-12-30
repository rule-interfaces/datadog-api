public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IPAllowlistEntry: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IPAllowlistEntryData

        public init(data: Datadog.IPAllowlistEntryData) {
            self.data = data
        }
    }
}
