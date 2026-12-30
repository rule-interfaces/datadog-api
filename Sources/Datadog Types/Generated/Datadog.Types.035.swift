public import Datadog_Types_1
public import Datadog_Types_24
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogsArchives: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.LogsArchiveDefinition]?

        public init(data: [Datadog.LogsArchiveDefinition]? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogsArchive: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.LogsArchiveDefinition?

        public init(data: Datadog.LogsArchiveDefinition? = nil) {
            self.data = data
        }
    }
}
