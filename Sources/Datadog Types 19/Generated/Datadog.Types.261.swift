import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TwilioIntegrationDataflowsResponse: Hashable, Sendable, JSON.Coded {
        @Named("twilio-alerts-logs")
        public var twilioAlertsLogs: Datadog.TwilioAlertsLogsIntegrationDataflowResponse?
        @Named("twilio-call-summaries-logs")
        public var twilioCallSummariesLogs: Datadog.TwilioCallSummariesLogsIntegrationDataflowResponse?
        @Named("twilio-cloud-cost-metrics")
        public var twilioCloudCostMetrics: Datadog.TwilioCloudCostMetricsIntegrationDataflowResponse?
        @Named("twilio-events-logs")
        public var twilioEventsLogs: Datadog.TwilioEventsLogsIntegrationDataflowResponse?
        @Named("twilio-messages-logs")
        public var twilioMessagesLogs: Datadog.TwilioMessagesLogsIntegrationDataflowResponse?

        public init(
            twilioAlertsLogs: Datadog.TwilioAlertsLogsIntegrationDataflowResponse? = nil,
            twilioCallSummariesLogs: Datadog.TwilioCallSummariesLogsIntegrationDataflowResponse? = nil,
            twilioCloudCostMetrics: Datadog.TwilioCloudCostMetricsIntegrationDataflowResponse? = nil,
            twilioEventsLogs: Datadog.TwilioEventsLogsIntegrationDataflowResponse? = nil,
            twilioMessagesLogs: Datadog.TwilioMessagesLogsIntegrationDataflowResponse? = nil
        ) {
            self.twilioAlertsLogs = twilioAlertsLogs
            self.twilioCallSummariesLogs = twilioCallSummariesLogs
            self.twilioCloudCostMetrics = twilioCloudCostMetrics
            self.twilioEventsLogs = twilioEventsLogs
            self.twilioMessagesLogs = twilioMessagesLogs
        }
    }
}
