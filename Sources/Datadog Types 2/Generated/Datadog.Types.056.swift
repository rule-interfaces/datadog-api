public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudflareAccountUpdateRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var apiKey: String
        public var email: String?
        public var name: String?
        public var resources: [String]?
        public var zones: [String]?

        public init(apiKey: String, email: String? = nil, name: String? = nil, resources: [String]? = nil, zones: [String]? = nil) {
            self.apiKey = apiKey
            self.email = email
            self.name = name
            self.resources = resources
            self.zones = zones
        }
    }
}
