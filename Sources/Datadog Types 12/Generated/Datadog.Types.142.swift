public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IoCTriageWriteResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.IoCTriageWriteResponseAttributes?
        public var id: String?
        public var type: String?

        public init(attributes: Datadog.IoCTriageWriteResponseAttributes? = nil, id: String? = nil, type: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}
