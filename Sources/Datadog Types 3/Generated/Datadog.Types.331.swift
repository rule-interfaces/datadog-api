public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HeatgridSortByLabel: Hashable, Sendable, JSON.Coded {
        public var order: Datadog.HeatgridSortByLabel.Order
        public let property: Datadog.HeatgridSortByLabel.Property

        public init(order: Datadog.HeatgridSortByLabel.Order) {
            self.order = order
            self.property = .label
        }

        private init(order: Datadog.HeatgridSortByLabel.Order, property: Datadog.HeatgridSortByLabel.Property) {
            self.order = order
            self.property = property
        }
    }
}

extension Datadog.HeatgridSortByLabel.Order {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "asc": .asc
            case "desc": .desc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .asc: "asc"
        case .desc: "desc"
        case .other(let value): value
        }
    }
}

extension Datadog.HeatgridSortByLabel.Property {
    public var description: String { rawValue }
}

extension Datadog.HeatgridSortByLabel {
    public enum Order: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}

extension Datadog.HeatgridSortByLabel {
    public enum Property: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case label
    }
}
