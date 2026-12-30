public import Datadog_Types_1
public import Datadog_Types_20
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthNMappingResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AuthNMapping?
        public var included: [Datadog.AuthNMappingIncluded]?

        public init(data: Datadog.AuthNMapping? = nil, included: [Datadog.AuthNMappingIncluded]? = nil) {
            self.data = data
            self.included = included
        }
    }
}
