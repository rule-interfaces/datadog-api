public import Coder
public import Datadog_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceNowTicketCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var assignmentGroup: String?
        public var instanceName: String?
        public var templateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(assignmentGroup: String? = nil, instanceName: String? = nil, templateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.assignmentGroup = assignmentGroup
            self.instanceName = instanceName
            self.templateId = templateId
        }
    }
}
