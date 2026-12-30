public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorklflowGetInstanceResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.WorklflowGetInstanceResponseDataAttributes?
        @Rest
        public var additional: [String: JSON]

        public init(attributes: Datadog.WorklflowGetInstanceResponseDataAttributes? = nil, additional: [String: JSON] = [:]) {
            self.attributes = attributes
            self.additional = additional
        }
    }
}
