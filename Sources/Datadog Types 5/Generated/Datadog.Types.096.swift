public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OAuth2WellKnownSitesAttributes: Hashable, Sendable, JSON.Coded {
        public var sites: [String]

        public init(sites: [String]) {
            self.sites = sites
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnCallTeamAttributes: Hashable, Sendable, JSON.Coded {
        public var avatar: String
        public var description: String
        public var handle: String
        public var name: String

        public init(avatar: String, description: String, handle: String, name: String) {
            self.avatar = avatar
            self.description = description
            self.handle = handle
            self.name = name
        }
    }
}
