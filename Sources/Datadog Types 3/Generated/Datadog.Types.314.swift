public import Coder
public import Datadog_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsMeasureNullFilterInput: Hashable, Sendable, JSON.Coded {
        public var measureId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var operation: Datadog.ExperimentsMeasureNullFilterInput.Operation
        public var propertyId: String?
        public var values: [String]?

        public init(measureId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, operation: Datadog.ExperimentsMeasureNullFilterInput.Operation, propertyId: String? = nil, values: [String]? = nil) {
            self.measureId = measureId
            self.operation = operation
            self.propertyId = propertyId
            self.values = values
        }
    }
}

extension Datadog.ExperimentsMeasureNullFilterInput.Operation {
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

extension Datadog.ExperimentsMeasureNullFilterInput {
    public enum Operation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case isNull
        case isNotNull
        case other(String)
    }
}
