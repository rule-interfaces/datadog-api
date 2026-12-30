public import Coder
public import Datadog_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsMeasureRangeFilterInput: Hashable, Sendable, JSON.Coded {
        public var measureId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let operation: Datadog.ExperimentsMeasureRangeFilterInput.Operation
        public var values: [String]
        public var propertyId: String?

        public init(measureId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, values: [String], propertyId: String? = nil) {
            self.measureId = measureId
            self.values = values
            self.propertyId = propertyId
            self.operation = .between
        }

        private init(measureId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, operation: Datadog.ExperimentsMeasureRangeFilterInput.Operation, values: [String], propertyId: String?) {
            self.measureId = measureId
            self.operation = operation
            self.values = values
            self.propertyId = propertyId
        }
    }
}

extension Datadog.ExperimentsMeasureRangeFilterInput.Operation {
    public var description: String { rawValue }
}

extension Datadog.ExperimentsMeasureRangeFilterInput {
    public enum Operation: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case between = "BETWEEN"
    }
}
