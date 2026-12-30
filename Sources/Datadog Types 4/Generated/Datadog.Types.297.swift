public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentSearchResponseUserFacetData: Hashable, Sendable, JSON.Coded {
        public var count: Int32?
        public var email: String?
        public var handle: String?
        public var name: String?
        public var uuid: String?

        public init(count: Int32? = nil, email: String? = nil, handle: String? = nil, name: String? = nil, uuid: String? = nil) {
            self.count = count
            self.email = email
            self.handle = handle
            self.name = name
            self.uuid = uuid
        }
    }
}
