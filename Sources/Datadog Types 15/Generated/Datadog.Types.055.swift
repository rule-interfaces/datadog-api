public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemporaryGrantRequestCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.TemporaryGrantRequestCreateAttributes
        public let type: Datadog.TemporaryGrantRequestCreateData.TypeValue

        public init(attributes: Datadog.TemporaryGrantRequestCreateAttributes) {
            self.attributes = attributes
            self.type = .temporaryGrantRequests
        }

        private init(attributes: Datadog.TemporaryGrantRequestCreateAttributes, type: Datadog.TemporaryGrantRequestCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.TemporaryGrantRequestCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TemporaryGrantRequestCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case temporaryGrantRequests = "temporary_grant_requests"
    }
}
