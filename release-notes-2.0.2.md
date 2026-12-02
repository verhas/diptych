# Diptych 2.0.2

A file that is still in the cloud -- in Dropbox, iCloud Drive, OneDrive or any
other folder that keeps files online until they are opened -- no longer stops
Diptych when it is selected. Before, choosing such a file could leave the
spinning wheel up for as long as the download took, and for good when the
cloud service could not reach its server.

---

## Files still in the cloud

- Selecting a file whose contents are not on this Mac yet does not download
  it. The menus, the columns and the flat view's filters only look at the file
  and leave it where it is; opening, comparing or editing it still fetches it.
- **Space** hands such a file to Quick Look as it is: Quick Look downloads it
  and shows how far it has come. Diptych's own pages -- a database, coloured
  source, an archive's contents -- are shown once the file is here.
- A picture's or a video's facts -- when and where it was taken, its dimensions,
  its length -- are read once the file has been downloaded. Until then the columns
  show nothing for it, and a filter on them passes it over.
- **Right-click ▸ Video ▸ Edit Metadata** is offered for a video still in the
  cloud by its name, `.mov`, `.mp4` or `.m4v`, without downloading it first.
- **Format Details** still downloads the file: it was asked for.
- The records Diptych gives Spotlight do not download a cloud file to
  describe it.
