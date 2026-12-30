public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineSampleProcessor: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var id: String
        public var include: String
        public var percentage: Double
        public let type: Datadog.ObservabilityPipelineSampleProcessor.TypeValue
        public var displayName: String?
        public var groupBy: [String]?

        public init(enabled: Bool, id: String, include: String, percentage: Double, displayName: String? = nil, groupBy: [String]? = nil) {
            self.enabled = enabled
            self.id = id
            self.include = include
            self.percentage = percentage
            self.displayName = displayName
            self.groupBy = groupBy
            self.type = .sample
        }

        private init(enabled: Bool, id: String, include: String, percentage: Double, type: Datadog.ObservabilityPipelineSampleProcessor.TypeValue, displayName: String?, groupBy: [String]?) {
            self.enabled = enabled
            self.id = id
            self.include = include
            self.percentage = percentage
            self.type = type
            self.displayName = displayName
            self.groupBy = groupBy
        }
    }
}

extension Datadog.ObservabilityPipelineSampleProcessor.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineSampleProcessor {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sample
    }
}
