public import Datadog_Types_1
public import Datadog_Types_20
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct APIKeyResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.FullAPIKey?
        public var included: [Datadog.APIKeyResponseIncludedItem]?

        public init(data: Datadog.FullAPIKey? = nil, included: [Datadog.APIKeyResponseIncludedItem]? = nil) {
            self.data = data
            self.included = included
        }
    }
}
