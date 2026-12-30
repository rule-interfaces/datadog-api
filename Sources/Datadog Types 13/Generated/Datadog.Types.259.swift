public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineKafkaSource: Hashable, Sendable, JSON.Coded {
        public var groupId: String
        public var id: String
        public var topics: [String]
        public let type: Datadog.ObservabilityPipelineKafkaSource.TypeValue
        public var bootstrapServersKey: String?
        public var librdkafkaOptions: [Datadog.ObservabilityPipelineKafkaLibrdkafkaOption]?
        public var sasl: Datadog.ObservabilityPipelineKafkaSasl?
        public var tls: Datadog.ObservabilityPipelineTls?

        public init(
            groupId: String,
            id: String,
            topics: [String],
            bootstrapServersKey: String? = nil,
            librdkafkaOptions: [Datadog.ObservabilityPipelineKafkaLibrdkafkaOption]? = nil,
            sasl: Datadog.ObservabilityPipelineKafkaSasl? = nil,
            tls: Datadog.ObservabilityPipelineTls? = nil
        ) {
            self.groupId = groupId
            self.id = id
            self.topics = topics
            self.bootstrapServersKey = bootstrapServersKey
            self.librdkafkaOptions = librdkafkaOptions
            self.sasl = sasl
            self.tls = tls
            self.type = .kafka
        }

        private init(
            groupId: String,
            id: String,
            topics: [String],
            type: Datadog.ObservabilityPipelineKafkaSource.TypeValue,
            bootstrapServersKey: String?,
            librdkafkaOptions: [Datadog.ObservabilityPipelineKafkaLibrdkafkaOption]?,
            sasl: Datadog.ObservabilityPipelineKafkaSasl?,
            tls: Datadog.ObservabilityPipelineTls?
        ) {
            self.groupId = groupId
            self.id = id
            self.topics = topics
            self.type = type
            self.bootstrapServersKey = bootstrapServersKey
            self.librdkafkaOptions = librdkafkaOptions
            self.sasl = sasl
            self.tls = tls
        }
    }
}

extension Datadog.ObservabilityPipelineKafkaSource.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineKafkaSource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case kafka
    }
}
