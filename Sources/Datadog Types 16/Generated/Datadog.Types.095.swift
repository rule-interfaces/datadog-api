public import Coder
public import Datadog_Types_1
public import Datadog_Types_10
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateOpenAPIResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CreateOpenAPIResponseAttributes?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(attributes: Datadog.CreateOpenAPIResponseAttributes? = nil, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.attributes = attributes
            self.id = id
        }
    }
}
