public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventPipelineServiceRemapper: Hashable, Sendable, JSON.Coded {
        public var sources: [String]
        public let type: Datadog.EventPipelineServiceRemapper.TypeValue
        public var isEnabled: Bool?
        public var name: String?

        public init(sources: [String], isEnabled: Bool? = nil, name: String? = nil) {
            self.sources = sources
            self.isEnabled = isEnabled
            self.name = name
            self.type = .serviceRemapper
        }

        private init(sources: [String], type: Datadog.EventPipelineServiceRemapper.TypeValue, isEnabled: Bool?, name: String?) {
            self.sources = sources
            self.type = type
            self.isEnabled = isEnabled
            self.name = name
        }
    }
}

extension Datadog.EventPipelineServiceRemapper.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.EventPipelineServiceRemapper {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case serviceRemapper = "service-remapper"
    }
}
