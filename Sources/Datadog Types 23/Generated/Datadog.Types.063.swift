public import Datadog_Types_1
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsAnnotationQueueResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.LLMObsAnnotationQueueDataResponse

        public init(data: Datadog.LLMObsAnnotationQueueDataResponse) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsExperimentationAnalyticsResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.LLMObsExperimentationAnalyticsDataResponse

        public init(data: Datadog.LLMObsExperimentationAnalyticsDataResponse) {
            self.data = data
        }
    }
}
