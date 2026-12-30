public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FacetInfoRequestData: Hashable, Sendable, JSON.Coded {
        public var type: Datadog.FacetInfoRequestData.TypeValue
        public var attributes: Datadog.FacetInfoRequestDataAttributes?
        public var id: String?

        public init(type: Datadog.FacetInfoRequestData.TypeValue, attributes: Datadog.FacetInfoRequestDataAttributes? = nil, id: String? = nil) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.FacetInfoRequestData.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "users_facet_info_request": .usersFacetInfoRequest
            case "accounts_facet_info_request": .accountsFacetInfoRequest
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .usersFacetInfoRequest: "users_facet_info_request"
        case .accountsFacetInfoRequest: "accounts_facet_info_request"
        case .other(let value): value
        }
    }
}

extension Datadog.FacetInfoRequestData {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case usersFacetInfoRequest
        case accountsFacetInfoRequest
        case other(String)
    }
}
