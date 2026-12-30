public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationResponse: Hashable, Sendable, JSON.Coded {
        public var org: Datadog.V1Organization?

        public init(org: Datadog.V1Organization? = nil) {
            self.org = org
        }
    }
}
