"""Export the active document's selected objects to Alembic.

DRAFT, untested on JA's machine. Run from C4D's Script Manager on a COPY of a
scene first. Pattern from Maxon's developer forum (post 72008) and the
ABCEXPORT_* settings in Maxon's help.
"""
import c4d


def export_abc(doc, path, start=None, end=None, subframes=1, selection_only=True):
    fps = doc.GetFps()
    start = doc.GetMinTime().GetFrame(fps) if start is None else start
    end = doc.GetMaxTime().GetFrame(fps) if end is None else end

    plug = c4d.plugins.FindPlugin(c4d.FORMAT_ABCEXPORT, c4d.PLUGINTYPE_SCENESAVER)
    if plug is None:
        raise RuntimeError("Alembic exporter not found")
    data = {}
    if not plug.Message(c4d.MSG_RETRIEVEPRIVATEDATA, data) or "imexporter" not in data:
        raise RuntimeError("Could not read Alembic export settings")
    s = data["imexporter"]

    # Some versions ignore a setting unless it is toggled first (forum-reported).
    s[c4d.ABCEXPORT_SELECTION_ONLY] = not selection_only
    s[c4d.ABCEXPORT_SELECTION_ONLY] = selection_only
    s[c4d.ABCEXPORT_FRAME_START] = start
    s[c4d.ABCEXPORT_FRAME_END] = end
    s[c4d.ABCEXPORT_FRAME_STEP] = 1
    s[c4d.ABCEXPORT_SUBFRAMES] = subframes

    if not c4d.documents.SaveDocument(doc, path, c4d.SAVEDOCUMENTFLAGS_DONTADDTORECENTLIST,
                                      c4d.FORMAT_ABCEXPORT):
        raise RuntimeError("Alembic export failed: " + path)
    return path


def main():
    doc = c4d.documents.GetActiveDocument()
    path = c4d.storage.LoadDialog(title="Export Alembic", flags=c4d.FILESELECT_SAVE,
                                  force_suffix="abc")
    if path:
        print("Exported:", export_abc(doc, path))


if __name__ == "__main__":
    main()
