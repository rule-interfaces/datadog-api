import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestResultSummaryData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.SyntheticsTestResultSummaryData.TypeValue.resultSummary)
        public let type: Datadog.SyntheticsTestResultSummaryData.TypeValue
        public var attributes: Datadog.SyntheticsTestResultSummaryAttributes?
        public var id: String?
        public var relationships: Datadog.SyntheticsTestResultRelationships?

        public init(attributes: Datadog.SyntheticsTestResultSummaryAttributes? = nil, id: String? = nil, relationships: Datadog.SyntheticsTestResultRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .resultSummary
        }

        private init(
            type: Datadog.SyntheticsTestResultSummaryData.TypeValue,
            attributes: Datadog.SyntheticsTestResultSummaryAttributes?,
            id: String?,
            relationships: Datadog.SyntheticsTestResultRelationships?
        ) {
            self.type = type
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
        }
    }
}

extension Datadog.SyntheticsTestResultSummaryData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SyntheticsTestResultSummaryData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case resultSummary = "result_summary"
    }
}
