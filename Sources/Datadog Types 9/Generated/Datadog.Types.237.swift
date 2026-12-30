public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WildcardWidgetSpecification: Hashable, Sendable, JSON.Coded {
        public var contents: JSON
        public var type: Datadog.WildcardWidgetSpecification.TypeValue

        public init(contents: JSON, type: Datadog.WildcardWidgetSpecification.TypeValue) {
            self.contents = contents
            self.type = type
        }
    }
}

extension Datadog.WildcardWidgetSpecification.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "vega": .vega
            case "vega-lite": .vegaLite
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .vega: "vega"
        case .vegaLite: "vega-lite"
        case .other(let value): value
        }
    }
}

extension Datadog.WildcardWidgetSpecification {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case vega
        case vegaLite
        case other(String)
    }
}
