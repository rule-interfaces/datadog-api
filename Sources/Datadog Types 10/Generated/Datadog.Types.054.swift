public import Coder
public import Datadog_Types_1
public import Datadog_Types_2
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateOnCallPageCommentRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CreateOnCallPageCommentRequestAttributes
        public let type: Datadog.CreateOnCallPageCommentRequestData.TypeValue
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(attributes: Datadog.CreateOnCallPageCommentRequestAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .comments
        }

        private init(attributes: Datadog.CreateOnCallPageCommentRequestAttributes, type: Datadog.CreateOnCallPageCommentRequestData.TypeValue, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?) {
            self.attributes = attributes
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.CreateOnCallPageCommentRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CreateOnCallPageCommentRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case comments
    }
}
