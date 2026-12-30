public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineClientIdentityRule: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var commonNames: [String]?
        public var dnsSans: [String]?
        public var uriSans: [String]?

        public init(name: String, commonNames: [String]? = nil, dnsSans: [String]? = nil, uriSans: [String]? = nil) {
            self.name = name
            self.commonNames = commonNames
            self.dnsSans = dnsSans
            self.uriSans = uriSans
        }
    }
}
