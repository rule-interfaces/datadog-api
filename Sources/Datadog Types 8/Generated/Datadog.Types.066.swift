public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAppsDatastoreItemRequestDataAttributesItemChanges: Hashable, Sendable, JSON.Coded {
        public var opsSet: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(opsSet: JSON? = nil, additional: [String: JSON] = [:]) {
            self.opsSet = opsSet
            self.additional = additional
        }
    }
}
