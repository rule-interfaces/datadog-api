import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TwilioIntegrationDataflowsRequest: Hashable, Sendable, JSON.Coded {
        @Named("twilio-alerts-logs")
        public var twilioAlertsLogs: Datadog.TwilioAlertsLogsIntegrationDataflowRequest?
        @Named("twilio-call-summaries-logs")
        public var twilioCallSummariesLogs: Datadog.TwilioCallSummariesLogsIntegrationDataflowRequest?
        @Named("twilio-cloud-cost-metrics")
        public var twilioCloudCostMetrics: Datadog.TwilioCloudCostMetricsIntegrationDataflowRequest?
        @Named("twilio-events-logs")
        public var twilioEventsLogs: Datadog.TwilioEventsLogsIntegrationDataflowRequest?
        @Named("twilio-messages-logs")
        public var twilioMessagesLogs: Datadog.TwilioMessagesLogsIntegrationDataflowRequest?

        public init(
            twilioAlertsLogs: Datadog.TwilioAlertsLogsIntegrationDataflowRequest? = nil,
            twilioCallSummariesLogs: Datadog.TwilioCallSummariesLogsIntegrationDataflowRequest? = nil,
            twilioCloudCostMetrics: Datadog.TwilioCloudCostMetricsIntegrationDataflowRequest? = nil,
            twilioEventsLogs: Datadog.TwilioEventsLogsIntegrationDataflowRequest? = nil,
            twilioMessagesLogs: Datadog.TwilioMessagesLogsIntegrationDataflowRequest? = nil
        ) {
            self.twilioAlertsLogs = twilioAlertsLogs
            self.twilioCallSummariesLogs = twilioCallSummariesLogs
            self.twilioCloudCostMetrics = twilioCloudCostMetrics
            self.twilioEventsLogs = twilioEventsLogs
            self.twilioMessagesLogs = twilioMessagesLogs
        }
    }
}
