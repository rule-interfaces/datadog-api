public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsOwnershipMappingBatchOperation: Hashable, Sendable, JSON.Coded {
        public var op: Datadog.TeamsOwnershipMappingBatchOperation.Op
        public var data: Datadog.TeamsOwnershipMappingBatchOperationData?
        public var ref: Datadog.TeamsOwnershipMappingBatchOperationRef?

        public init(op: Datadog.TeamsOwnershipMappingBatchOperation.Op, data: Datadog.TeamsOwnershipMappingBatchOperationData? = nil, ref: Datadog.TeamsOwnershipMappingBatchOperationRef? = nil) {
            self.op = op
            self.data = data
            self.ref = ref
        }
    }
}

extension Datadog.TeamsOwnershipMappingBatchOperation.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "add": .add
            case "remove": .remove
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .add: "add"
        case .remove: "remove"
        case .other(let value): value
        }
    }
}

extension Datadog.TeamsOwnershipMappingBatchOperation {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case add
        case remove
        case other(String)
    }
}
