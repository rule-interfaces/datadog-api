public import Coder
public import Datadog_Types_1
public import Datadog_Types_17
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeatureFlagApprovalRequired: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.FeatureFlagApprovalRequiredAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.FeatureFlagApprovalRequired.TypeValue

        public init(attributes: Datadog.FeatureFlagApprovalRequiredAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .approvalRequired
        }

        private init(attributes: Datadog.FeatureFlagApprovalRequiredAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.FeatureFlagApprovalRequired.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.FeatureFlagApprovalRequired.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.FeatureFlagApprovalRequired {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case approvalRequired = "approval-required"
    }
}
