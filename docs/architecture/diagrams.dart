// 設計の図。データを直したら、リポジトリの直下で次を実行して SVG を作り直す
//   dart run docs/architecture/diagrams.dart
import 'dart:io';

// ---------------------------------------------------------------------------
// 図のデータ
// ---------------------------------------------------------------------------

// dart format off
/// レイヤー図: 左から右へ呼ばれる順。domain はみんなが使う
const layers = GridDiagram(
  file: 'layers.svg',
  title:
      '利用者の操作が ui・usecases・ports の順に呼ばれ、adapters が ports を実装して外部につなぐ。'
      'fakes は外部の代わりに ports を実装する。domain はみんなが使う。',
  columns: 6,
  rows: 3,
  nodes: [
    Node('user',     '利用者',                            col: 0, row: 1,          kind: Kind.actor),
    Node('ui',       'ui',       sub: '画面',             col: 1, row: 1,          kind: Kind.inbound),
    Node('usecases', 'usecases', sub: '処理の流れ',       col: 2, row: 1,          kind: Kind.core),
    Node('ports',    'ports',    sub: '外への窓口',       col: 3, row: 1,          kind: Kind.port),
    Node('adapters', 'adapters', sub: '外部との接続',     col: 4, row: 1,          kind: Kind.adapter),
    Node('fakes',    'fakes',    sub: '外部の代わり',     col: 4, row: 0,          kind: Kind.fake),
    Node('external', '外部',                              col: 5, row: 1,          kind: Kind.cloud),
    Node('domain',   'domain',   sub: 'ビジネスロジック', col: 1, row: 2, span: 4, kind: Kind.domain),
  ],
  edges: [
    Edge('user',     'ui',       '操作'),
    Edge('ui',       'usecases', '呼ぶ'),
    Edge('usecases', 'ports',    '呼ぶ'),
    Edge('adapters', 'ports',    '実装'),
    Edge('fakes',    'ports',    '実装'),
    Edge('adapters', 'external', 'つなぐ'),
    Edge('ui',       'domain'),
    Edge('usecases', 'domain'),
    Edge('ports',    'domain'),
    Edge('adapters', 'domain'),
  ],
);

/// フレーバーごとの路線図: 列がフレーバー、線が通る段が使うモジュール
const flavors = RouteDiagram(
  file: 'flavors.svg',
  title:
      'フレーバーごとに 1 列で、上のフレーバーから下の外部接続まで、呼ばれる順に通るモジュールを縦の線で描いた図。'
      '白抜きの物は外部につながない。',
  head: Label('フレーバー', 'di.dart'),
  columns: [
    RouteColumn('dev', '仮の外部'),
    RouteColumn('stg', '検証環境'),
    RouteColumn('prd', '本番環境'),
  ],
  // Bar(名前, 種類, 最初の列, 最後の列)
  sections: [
    [
      RouteRow(Label('受付', 'ui'),                      [Bar('ui', Kind.inbound, 0, 2)]),
      RouteRow(Label('処理', 'usecases・domain・ports'), [Bar('usecases → ports', Kind.core, 0, 2)]),
    ],
    [
      RouteRow(Label('外部接続', 'adapters/<外部>'),     [Bar('platform', Kind.adapter, 0, 2)]),
      RouteRow(Label('', '白抜きは外部につながない'),    [Bar('fakes', Kind.fake, 0, 0), Bar('firebase', Kind.adapter, 1, 2)]),
      RouteRow(null,                                     [Bar('server', Kind.adapter, 1, 2)]),
    ],
  ],
  note: 'domain は全部から使われる。adapters と fakes は ports を実装し、di.dart が起動時に渡す',
);
// dart format on

void main() {
  final dir = File.fromUri(Platform.script).parent.path;
  for (final (file, svg) in [
    (layers.file, layers.render()),
    (flavors.file, flavors.render()),
  ]) {
    File('$dir/$file').writeAsStringSync(svg);
    stdout.writeln('wrote docs/architecture/$file');
  }
}

// ---------------------------------------------------------------------------
// 描き方
// ---------------------------------------------------------------------------

enum Kind { actor, cloud, inbound, core, port, adapter, fake, domain }

class Node {
  const Node(
    this.id,
    this.name, {
    this.sub,
    required this.col,
    required this.row,
    this.span = 1,
    required this.kind,
  });
  final String id;
  final String name;
  final String? sub;
  final int col;
  final int row;
  final int span;
  final Kind kind;
}

class Edge {
  const Edge(this.from, this.to, [this.label]);
  final String from;
  final String to;
  final String? label;
}

class GridDiagram {
  const GridDiagram({
    required this.file,
    required this.title,
    required this.columns,
    required this.rows,
    required this.nodes,
    required this.edges,
  });
  final String file;
  final String title;
  final int columns;
  final int rows;
  final List<Node> nodes;
  final List<Edge> edges;

  static const cellW = 160.0, cellH = 112.0, boxW = 112.0, boxH = 64.0;
  static const margin = 24.0;

  String render() {
    final w = margin * 2 + columns * cellW;
    final h = margin * 2 + rows * cellH - (cellH - boxH);
    final byId = {for (final n in nodes) n.id: n};
    final out = StringBuffer(_open(w, h, title));
    for (final e in edges) {
      out.write(_edge(byId[e.from]!, byId[e.to]!, e.label));
    }
    for (final n in nodes) {
      out.write(_node(n));
    }
    return '$out</svg>\n';
  }

  // 箱の左右上下 (actor と cloud は絵の幅だけ)
  double _cx(Node n) => margin + (n.col + n.span / 2) * cellW;
  double _cy(Node n) => margin + n.row * cellH + boxH / 2;
  double _halfW(Node n) => switch (n.kind) {
    Kind.actor || Kind.cloud => 30,
    _ => (boxW + (n.span - 1) * cellW) / 2,
  };

  String _node(Node n) {
    final x = _cx(n), y = _cy(n), hw = _halfW(n);
    final name = _esc(n.name);
    switch (n.kind) {
      case Kind.actor:
        return '<g fill="var(--actor)"><circle cx="$x" cy="${y - 14}" r="12"/>'
            '<path d="M${x - 22} ${y + 18}a22 18 0 0 1 44 0z"/></g>'
            '<text class="name" x="$x" y="${y + 40}" text-anchor="middle">$name</text>';
      case Kind.cloud:
        return '<g fill="var(--actor)"><circle cx="${x - 12}" cy="${y + 2}" r="13"/>'
            '<circle cx="${x + 6}" cy="${y - 6}" r="17"/><circle cx="${x + 20}" cy="${y + 4}" r="11"/>'
            '<rect x="${x - 25}" y="$y" width="56" height="15" rx="7"/></g>'
            '<text class="name" x="$x" y="${y + 40}" text-anchor="middle">$name</text>';
      default:
        final (fill, stroke, ink) = _paint(n.kind);
        final sub = n.sub == null
            ? ''
            : '<text class="sub" x="$x" y="${y + 18}" text-anchor="middle" fill="$ink">${_esc(n.sub!)}</text>';
        return '<rect x="${x - hw}" y="${y - boxH / 2}" width="${hw * 2}" height="$boxH" rx="10" fill="$fill"$stroke/>'
            '<text class="chip" x="$x" y="${y - 2}" text-anchor="middle" fill="$ink">$name</text>$sub';
    }
  }

  String _edge(Node a, Node b, String? label) {
    final ax = _cx(a), ay = _cy(a), bx = _cx(b), by = _cy(b);
    final text = label == null ? '' : _esc(label);
    // 下の段にまたがる箱へ: まっすぐ下ろす
    if (b.row > a.row && a.col >= b.col && a.col < b.col + b.span) {
      return _line([(ax, ay + boxH / 2), (ax, by - boxH / 2 - 3)], null, 0, 0);
    }
    // 同じ段: 向き合う辺どうしを結ぶ
    if (a.row == b.row) {
      final dir = bx > ax ? 1 : -1;
      final x1 = ax + dir * _halfW(a), x2 = bx - dir * (_halfW(b) + 3);
      return _line([(x1, ay), (x2, by)], text, (x1 + x2) / 2, ay - 9);
    }
    // ほかの段: 横に出て、相手の真上 (真下) で折れる
    final dir = bx > ax ? 1 : -1;
    final x1 = ax + dir * _halfW(a);
    final y2 = by + (by > ay ? -1 : 1) * (boxH / 2 + 3);
    return _line([(x1, ay), (bx, ay), (bx, y2)], text, (x1 + bx) / 2, ay - 9);
  }

  String _line(
    List<(double, double)> points,
    String? label,
    double lx,
    double ly,
  ) {
    final d = points.indexed
        .map((p) => '${p.$1 == 0 ? 'M' : 'L'}${p.$2.$1} ${p.$2.$2}')
        .join('');
    final text = (label == null || label.isEmpty)
        ? ''
        : '<text class="label" x="$lx" y="$ly" text-anchor="middle">$label</text>';
    return '<path d="$d" fill="none" stroke="var(--ink)" stroke-width="2" marker-end="url(#arrow)"/>$text';
  }
}

class Label {
  const Label(this.kind, this.name);
  final String kind;
  final String name;
}

class RouteColumn {
  const RouteColumn(this.name, this.sub);
  final String name;
  final String sub;
}

class Bar {
  const Bar(this.name, this.kind, this.from, this.to);
  final String name;
  final Kind kind;
  final int from;
  final int to;
}

class RouteRow {
  const RouteRow(this.label, this.bars);
  final Label? label;
  final List<Bar> bars;
}

class RouteDiagram {
  const RouteDiagram({
    required this.file,
    required this.title,
    required this.head,
    required this.columns,
    required this.sections,
    required this.note,
  });
  final String file;
  final String title;
  final Label head;
  final List<RouteColumn> columns;
  final List<List<RouteRow>> sections;
  final String note;

  static const left = 200.0,
      colW = 160.0,
      gap = 16.0,
      barH = 44.0,
      rowGap = 16.0;
  static const headH = 56.0, top = 16.0;

  String render() {
    final w = left + columns.length * colW + (columns.length - 1) * gap + 16;
    double colX(int i) => left + i * (colW + gap);
    final out = StringBuffer();
    final body = StringBuffer();
    var y = top + headH + 24;
    for (final section in sections) {
      body.write(_rule(y, w));
      y += 20;
      for (final row in section) {
        if (row.label != null) body.write(_label(row.label!, y + 14));
        for (final bar in row.bars) {
          final x1 = colX(bar.from), x2 = colX(bar.to) + colW;
          body.write(_bar(x1, x2, y, bar));
        }
        y += barH + rowGap;
      }
    }
    final lineEnd = y - rowGap + 24;
    body.write(_rule(lineEnd + 12, w));
    body.write(
      '<text class="note" x="16" y="${lineEnd + 38}">${_esc(note)}</text>',
    );
    final h = lineEnd + 56;
    out.write(_open(w, h, title));
    // 線は箱の下に
    for (var i = 0; i < columns.length; i++) {
      final x = colX(i) + colW / 2;
      out.write(
        '<line x1="$x" y1="${top + headH}" x2="$x" y2="$lineEnd" stroke="var(--route)" stroke-width="4"/>',
      );
    }
    out.write(_label(head, top + 22));
    for (var i = 0; i < columns.length; i++) {
      final c = columns[i], x = colX(i);
      out.write(
        '<rect x="$x" y="$top" width="$colW" height="$headH" rx="8" fill="var(--bundle)"/>'
        '<text class="chip" x="${x + colW / 2}" y="${top + 24}" text-anchor="middle" fill="#fff">${_esc(c.name)}</text>'
        '<text class="sub" x="${x + colW / 2}" y="${top + 44}" text-anchor="middle" fill="#fff">${_esc(c.sub)}</text>',
      );
    }
    out.write(body);
    return '$out</svg>\n';
  }

  String _rule(double y, double w) =>
      '<line x1="16" y1="$y" x2="${w - 16}" y2="$y" stroke="var(--rule)"/>';

  String _label(Label l, double y) =>
      '<text class="kind" x="16" y="$y">${_esc(l.kind)}</text>'
      '<text class="name-mono" x="16" y="${y + 18}">${_esc(l.name)}</text>';

  String _bar(double x1, double x2, double y, Bar bar) {
    final (fill, stroke, ink) = _paint(bar.kind);
    final inset = bar.kind == Kind.fake ? 2.0 : 0.0;
    return '<rect x="${x1 + inset}" y="${y + inset}" width="${x2 - x1 - inset * 2}" height="${barH - inset * 2}" rx="8" fill="$fill"$stroke/>'
        '<text class="chip" x="${(x1 + x2) / 2}" y="${y + barH / 2 + 5}" text-anchor="middle" fill="$ink">${_esc(bar.name)}</text>';
  }
}

/// 種類ごとの塗り・枠・文字の色
(String, String, String) _paint(Kind kind) => switch (kind) {
  Kind.inbound => ('var(--inbound)', '', '#fff'),
  Kind.core => ('var(--core)', '', '#fff'),
  Kind.port => (
    'var(--port)',
    ' stroke="var(--core)" stroke-width="2"',
    'var(--core-ink)',
  ),
  Kind.adapter => ('var(--adapter)', '', '#fff'),
  Kind.fake => (
    'var(--paper)',
    ' stroke="var(--adapter)" stroke-width="3"',
    'var(--fake-ink)',
  ),
  Kind.domain => ('var(--domain)', '', 'var(--domain-ink)'),
  Kind.actor || Kind.cloud => ('var(--actor)', '', 'var(--ink)'),
};

String _esc(String s) =>
    s.replaceAll('&', '&amp;').replaceAll('<', '&lt;').replaceAll('>', '&gt;');

String _open(double w, double h, String title) {
  final t = _esc(title);
  return '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 $w $h" width="$w" height="$h" role="img" aria-label="$t">'
      '<title>$t</title><style>$_css</style>'
      '<defs><marker id="arrow" viewBox="0 0 10 10" refX="9" refY="5" markerWidth="7" markerHeight="7" orient="auto">'
      '<path d="M0 0L10 5L0 10z" fill="var(--ink)"/></marker></defs>'
      '<rect width="100%" height="100%" fill="var(--paper)"/>';
}

const _css = r'''
:root {
  --paper: #ffffff; --ink: #263238; --muted: #607d8b; --rule: #cfd8dc; --route: #78909c;
  --actor: #b0bec5; --bundle: #455a64; --inbound: #1e88e5; --core: #e53935; --core-ink: #c62828;
  --port: #fdecea; --adapter: #43a047; --fake-ink: #2e7d32; --domain: #f4b400; --domain-ink: #3e2c00;
}
@media (prefers-color-scheme: dark) {
  :root {
    --paper: #121619; --ink: #e3e9ec; --muted: #9fb2bc; --rule: #37474f; --route: #9fb0b9;
    --actor: #546e7a; --bundle: #546e7a; --inbound: #1976d2; --core: #d32f2f; --core-ink: #ff8a80;
    --port: #3b1d1d; --adapter: #388e3c; --fake-ink: #81c784; --domain: #c99700; --domain-ink: #1f1600;
  }
}
text { font-family: system-ui, -apple-system, "Hiragino Sans", "Noto Sans JP", sans-serif; }
.chip { font-size: 16px; font-weight: 700; }
.sub { font-size: 12px; }
.name { font-size: 14px; font-weight: 700; fill: var(--ink); }
.label { font-size: 13px; fill: var(--ink); paint-order: stroke; stroke: var(--paper); stroke-width: 4px; }
.kind { font-size: 14px; font-weight: 700; fill: var(--ink); }
.name-mono { font-size: 12px; fill: var(--muted); font-family: ui-monospace, Menlo, monospace; }
.note { font-size: 12px; fill: var(--muted); }
''';
