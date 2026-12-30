public import Datadog_Types_1
public import Datadog_Types_24
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AnalysisResponseDataAttributes
        public var id: String
        public let type: Datadog.AnalysisResponseData.TypeValue

        public init(attributes: Datadog.AnalysisResponseDataAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .serverRequest
        }

        private init(attributes: Datadog.AnalysisResponseDataAttributes, id: String, type: Datadog.AnalysisResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.AnalysisResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AnalysisResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case serverRequest = "server_request"
    }
}
