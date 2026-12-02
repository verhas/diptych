import Foundation

/// A file in a cloud folder (Dropbox, iCloud Drive, OneDrive, any File
/// Provider) whose bytes are not on this Mac yet. Reading it makes the
/// provider fetch it first, and the read waits for the fetch: on the main
/// thread that is a spinning wheel for as long as the network takes, and for
/// ever when the provider cannot reach its server. What only looks at a file
/// -- a menu, a column, a filter, a preview's own report -- asks this first
/// and leaves such a file alone; what the user asked to open fetches it.
nonisolated enum Placeholder {
    /// Whether the file's contents are still in the cloud. Through a link, of
    /// what it points at; false for a file that is not there at all.
    static func isDataless(_ url: URL) -> Bool {
        var status = stat()
        guard stat(url.path, &status) == 0 else { return false }
        return isDataless(status)
    }

    /// The same, from a `stat` already made.
    static func isDataless(_ status: stat) -> Bool {
        status.st_flags & UInt32(SF_DATALESS) != 0
    }
}
