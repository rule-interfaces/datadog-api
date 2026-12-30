public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentSearchResponseFieldFacetData: Hashable, Sendable, JSON.Coded {
        public var count: Int32?
        public var name: String?

        public init(count: Int32? = nil, name: String? = nil) {
            self.count = count
            self.name = name
        }
    }
}
