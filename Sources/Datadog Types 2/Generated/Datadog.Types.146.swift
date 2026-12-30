public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudflareAccountResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var email: String?
        public var resources: [String]?
        public var zones: [String]?

        public init(name: String, email: String? = nil, resources: [String]? = nil, zones: [String]? = nil) {
            self.name = name
            self.email = email
            self.resources = resources
            self.zones = zones
        }
    }
}
