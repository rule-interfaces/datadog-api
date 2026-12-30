import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntityV3ServiceDatadog: Hashable, Sendable, JSON.Coded {
        @Named("codeLocations")
        public var codeLocations: [Datadog.EntityV3DatadogCodeLocationItem]?
        public var events: [Datadog.EntityV3DatadogEventItem]?
        public var logs: [Datadog.EntityV3DatadogLogItem]?
        @Named("performanceData")
        public var performanceData: Datadog.EntityV3DatadogPerformance?
        public var pipelines: Datadog.EntityV3DatadogPipelines?

        public init(
            codeLocations: [Datadog.EntityV3DatadogCodeLocationItem]? = nil,
            events: [Datadog.EntityV3DatadogEventItem]? = nil,
            logs: [Datadog.EntityV3DatadogLogItem]? = nil,
            performanceData: Datadog.EntityV3DatadogPerformance? = nil,
            pipelines: Datadog.EntityV3DatadogPipelines? = nil
        ) {
            self.codeLocations = codeLocations
            self.events = events
            self.logs = logs
            self.performanceData = performanceData
            self.pipelines = pipelines
        }
    }
}
