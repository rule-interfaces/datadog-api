public import Coder
public import Datadog_Types_1
public import Datadog_Types_15
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateOpenAPIResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.UpdateOpenAPIResponseAttributes?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(attributes: Datadog.UpdateOpenAPIResponseAttributes? = nil, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.attributes = attributes
            self.id = id
        }
    }
}
