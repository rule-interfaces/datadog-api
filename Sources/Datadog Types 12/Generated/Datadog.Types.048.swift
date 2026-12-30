public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IoCTriageWriteRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.IoCTriageWriteRequestAttributes
        public var type: String

        public init(attributes: Datadog.IoCTriageWriteRequestAttributes, type: String) {
            self.attributes = attributes
            self.type = type
        }
    }
}
