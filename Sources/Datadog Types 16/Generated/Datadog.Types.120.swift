public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CsmHostFacetInfoData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CsmHostFacetInfoAttributes
        public var id: String
        public var meta: Datadog.CsmHostFacetInfoMeta
        public let type: Datadog.CsmHostFacetInfoData.TypeValue

        public init(attributes: Datadog.CsmHostFacetInfoAttributes, id: String, meta: Datadog.CsmHostFacetInfoMeta) {
            self.attributes = attributes
            self.id = id
            self.meta = meta
            self.type = .facetInfo
        }

        private init(attributes: Datadog.CsmHostFacetInfoAttributes, id: String, meta: Datadog.CsmHostFacetInfoMeta, type: Datadog.CsmHostFacetInfoData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.meta = meta
            self.type = type
        }
    }
}

extension Datadog.CsmHostFacetInfoData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CsmHostFacetInfoData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case facetInfo = "facet_info"
    }
}
