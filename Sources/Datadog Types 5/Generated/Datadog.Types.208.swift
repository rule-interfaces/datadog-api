public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineSumoLogicSource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.ObservabilityPipelineSumoLogicSource.TypeValue
        public var addressKey: String?

        public init(id: String, addressKey: String? = nil) {
            self.id = id
            self.addressKey = addressKey
            self.type = .sumoLogic
        }

        private init(id: String, type: Datadog.ObservabilityPipelineSumoLogicSource.TypeValue, addressKey: String?) {
            self.id = id
            self.type = type
            self.addressKey = addressKey
        }
    }
}

extension Datadog.ObservabilityPipelineSumoLogicSource.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineSumoLogicSource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sumoLogic = "sumo_logic"
    }
}
