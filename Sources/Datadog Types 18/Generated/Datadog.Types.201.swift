public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsScalarColumn: Hashable, Sendable, JSON.Coded {
        public var meta: Datadog.ProductAnalyticsScalarColumnMeta?
        public var name: String?
        public var type: Datadog.ProductAnalyticsScalarColumn.TypeValue?
        public var values: [JSON]?

        public init(meta: Datadog.ProductAnalyticsScalarColumnMeta? = nil, name: String? = nil, type: Datadog.ProductAnalyticsScalarColumn.TypeValue? = nil, values: [JSON]? = nil) {
            self.meta = meta
            self.name = name
            self.type = type
            self.values = values
        }
    }
}

extension Datadog.ProductAnalyticsScalarColumn.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "number": .number
            case "group": .group
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .number: "number"
        case .group: "group"
        case .other(let value): value
        }
    }
}

extension Datadog.ProductAnalyticsScalarColumn {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case number
        case group
        case other(String)
    }
}
