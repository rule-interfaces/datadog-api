public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnowflakeEventTableLogsIntegrationDataflowSettingsResponse: Hashable, Sendable, JSON.Coded {
        public var eventTableEventsEnabled: Bool?
        public var eventTableLogsEnabled: Bool?
        public var eventTableLogsIntervalMin: Int64?
        public var eventTableSpanEventsEnabled: Bool?
        public var eventTableSpansEnabled: Bool?

        public init(
            eventTableEventsEnabled: Bool? = nil,
            eventTableLogsEnabled: Bool? = nil,
            eventTableLogsIntervalMin: Int64? = nil,
            eventTableSpanEventsEnabled: Bool? = nil,
            eventTableSpansEnabled: Bool? = nil
        ) {
            self.eventTableEventsEnabled = eventTableEventsEnabled
            self.eventTableLogsEnabled = eventTableLogsEnabled
            self.eventTableLogsIntervalMin = eventTableLogsIntervalMin
            self.eventTableSpanEventsEnabled = eventTableSpanEventsEnabled
            self.eventTableSpansEnabled = eventTableSpansEnabled
        }
    }
}
