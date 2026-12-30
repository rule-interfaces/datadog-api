public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Event: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var integrationId: String?
        public var name: String?
        public var sourceId: Int64?
        public var type: String?
        public var uid: String?
        @Rest
        public var additional: [String: JSON]

        public init(id: String? = nil, integrationId: String? = nil, name: String? = nil, sourceId: Int64? = nil, type: String? = nil, uid: String? = nil, additional: [String: JSON] = [:]) {
            self.id = id
            self.integrationId = integrationId
            self.name = name
            self.sourceId = sourceId
            self.type = type
            self.uid = uid
            self.additional = additional
        }
    }
}
