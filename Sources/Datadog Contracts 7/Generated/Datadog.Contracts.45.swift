public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts7.V2.LlmObs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var annotatedInteractions: DatadogContracts7.V2.LlmObs.V1.AnnotatedInteractions { get }
            var annotationQueues: DatadogContracts7.V2.LlmObs.V1.AnnotationQueues { get }
            var evaluators: DatadogContracts7.V2.LlmObs.V1.Evaluators { get }
            var experimentation: DatadogContracts7.V2.LlmObs.V1.Experimentation { get }
            var experiments: DatadogContracts7.V2.LlmObs.V1.Experiments { get }
            var integrations: DatadogContracts7.V2.LlmObs.V1.Integrations { get }
            var projects: DatadogContracts7.V2.LlmObs.V1.Projects { get }
            var prompts: DatadogContracts7.V2.LlmObs.V1.Prompts { get }
            var spans: DatadogContracts7.V2.LlmObs.V1.Spans { get }
            var topicDiscoveryClusteredPoints: DatadogContracts7.V2.LlmObs.V1.TopicDiscoveryClusteredPoints { get }
            var topicDiscoveryConfigs: DatadogContracts7.V2.LlmObs.V1.TopicDiscoveryConfigs { get }
            var topicDiscoveryRuns: DatadogContracts7.V2.LlmObs.V1.TopicDiscoveryRuns { get }
            var topicDiscoveryTemplates: DatadogContracts7.V2.LlmObs.V1.TopicDiscoveryTemplates { get }
            var topicDiscoveryTopics: DatadogContracts7.V2.LlmObs.V1.TopicDiscoveryTopics { get }
            var datasets: DatadogContracts7.V2.LlmObs.V1.Datasets { get }
        }
    }
}

extension DatadogContracts7.V2.LlmObs.V1: HTTP.Interface {}
