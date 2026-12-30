public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModelLabFacetKeysResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ModelLabFacetKeysData

        public init(data: Datadog.ModelLabFacetKeysData) {
            self.data = data
        }
    }
}
