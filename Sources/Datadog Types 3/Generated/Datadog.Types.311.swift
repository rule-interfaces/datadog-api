public import Coder
public import Datadog_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsPropertyNullFilterInput: Hashable, Sendable, JSON.Coded {
        public var operation: Datadog.ExperimentsPropertyNullFilterInput.Operation
        public var propertyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var measureId: String?
        public var values: [String]?

        public init(operation: Datadog.ExperimentsPropertyNullFilterInput.Operation, propertyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, measureId: String? = nil, values: [String]? = nil) {
            self.operation = operation
            self.propertyId = propertyId
            self.measureId = measureId
            self.values = values
        }
    }
}

extension Datadog.ExperimentsPropertyNullFilterInput.Operation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "IS_NULL": .isNull
            case "IS_NOT_NULL": .isNotNull
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .isNull: "IS_NULL"
        case .isNotNull: "IS_NOT_NULL"
        case .other(let value): value
        }
    }
}

extension Datadog.ExperimentsPropertyNullFilterInput {
    public enum Operation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case isNull
        case isNotNull
        case other(String)
    }
}
