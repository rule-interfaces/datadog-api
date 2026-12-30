public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XRayServicesIncludeOnly: Hashable, Sendable, JSON.Coded {
        public var includeOnly: [String]

        public init(includeOnly: [String]) {
            self.includeOnly = includeOnly
        }
    }
}
