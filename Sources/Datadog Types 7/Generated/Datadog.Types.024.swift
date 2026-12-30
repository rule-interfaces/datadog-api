public import Coder
public import Datadog_Types_1
import Form_IETF_RFC_4122
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceNowTemplateCreateRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var handleName: String
        public var instanceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var servicenowTablename: String
        public var assignmentGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var businessServiceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var fieldsMapping: [String: String]?
        public var userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            handleName: String,
            instanceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            servicenowTablename: String,
            assignmentGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            businessServiceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            fieldsMapping: [String: String]? = nil,
            userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.handleName = handleName
            self.instanceId = instanceId
            self.servicenowTablename = servicenowTablename
            self.assignmentGroupId = assignmentGroupId
            self.businessServiceId = businessServiceId
            self.fieldsMapping = fieldsMapping
            self.userId = userId
        }
    }
}
