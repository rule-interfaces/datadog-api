public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetDeploymentOperation: Hashable, Sendable, JSON.Coded {
        public var fileOp: Datadog.FleetDeploymentOperation.FileOp
        public var filePath: String
        public var patch: JSON?

        public init(fileOp: Datadog.FleetDeploymentOperation.FileOp, filePath: String, patch: JSON? = nil) {
            self.fileOp = fileOp
            self.filePath = filePath
            self.patch = patch
        }
    }
}

extension Datadog.FleetDeploymentOperation.FileOp {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "merge-patch": .mergePatch
            case "delete": .delete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mergePatch: "merge-patch"
        case .delete: "delete"
        case .other(let value): value
        }
    }
}

extension Datadog.FleetDeploymentOperation {
    public enum FileOp: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mergePatch
        case delete
        case other(String)
    }
}
