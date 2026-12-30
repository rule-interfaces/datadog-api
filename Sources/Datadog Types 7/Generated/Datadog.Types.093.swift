public import Coder
public import Datadog_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceNowAssignmentGroupAttributes: Hashable, Sendable, JSON.Coded {
        public var assignmentGroupName: String
        public var assignmentGroupSysId: String
        public var instanceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(assignmentGroupName: String, assignmentGroupSysId: String, instanceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.assignmentGroupName = assignmentGroupName
            self.assignmentGroupSysId = assignmentGroupSysId
            self.instanceId = instanceId
        }
    }
}
