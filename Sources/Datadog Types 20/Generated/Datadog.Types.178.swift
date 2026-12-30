public import Coder
public import Datadog_Types_1
public import Datadog_Types_17
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeatureFlagListItem: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.FeatureFlagListItemAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.FeatureFlagListItem.TypeValue

        public init(attributes: Datadog.FeatureFlagListItemAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .featureFlags
        }

        private init(attributes: Datadog.FeatureFlagListItemAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.FeatureFlagListItem.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.FeatureFlagListItem.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.FeatureFlagListItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case featureFlags = "feature-flags"
    }
}
