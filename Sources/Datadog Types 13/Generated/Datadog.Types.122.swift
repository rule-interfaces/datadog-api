public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RelationAttributes: Hashable, Sendable, JSON.Coded {
        public var from: Datadog.RelationEntity?
        public var to: Datadog.RelationEntity?
        public var type: Datadog.RelationAttributes.TypeValue?

        public init(from: Datadog.RelationEntity? = nil, to: Datadog.RelationEntity? = nil, type: Datadog.RelationAttributes.TypeValue? = nil) {
            self.from = from
            self.to = to
            self.type = type
        }
    }
}

extension Datadog.RelationAttributes.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RelationTypeOwns": .relationTypeOwns
            case "RelationTypeOwnedBy": .relationTypeOwnedBy
            case "RelationTypeDependsOn": .relationTypeDependsOn
            case "RelationTypeDependencyOf": .relationTypeDependencyOf
            case "RelationTypePartsOf": .relationTypePartsOf
            case "RelationTypeHasPart": .relationTypeHasPart
            case "RelationTypeOtherOwns": .relationTypeOtherOwns
            case "RelationTypeOtherOwnedBy": .relationTypeOtherOwnedBy
            case "RelationTypeImplementedBy": .relationTypeImplementedBy
            case "RelationTypeImplements": .relationTypeImplements
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .relationTypeOwns: "RelationTypeOwns"
        case .relationTypeOwnedBy: "RelationTypeOwnedBy"
        case .relationTypeDependsOn: "RelationTypeDependsOn"
        case .relationTypeDependencyOf: "RelationTypeDependencyOf"
        case .relationTypePartsOf: "RelationTypePartsOf"
        case .relationTypeHasPart: "RelationTypeHasPart"
        case .relationTypeOtherOwns: "RelationTypeOtherOwns"
        case .relationTypeOtherOwnedBy: "RelationTypeOtherOwnedBy"
        case .relationTypeImplementedBy: "RelationTypeImplementedBy"
        case .relationTypeImplements: "RelationTypeImplements"
        case .other(let value): value
        }
    }
}

extension Datadog.RelationAttributes {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case relationTypeOwns
        case relationTypeOwnedBy
        case relationTypeDependsOn
        case relationTypeDependencyOf
        case relationTypePartsOf
        case relationTypeHasPart
        case relationTypeOtherOwns
        case relationTypeOtherOwnedBy
        case relationTypeImplementedBy
        case relationTypeImplements
        case other(String)
    }
}
