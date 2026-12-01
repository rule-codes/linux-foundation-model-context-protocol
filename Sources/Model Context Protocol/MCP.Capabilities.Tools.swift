public import RFC_8259

extension MCP.Capabilities {
    public struct Tools: Sendable, Hashable {
        public var listChanged: Bool

        public init(listChanged: Bool = false) {
            self.listChanged = listChanged
        }
    }
}

extension MCP.Capabilities.Tools {
    public var value: IETF.RFC.`8259`.Value {
        .object(IETF.RFC.`8259`.Object([("listChanged", .bool(listChanged))]))
    }
}
