public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IoCTriageWriteResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IoCTriageWriteResponseData?

        public init(data: Datadog.IoCTriageWriteResponseData? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GlobalVariableJsonPatchRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.GlobalVariableJsonPatchRequestDataAttributes?
        public var type: String?

        public init(attributes: Datadog.GlobalVariableJsonPatchRequestDataAttributes? = nil, type: String? = nil) {
            self.attributes = attributes
            self.type = type
        }
    }
}
