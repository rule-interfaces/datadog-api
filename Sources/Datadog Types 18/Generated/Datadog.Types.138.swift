public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OwnershipHistoryData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.OwnershipHistoryAttributes
        public var id: String
        public let type: Datadog.OwnershipHistoryData.TypeValue

        public init(attributes: Datadog.OwnershipHistoryAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .ownershipHistory
        }

        private init(attributes: Datadog.OwnershipHistoryAttributes, id: String, type: Datadog.OwnershipHistoryData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.OwnershipHistoryData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OwnershipHistoryData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ownershipHistory = "ownership_history"
    }
}
