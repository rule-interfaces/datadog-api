public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IPAllowlistAttributes: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var entries: [Datadog.IPAllowlistEntry]?

        public init(enabled: Bool? = nil, entries: [Datadog.IPAllowlistEntry]? = nil) {
            self.enabled = enabled
            self.entries = entries
        }
    }
}
