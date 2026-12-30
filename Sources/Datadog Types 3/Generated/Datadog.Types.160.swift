public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventPipelineVrlProcessor: Hashable, Sendable, JSON.Coded {
        public var script: String
        public let type: Datadog.EventPipelineVrlProcessor.TypeValue
        public var isEnabled: Bool?
        public var name: String?

        public init(script: String, isEnabled: Bool? = nil, name: String? = nil) {
            self.script = script
            self.isEnabled = isEnabled
            self.name = name
            self.type = .vrlProcessor
        }

        private init(script: String, type: Datadog.EventPipelineVrlProcessor.TypeValue, isEnabled: Bool?, name: String?) {
            self.script = script
            self.type = type
            self.isEnabled = isEnabled
            self.name = name
        }
    }
}

extension Datadog.EventPipelineVrlProcessor.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.EventPipelineVrlProcessor {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vrlProcessor = "vrl-processor"
    }
}
