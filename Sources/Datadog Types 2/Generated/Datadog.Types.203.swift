public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DemRumNode: Hashable, Sendable, JSON.Coded {
        public var query: String
        public var appId: String?
        public var id: String?

        public init(query: String, appId: String? = nil, id: String? = nil) {
            self.query = query
            self.appId = appId
            self.id = id
        }
    }
}
