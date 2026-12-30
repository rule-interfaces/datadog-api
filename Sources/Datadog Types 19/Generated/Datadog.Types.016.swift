public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateFeatureFlagData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.UpdateFeatureFlagAttributes
        public let type: Datadog.UpdateFeatureFlagData.TypeValue

        public init(attributes: Datadog.UpdateFeatureFlagAttributes) {
            self.attributes = attributes
            self.type = .featureFlags
        }

        private init(attributes: Datadog.UpdateFeatureFlagAttributes, type: Datadog.UpdateFeatureFlagData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.UpdateFeatureFlagData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.UpdateFeatureFlagData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case featureFlags = "feature-flags"
    }
}
