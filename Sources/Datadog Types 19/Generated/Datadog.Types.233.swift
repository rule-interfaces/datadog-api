public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScaRequestDataAttributesTags: Hashable, Sendable, JSON.Coded {
        public var tool: Datadog.ScaRequestDataAttributesTagsTool?
        @Rest
        public var additional: [String: String]

        public init(tool: Datadog.ScaRequestDataAttributesTagsTool? = nil, additional: [String: String] = [:]) {
            self.tool = tool
            self.additional = additional
        }
    }
}
