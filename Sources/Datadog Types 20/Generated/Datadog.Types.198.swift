public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FacetInfoResponseData: Hashable, Sendable, JSON.Coded {
        public var type: Datadog.FacetInfoResponseData.TypeValue
        public var attributes: Datadog.FacetInfoResponseDataAttributes?
        public var id: String?

        public init(type: Datadog.FacetInfoResponseData.TypeValue, attributes: Datadog.FacetInfoResponseDataAttributes? = nil, id: String? = nil) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.FacetInfoResponseData.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "users_facet_info": .usersFacetInfo
            case "accounts_facet_info": .accountsFacetInfo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .usersFacetInfo: "users_facet_info"
        case .accountsFacetInfo: "accounts_facet_info"
        case .other(let value): value
        }
    }
}

extension Datadog.FacetInfoResponseData {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case usersFacetInfo
        case accountsFacetInfo
        case other(String)
    }
}
