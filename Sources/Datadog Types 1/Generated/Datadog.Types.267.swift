public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingDimensionsMappingBodyItemAttributesEndpointsItems: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var keys: [String]?
        public var status: Datadog.BillingDimensionsMappingBodyItemAttributesEndpointsItems.Status?

        public init(id: String? = nil, keys: [String]? = nil, status: Datadog.BillingDimensionsMappingBodyItemAttributesEndpointsItems.Status? = nil) {
            self.id = id
            self.keys = keys
            self.status = status
        }
    }
}

extension Datadog.BillingDimensionsMappingBodyItemAttributesEndpointsItems.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OK": .ok
            case "NOT_FOUND": .notFound
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ok: "OK"
        case .notFound: "NOT_FOUND"
        case .other(let value): value
        }
    }
}

extension Datadog.BillingDimensionsMappingBodyItemAttributesEndpointsItems {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ok
        case notFound
        case other(String)
    }
}
