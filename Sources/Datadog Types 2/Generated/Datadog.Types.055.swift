public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudflareAccountCreateRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var apiKey: String
        public var name: String
        public var email: String?
        public var resources: [String]?
        public var zones: [String]?

        public init(apiKey: String, name: String, email: String? = nil, resources: [String]? = nil, zones: [String]? = nil) {
            self.apiKey = apiKey
            self.name = name
            self.email = email
            self.resources = resources
            self.zones = zones
        }
    }
}
