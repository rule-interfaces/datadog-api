public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommitmentsCoverageScalarResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CommitmentsCoverageScalarResponseAttributes
        public var id: String
        public let type: Datadog.CommitmentsCoverageScalarResponseData.TypeValue

        public init(attributes: Datadog.CommitmentsCoverageScalarResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .scalarResponse
        }

        private init(attributes: Datadog.CommitmentsCoverageScalarResponseAttributes, id: String, type: Datadog.CommitmentsCoverageScalarResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.CommitmentsCoverageScalarResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CommitmentsCoverageScalarResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case scalarResponse = "scalar_response"
    }
}
