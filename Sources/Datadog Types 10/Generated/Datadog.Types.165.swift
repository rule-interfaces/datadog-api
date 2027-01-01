public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CsmHostFacetInfoAttributes: Hashable, Sendable, JSON.Coded {
        public var items: [Datadog.CsmHostFacetInfoItem]

        public init(items: [Datadog.CsmHostFacetInfoItem]) {
            self.items = items
        }
    }
}
