import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CIAppCreatePipelineEventRequestData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.CIAppCreatePipelineEventRequestData.TypeValue.cipipelineResourceRequest)
        public let type: Datadog.CIAppCreatePipelineEventRequestData.TypeValue
        public var attributes: Datadog.CIAppCreatePipelineEventRequestAttributes?

        public init(attributes: Datadog.CIAppCreatePipelineEventRequestAttributes? = nil) {
            self.attributes = attributes
            self.type = .cipipelineResourceRequest
        }

        private init(type: Datadog.CIAppCreatePipelineEventRequestData.TypeValue, attributes: Datadog.CIAppCreatePipelineEventRequestAttributes?) {
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.CIAppCreatePipelineEventRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CIAppCreatePipelineEventRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cipipelineResourceRequest = "cipipeline_resource_request"
    }
}
