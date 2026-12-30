public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SensitiveDataScannerTextReplacement: Hashable, Sendable, JSON.Coded {
        public var numberOfChars: Int64?
        public var replacementString: String?
        public var shouldSaveMatch: Bool?
        public var type: Datadog.SensitiveDataScannerTextReplacement.TypeValue?

        public init(numberOfChars: Int64? = nil, replacementString: String? = nil, shouldSaveMatch: Bool? = nil, type: Datadog.SensitiveDataScannerTextReplacement.TypeValue? = nil) {
            self.numberOfChars = numberOfChars
            self.replacementString = replacementString
            self.shouldSaveMatch = shouldSaveMatch
            self.type = type
        }
    }
}

extension Datadog.SensitiveDataScannerTextReplacement.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "hash": .hash
            case "replacement_string": .replacementString
            case "partial_replacement_from_beginning": .partialReplacementFromBeginning
            case "partial_replacement_from_end": .partialReplacementFromEnd
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .hash: "hash"
        case .replacementString: "replacement_string"
        case .partialReplacementFromBeginning: "partial_replacement_from_beginning"
        case .partialReplacementFromEnd: "partial_replacement_from_end"
        case .other(let value): value
        }
    }
}

extension Datadog.SensitiveDataScannerTextReplacement {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case hash
        case replacementString
        case partialReplacementFromBeginning
        case partialReplacementFromEnd
        case other(String)
    }
}
