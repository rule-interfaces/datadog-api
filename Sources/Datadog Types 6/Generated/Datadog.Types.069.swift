public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SAMLConfigurationUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var idpInitiated: Bool?
        public var jitDomains: [String]?

        public init(idpInitiated: Bool? = nil, jitDomains: [String]? = nil) {
            self.idpInitiated = idpInitiated
            self.jitDomains = jitDomains
        }
    }
}
