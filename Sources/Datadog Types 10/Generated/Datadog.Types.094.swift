public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CsmAgentlessHostFacetData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CsmAgentlessHostFacetAttributes
        public var id: String
        public let type: Datadog.CsmAgentlessHostFacetData.TypeValue

        public init(attributes: Datadog.CsmAgentlessHostFacetAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .agentlessHostFacet
        }

        private init(attributes: Datadog.CsmAgentlessHostFacetAttributes, id: String, type: Datadog.CsmAgentlessHostFacetData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.CsmAgentlessHostFacetData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CsmAgentlessHostFacetData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentlessHostFacet = "agentless_host_facet"
    }
}
