public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AnalysisRequestDataAttributes
        public let type: Datadog.AnalysisRequestData.TypeValue
        public var id: String?

        public init(attributes: Datadog.AnalysisRequestDataAttributes, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .analysisRequest
        }

        private init(attributes: Datadog.AnalysisRequestDataAttributes, type: Datadog.AnalysisRequestData.TypeValue, id: String?) {
            self.attributes = attributes
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.AnalysisRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AnalysisRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case analysisRequest = "analysis_request"
    }
}
