public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateFeatureFlagData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CreateFeatureFlagAttributes
        public let type: Datadog.CreateFeatureFlagData.TypeValue

        public init(attributes: Datadog.CreateFeatureFlagAttributes) {
            self.attributes = attributes
            self.type = .featureFlags
        }

        private init(attributes: Datadog.CreateFeatureFlagAttributes, type: Datadog.CreateFeatureFlagData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.CreateFeatureFlagData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CreateFeatureFlagData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case featureFlags = "feature-flags"
    }
}
