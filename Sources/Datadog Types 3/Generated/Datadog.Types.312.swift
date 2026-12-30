public import Coder
public import Datadog_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsMeasureComparisonFilterInput: Hashable, Sendable, JSON.Coded {
        public var measureId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var operation: String
        public var values: [String]
        public var propertyId: String?

        public init(measureId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, operation: String, values: [String], propertyId: String? = nil) {
            self.measureId = measureId
            self.operation = operation
            self.values = values
            self.propertyId = propertyId
        }
    }
}
