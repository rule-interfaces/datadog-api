public import Datadog_Types_1
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SAMLConfigurationsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.SAMLConfiguration]?
        public var included: [Datadog.Role]?

        public init(data: [Datadog.SAMLConfiguration]? = nil, included: [Datadog.Role]? = nil) {
            self.data = data
            self.included = included
        }
    }
}
