pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Pdf
import qs.Commons

// Renders a local PDF file directly as pages without converting it to text.
// Supports single-page card view and two-page fullscreen spread.
Item {
  id: pdfReader

  required property Theme theme
  property string source: ""
  property string bookTitle: ""
  property int currentPage: 0
  property int columns: 1
  property bool wheelEnabled: true

  readonly property int pageCount: doc.pageCount
  readonly property bool ready: doc.status === PdfDocument.Ready && doc.pageCount > 0

  signal pageChanged(int page, int total)

  PdfDocument {
    id: doc
    source: pdfReader.source ? ("file://" + pdfReader.source) : ""
    onStatusChanged: {
      if (status === PdfDocument.Ready && pageCount > 0) {
        if (pdfReader.currentPage >= pageCount) pdfReader.currentPage = 0;
        pdfReader.pageChanged(pdfReader.currentPage, pageCount);
      }
    }
  }

  function nextPage() {
    if (!ready) return false;
    var step = columns === 2 ? 2 : 1;
    if (currentPage + step < pageCount) {
      currentPage += step;
      pageChanged(currentPage, pageCount);
      return true;
    }
    return false;
  }

  function prevPage() {
    if (!ready) return false;
    var step = columns === 2 ? 2 : 1;
    if (currentPage - step >= 0) {
      currentPage -= step;
      pageChanged(currentPage, pageCount);
      return true;
    } else if (currentPage > 0) {
      currentPage = 0;
      pageChanged(currentPage, pageCount);
      return true;
    }
    return false;
  }

  Row {
    anchors.centerIn: parent
    spacing: Style.space(24)
    visible: pdfReader.ready

    Rectangle {
      width: pdfReader.columns === 2
        ? Math.min(Math.floor((pdfReader.width - Style.space(72)) / 2), Math.floor(height * 0.75))
        : Math.min(pdfReader.width - Style.space(48), Math.floor(height * 0.78))
      height: pdfReader.height - Style.space(24)
      color: "#ffffff"
      border.width: pdfReader.theme.hairline
      border.color: pdfReader.theme.rule
      radius: pdfReader.theme.smallRadius
      clip: true

      PdfPageImage {
        anchors.fill: parent
        anchors.margins: Style.space(4)
        document: doc
        currentFrame: pdfReader.currentPage
        fillMode: Image.PreserveAspectFit
        asynchronous: true
        sourceSize.width: Math.max(1, Math.round(width * 2))
        sourceSize.height: Math.max(1, Math.round(height * 2))
      }
    }

    Rectangle {
      visible: pdfReader.columns === 2 && (pdfReader.currentPage + 1 < pdfReader.pageCount)
      width: Math.min(Math.floor((pdfReader.width - Style.space(72)) / 2), Math.floor(height * 0.75))
      height: pdfReader.height - Style.space(24)
      color: "#ffffff"
      border.width: pdfReader.theme.hairline
      border.color: pdfReader.theme.rule
      radius: pdfReader.theme.smallRadius
      clip: true

      PdfPageImage {
        anchors.fill: parent
        anchors.margins: Style.space(4)
        document: doc
        currentFrame: pdfReader.currentPage + 1
        fillMode: Image.PreserveAspectFit
        asynchronous: true
        sourceSize.width: Math.max(1, Math.round(width * 2))
        sourceSize.height: Math.max(1, Math.round(height * 2))
      }
    }
  }

  Text {
    visible: !pdfReader.ready
    anchors.centerIn: parent
    text: doc.status === PdfDocument.Error ? "Could not open PDF" : "Loading PDF…"
    color: pdfReader.theme.muted
    font.family: pdfReader.theme.serif
    font.italic: true
    font.pixelSize: Style.font.heading
  }

  MouseArea {
    anchors.fill: parent
    acceptedButtons: Qt.LeftButton
    onClicked: function(mouse) {
      if (mouse.x < width * 0.3) pdfReader.prevPage();
      else if (mouse.x > width * 0.7) pdfReader.nextPage();
    }
    onWheel: function(wheel) {
      if (!pdfReader.wheelEnabled) return;
      if (wheel.angleDelta.y < 0) pdfReader.nextPage();
      else if (wheel.angleDelta.y > 0) pdfReader.prevPage();
    }
  }
}
