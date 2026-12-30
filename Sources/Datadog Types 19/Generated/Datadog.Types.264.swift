public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TableResultV2DataAttributesFileMetadata: Hashable, Sendable, JSON.Coded {
        public var accessDetails: Datadog.TableResultV2DataAttributesFileMetadataOneOfAccessDetails?
        public var errorMessage: String?
        public var errorRowCount: Int64?
        public var errorType: Datadog.TableResultV2DataAttributesFileMetadata.ErrorType?
        public var syncEnabled: Bool?

        public init(
            accessDetails: Datadog.TableResultV2DataAttributesFileMetadataOneOfAccessDetails? = nil,
            errorMessage: String? = nil,
            errorRowCount: Int64? = nil,
            errorType: Datadog.TableResultV2DataAttributesFileMetadata.ErrorType? = nil,
            syncEnabled: Bool? = nil
        ) {
            self.accessDetails = accessDetails
            self.errorMessage = errorMessage
            self.errorRowCount = errorRowCount
            self.errorType = errorType
            self.syncEnabled = syncEnabled
        }
    }
}

extension Datadog.TableResultV2DataAttributesFileMetadata.ErrorType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TABLE_SCHEMA_ERROR": .tableSchemaError
            case "FILE_FORMAT_ERROR": .fileFormatError
            case "CONFIGURATION_ERROR": .configurationError
            case "QUOTA_EXCEEDED": .quotaExceeded
            case "CONFLICT_ERROR": .conflictError
            case "VALIDATION_ERROR": .validationError
            case "STATE_ERROR": .stateError
            case "OPERATION_ERROR": .operationError
            case "SYSTEM_ERROR": .systemError
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .tableSchemaError: "TABLE_SCHEMA_ERROR"
        case .fileFormatError: "FILE_FORMAT_ERROR"
        case .configurationError: "CONFIGURATION_ERROR"
        case .quotaExceeded: "QUOTA_EXCEEDED"
        case .conflictError: "CONFLICT_ERROR"
        case .validationError: "VALIDATION_ERROR"
        case .stateError: "STATE_ERROR"
        case .operationError: "OPERATION_ERROR"
        case .systemError: "SYSTEM_ERROR"
        case .other(let value): value
        }
    }
}

extension Datadog.TableResultV2DataAttributesFileMetadata {
    public enum ErrorType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tableSchemaError
        case fileFormatError
        case configurationError
        case quotaExceeded
        case conflictError
        case validationError
        case stateError
        case operationError
        case systemError
        case other(String)
    }
}
