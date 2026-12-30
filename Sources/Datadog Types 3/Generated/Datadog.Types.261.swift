public import Coder
public import Datadog_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsPropertyFilterInput: Hashable, Sendable, JSON.Coded {
        public var operation: Datadog.ExperimentsPropertyFilterInput.Operation
        public var propertyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var values: [String]
        public var measureId: String?

        public init(operation: Datadog.ExperimentsPropertyFilterInput.Operation, propertyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, values: [String], measureId: String? = nil) {
            self.operation = operation
            self.propertyId = propertyId
            self.values = values
            self.measureId = measureId
        }
    }
}

extension Datadog.ExperimentsPropertyFilterInput.Operation {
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

extension Datadog.ExperimentsPropertyFilterInput {
    public enum Operation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `is`
        case isNot
        case other(String)
    }
}
