public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharedDashboardIncludedUserAttributes: Hashable, Sendable, JSON.Coded {
        public var handle: String
        public var name: String

        public init(handle: String, name: String) {
            self.handle = handle
            self.name = name
        }
    }
}
