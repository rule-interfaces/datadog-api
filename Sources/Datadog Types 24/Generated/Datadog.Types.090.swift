public import Datadog_Types_1
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogsArchiveCreateRequestDefinition: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var attributes: Datadog.LogsArchiveCreateRequestAttributes?

        public init(type: String, attributes: Datadog.LogsArchiveCreateRequestAttributes? = nil) {
            self.type = type
            self.attributes = attributes
        }
    }
}
