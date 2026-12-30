public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineAddHostnameProcessor: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var id: String
        public var include: String
        public let type: Datadog.ObservabilityPipelineAddHostnameProcessor.TypeValue
        public var displayName: String?

        public init(enabled: Bool, id: String, include: String, displayName: String? = nil) {
            self.enabled = enabled
            self.id = id
            self.include = include
            self.displayName = displayName
            self.type = .addHostname
        }

        private init(enabled: Bool, id: String, include: String, type: Datadog.ObservabilityPipelineAddHostnameProcessor.TypeValue, displayName: String?) {
            self.enabled = enabled
            self.id = id
            self.include = include
            self.type = type
            self.displayName = displayName
        }
    }
}

extension Datadog.ObservabilityPipelineAddHostnameProcessor.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineAddHostnameProcessor {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case addHostname = "add_hostname"
    }
}
