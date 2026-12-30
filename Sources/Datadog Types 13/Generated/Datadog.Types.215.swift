public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsSankeyNode: Hashable, Sendable, JSON.Coded {
        public var aggregatedNodes: [Datadog.ProductAnalyticsSankeyAggregatedNode]?
        public var column: Int64?
        public var dropoffValue: Int64?
        public var id: String?
        public var incomingValue: Int64?
        public var name: String?
        public var outgoingValue: Int64?
        public var type: Datadog.ProductAnalyticsSankeyNode.TypeValue?
        public var value: Int64?

        public init(
            aggregatedNodes: [Datadog.ProductAnalyticsSankeyAggregatedNode]? = nil,
            column: Int64? = nil,
            dropoffValue: Int64? = nil,
            id: String? = nil,
            incomingValue: Int64? = nil,
            name: String? = nil,
            outgoingValue: Int64? = nil,
            type: Datadog.ProductAnalyticsSankeyNode.TypeValue? = nil,
            value: Int64? = nil
        ) {
            self.aggregatedNodes = aggregatedNodes
            self.column = column
            self.dropoffValue = dropoffValue
            self.id = id
            self.incomingValue = incomingValue
            self.name = name
            self.outgoingValue = outgoingValue
            self.type = type
            self.value = value
        }
    }
}

extension Datadog.ProductAnalyticsSankeyNode.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "regular": .regular
            case "other": .other
            case "dropoff": .dropoff
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .regular: "regular"
        case .other: "other"
        case .dropoff: "dropoff"
        case .otherValue(let value): value
        }
    }
}

extension Datadog.ProductAnalyticsSankeyNode {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case regular
        case other
        case dropoff
        case otherValue(String)
    }
}
