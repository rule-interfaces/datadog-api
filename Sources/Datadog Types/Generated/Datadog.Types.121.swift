import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_24
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestResultData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.SyntheticsTestResultData.TypeValue.result)
        public let type: Datadog.SyntheticsTestResultData.TypeValue
        public var attributes: Datadog.SyntheticsTestResultAttributes?
        public var id: String?
        public var relationships: Datadog.SyntheticsTestResultRelationships?

        @inline(never)
        public init(attributes: Datadog.SyntheticsTestResultAttributes? = nil, id: String? = nil, relationships: Datadog.SyntheticsTestResultRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .result
        }

        private init(type: Datadog.SyntheticsTestResultData.TypeValue, attributes: Datadog.SyntheticsTestResultAttributes?, id: String?, relationships: Datadog.SyntheticsTestResultRelationships?) {
            self.type = type
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
        }
    }
}

extension Datadog.SyntheticsTestResultData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SyntheticsTestResultData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case result
    }
}
