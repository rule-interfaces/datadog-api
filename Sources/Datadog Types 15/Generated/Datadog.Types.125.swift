public import Coder
public import Datadog_Types_1
public import Datadog_Types_8
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemporaryGrantRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.TemporaryGrantRequestAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.TemporaryGrantRequestData.TypeValue

        public init(attributes: Datadog.TemporaryGrantRequestAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .temporaryGrantRequests
        }

        private init(attributes: Datadog.TemporaryGrantRequestAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.TemporaryGrantRequestData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.TemporaryGrantRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TemporaryGrantRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case temporaryGrantRequests = "temporary_grant_requests"
    }
}
