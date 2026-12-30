public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateDataDeletionRequestBodyData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CreateDataDeletionRequestBodyAttributes
        public let type: Datadog.CreateDataDeletionRequestBodyData.TypeValue

        public init(attributes: Datadog.CreateDataDeletionRequestBodyAttributes) {
            self.attributes = attributes
            self.type = .createDeletionReq
        }

        private init(attributes: Datadog.CreateDataDeletionRequestBodyAttributes, type: Datadog.CreateDataDeletionRequestBodyData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.CreateDataDeletionRequestBodyData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CreateDataDeletionRequestBodyData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case createDeletionReq = "create_deletion_req"
    }
}
