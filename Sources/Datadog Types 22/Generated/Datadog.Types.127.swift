public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommitmentsSavingsScalarResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CommitmentsSavingsScalarResponseAttributes
        public var id: String
        public let type: Datadog.CommitmentsSavingsScalarResponseData.TypeValue

        public init(attributes: Datadog.CommitmentsSavingsScalarResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .scalarResponse
        }

        private init(attributes: Datadog.CommitmentsSavingsScalarResponseAttributes, id: String, type: Datadog.CommitmentsSavingsScalarResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.CommitmentsSavingsScalarResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CommitmentsSavingsScalarResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case scalarResponse = "scalar_response"
    }
}
