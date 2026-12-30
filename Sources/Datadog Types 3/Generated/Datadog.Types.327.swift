public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunnelStep: Hashable, Sendable, JSON.Coded {
        public var facet: String
        public var value: String

        public init(facet: String, value: String) {
            self.facet = facet
            self.value = value
        }
    }
}
