public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateFeatureFlagApprovalsData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.UpdateFeatureFlagApprovalsAttributes
        public let type: Datadog.UpdateFeatureFlagApprovalsData.TypeValue

        public init(attributes: Datadog.UpdateFeatureFlagApprovalsAttributes) {
            self.attributes = attributes
            self.type = .featureFlagApprovals
        }

        private init(attributes: Datadog.UpdateFeatureFlagApprovalsAttributes, type: Datadog.UpdateFeatureFlagApprovalsData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.UpdateFeatureFlagApprovalsData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.UpdateFeatureFlagApprovalsData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case featureFlagApprovals = "feature-flag-approvals"
    }
}
