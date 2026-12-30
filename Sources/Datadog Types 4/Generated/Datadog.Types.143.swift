public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentNotificationHandle: Hashable, Sendable, JSON.Coded {
        public var displayName: String?
        public var handle: String?

        public init(displayName: String? = nil, handle: String? = nil) {
            self.displayName = displayName
            self.handle = handle
        }
    }
}
