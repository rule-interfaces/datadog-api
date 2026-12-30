public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsWarehouseExposureFilter: Hashable, Sendable, JSON.Coded {
        public var operation: Datadog.ExperimentsWarehouseExposureFilter.Operation
        public var propertyId: String
        public var values: [String]

        public init(operation: Datadog.ExperimentsWarehouseExposureFilter.Operation, propertyId: String, values: [String]) {
            self.operation = operation
            self.propertyId = propertyId
            self.values = values
        }
    }
}

extension Datadog.ExperimentsWarehouseExposureFilter.Operation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "IS": .`is`
            case "IS_NOT": .isNot
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`is`: "IS"
        case .isNot: "IS_NOT"
        case .other(let value): value
        }
    }
}

extension Datadog.ExperimentsWarehouseExposureFilter {
    public enum Operation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `is`
        case isNot
        case other(String)
    }
}
