public import Coder
import Coder_Macros
public import Datadog_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentRelationshipData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.DeploymentRelationshipData.TypeValue.deployment)
        public let type: Datadog.DeploymentRelationshipData.TypeValue
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.id = id
            self.type = .deployment
        }

        private init(type: Datadog.DeploymentRelationshipData.TypeValue, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?) {
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.DeploymentRelationshipData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DeploymentRelationshipData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deployment
    }
}
