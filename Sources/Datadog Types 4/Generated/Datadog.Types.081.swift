public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IPPrefixesSynthetics: Hashable, Sendable, JSON.Coded {
        public var prefixesIpv4: [String]?
        public var prefixesIpv4ByLocation: [String: [String]]?
        public var prefixesIpv6: [String]?
        public var prefixesIpv6ByLocation: [String: [String]]?

        public init(prefixesIpv4: [String]? = nil, prefixesIpv4ByLocation: [String: [String]]? = nil, prefixesIpv6: [String]? = nil, prefixesIpv6ByLocation: [String: [String]]? = nil) {
            self.prefixesIpv4 = prefixesIpv4
            self.prefixesIpv4ByLocation = prefixesIpv4ByLocation
            self.prefixesIpv6 = prefixesIpv6
            self.prefixesIpv6ByLocation = prefixesIpv6ByLocation
        }
    }
}
