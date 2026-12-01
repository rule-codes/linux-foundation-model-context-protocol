public import RFC_8259

extension MCP {
    public enum Content: Sendable, Hashable {
        case text(String)
    }
}

extension MCP.Content {
    public var value: IETF.RFC.`8259`.Value {
        switch self {
        case .text(let text): .object(IETF.RFC.`8259`.Object([("type", "text"), ("text", .string(text))]))
        }
    }
}
