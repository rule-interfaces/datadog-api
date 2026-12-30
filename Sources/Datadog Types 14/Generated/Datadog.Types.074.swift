public import Coder
public import Datadog_Types_1
public import Datadog_Types_7
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceNowAssignmentGroupData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ServiceNowAssignmentGroupAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.ServiceNowAssignmentGroupData.TypeValue

        public init(attributes: Datadog.ServiceNowAssignmentGroupAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .assignmentGroups
        }

        private init(attributes: Datadog.ServiceNowAssignmentGroupAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.ServiceNowAssignmentGroupData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.ServiceNowAssignmentGroupData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ServiceNowAssignmentGroupData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case assignmentGroups = "assignment_groups"
    }
}
