public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationCreateResponse: Hashable, Sendable, JSON.Coded {
        public var apiKey: Datadog.ApiKey?
        public var applicationKey: Datadog.ApplicationKey?
        public var org: Datadog.V1Organization?
        public var user: Datadog.V1User?

        public init(apiKey: Datadog.ApiKey? = nil, applicationKey: Datadog.ApplicationKey? = nil, org: Datadog.V1Organization? = nil, user: Datadog.V1User? = nil) {
            self.apiKey = apiKey
            self.applicationKey = applicationKey
            self.org = org
            self.user = user
        }
    }
}
