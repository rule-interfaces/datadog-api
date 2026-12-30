public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DashboardUsageUser: Hashable, Sendable, JSON.Coded {
        public var handle: String?
        public var id: String?
        public var isDisabled: Bool?
        public var name: String?

        public init(handle: String? = nil, id: String? = nil, isDisabled: Bool? = nil, name: String? = nil) {
            self.handle = handle
            self.id = id
            self.isDisabled = isDisabled
            self.name = name
        }
    }
}
