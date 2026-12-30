public import Coder
public import Datadog_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceNowBusinessServiceAttributes: Hashable, Sendable, JSON.Coded {
        public var instanceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var serviceName: String
        public var serviceSysId: String

        public init(instanceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, serviceName: String, serviceSysId: String) {
            self.instanceId = instanceId
            self.serviceName = serviceName
            self.serviceSysId = serviceSysId
        }
    }
}
