public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringTriageUser: Hashable, Sendable, JSON.Coded {
        public var uuid: String
        public var handle: String?
        public var icon: String?
        public var id: Int64?
        public var name: String?

        public init(uuid: String, handle: String? = nil, icon: String? = nil, id: Int64? = nil, name: String? = nil) {
            self.uuid = uuid
            self.handle = handle
            self.icon = icon
            self.id = id
            self.name = name
        }
    }
}
