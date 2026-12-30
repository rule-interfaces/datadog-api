public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CsmUnifiedHostFacetData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CsmAgentlessHostFacetAttributes
        public var id: String
        public let type: Datadog.CsmUnifiedHostFacetData.TypeValue

        public init(attributes: Datadog.CsmAgentlessHostFacetAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .unifiedHostFacet
        }

        private init(attributes: Datadog.CsmAgentlessHostFacetAttributes, id: String, type: Datadog.CsmUnifiedHostFacetData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.CsmUnifiedHostFacetData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CsmUnifiedHostFacetData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case unifiedHostFacet = "unified_host_facet"
    }
}
