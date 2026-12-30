public import Coder
import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_2
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Deployment: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.Deployment.TypeValue.deployment)
        public let type: Datadog.Deployment.TypeValue
        public var attributes: Datadog.DeploymentAttributes?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var meta: Datadog.DeploymentMetadata?

        public init(attributes: Datadog.DeploymentAttributes? = nil, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, meta: Datadog.DeploymentMetadata? = nil) {
            self.attributes = attributes
            self.id = id
            self.meta = meta
            self.type = .deployment
        }

        private init(type: Datadog.Deployment.TypeValue, attributes: Datadog.DeploymentAttributes?, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?, meta: Datadog.DeploymentMetadata?) {
            self.type = type
            self.attributes = attributes
            self.id = id
            self.meta = meta
        }
    }
}

extension Datadog.Deployment.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.Deployment {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deployment
    }
}
