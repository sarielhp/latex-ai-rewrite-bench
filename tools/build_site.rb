#!/usr/bin/env ruby
# frozen_string_literal: true

require "cgi"
require "fileutils"
require "json"

REPO_ROOT  = File.expand_path("..", __dir__)
DOCS_DIR   = File.join(REPO_ROOT, "docs")
SITE_URL   = "https://sarielhp.github.io/latex-ai-rewrite-bench"
GH_REPO    = "https://github.com/sarielhp/latex-ai-rewrite-bench"
PREV_SITE  = "https://sarielhp.github.io/latex-proof-edit-bench/"
ARXIV_URL  = "https://arxiv.org/abs/0711.3030"
PAMS_DOI   = "https://doi.org/10.1090/S0002-9939-10-10254-8"

SCORES_DATA = JSON.parse(File.read(File.join(REPO_ROOT, "data/scores.json")))

NAV_ITEMS = [
  ["index.html",       "Overview"],
  ["rankings.html",    "Rankings"],
  ["manuscripts.html", "PDFs & LaTeX"],
  ["errata.html",      "Errata Audit"],
  ["lessons.html",     "Lessons"],
  ["workflow.html",    "Prompt & Workflow"],
  ["reviews.html",     "Blind Reviews"]
].freeze

def h(str)
  CGI.escapeHTML(str.to_s)
end

def verify_scores_data!
  criteria = SCORES_DATA.fetch("criteria")
  expected_means = {
    "round1" => { "fable" => 9.07, "astra" => 8.57, "neon" => 8.40, "shelah" => 5.23 },
    "round2" => { "opus" => 8.90, "astra" => 8.60, "fable" => 8.60, "carbon" => 8.40, "neon" => 7.80, "shelah" => 5.53 },
    "round3" => { "astra-by-opus" => 9.13, "astra-by-neon" => 8.60, "astra" => 7.70 },
    "round4" => { "astra-by-astra" => 9.10, "astra-by-opus" => 8.80, "astra-by-neon" => 8.00, "astra" => 7.10 }
  }
  SCORES_DATA.fetch("rounds").each do |round|
    rid = round.fetch("id")
    round.fetch("manuscripts").each do |ms|
      vals = ms.fetch("scores").values.flat_map { |sc| criteria.map { |c| sc.fetch(c) } }
      mean = (vals.sum / vals.size.to_f).round(2)
      exp  = expected_means.fetch(rid).fetch(ms.fetch("id"))
      raise "Score mismatch #{rid}/#{ms['id']}: got #{mean}, expected #{exp}" unless (mean - exp).abs < 1e-6
    end
  end
end

def render_tradeoff_svg
  r2 = SCORES_DATA.fetch("rounds").find { |r| r["id"] == "round2" }
  r4 = SCORES_DATA.fetch("rounds").find { |r| r["id"] == "round4" }

  # Panel 1 (left): Round 2 3-Judge Mean — Readability (4..10) vs Math Depth (7..10.2)
  p1_x = ->(v) { 68.0 + ((v - 4.0) / 6.0) * 370.0 }
  p1_y = ->(v) { 268.0 - ((v - 7.0) / 3.2) * 204.0 }

  p1_offsets = {
    "shelah" => [10, 4, "start"],
    "astra"  => [-10, 4, "end"],
    "carbon" => [-10, 4, "end"],
    "neon"   => [-10, 14, "end"],
    "opus"   => [10, -4, "start"],
    "fable"  => [-10, -8, "end"]
  }

  p1_grid = [4, 6, 8, 10].map do |xv|
    x = p1_x.call(xv).round(1)
    %(<line x1="#{x}" y1="64" x2="#{x}" y2="268" stroke="#26373b" stroke-width="1"/>) +
      %(<text x="#{x}" y="286" text-anchor="middle" fill="#a6b7b8" font-size="11">#{xv}</text>)
  end.join("\n    ")

  p1_ygrid = [7, 8, 9, 10].map do |yv|
    y = p1_y.call(yv).round(1)
    %(<line x1="68" y1="#{y}" x2="438" y2="#{y}" stroke="#26373b" stroke-width="1"/>) +
      %(<text x="58" y="#{(y + 4).round(1)}" text-anchor="end" fill="#a6b7b8" font-size="11">#{yv}</text>)
  end.join("\n    ")

  p1_pts = r2.fetch("manuscripts").map do |ms|
    read_m  = ms["scores"].values.sum { |s| s["readability"] } / 3.0
    depth_m = ms["scores"].values.sum { |s| s["depth"] } / 3.0
    cx = p1_x.call(read_m).round(1)
    cy = p1_y.call(depth_m).round(1)
    dx, dy, anchor = p1_offsets.fetch(ms["id"])
    fill = case ms["id"]
           when "opus" then "#7ce0ca"
           when "astra" then "#ffbc8a"
           when "shelah" then "#7f9294"
           else "#d7e3e2"
           end
    label = "#{ms['label']} (#{ms['pages']}p)"
    <<~SVG.chomp
      <circle cx="#{cx}" cy="#{cy}" r="#{ms['id'] == 'opus' || ms['id'] == 'astra' ? 6 : 4.8}" fill="#{fill}" stroke="#101618" stroke-width="1.5"/>
      <text x="#{(cx + dx).round(1)}" y="#{(cy + dy).round(1)}" text-anchor="#{anchor}" fill="#{fill}" font-size="11.5" font-weight="#{ms['id'] == 'opus' || ms['id'] == 'astra' ? '700' : '500'}">#{h(label)}</text>
    SVG
  end.join("\n    ")

  # Panel 2 (right): Round 4 Neon Control — Readability (6..10) vs Rigor = Mean(Correctness, Depth) (7.5..10.0)
  p2_x = ->(v) { 548.0 + ((v - 6.0) / 4.0) * 370.0 }
  p2_y = ->(v) { 268.0 - ((v - 7.5) / 2.5) * 204.0 }

  p2_grid = [6, 7, 8, 9, 10].map do |xv|
    x = p2_x.call(xv).round(1)
    %(<line x1="#{x}" y1="64" x2="#{x}" y2="268" stroke="#26373b" stroke-width="1"/>) +
      %(<text x="#{x}" y="286" text-anchor="middle" fill="#a6b7b8" font-size="11">#{xv}</text>)
  end.join("\n    ")

  p2_ygrid = [7.5, 8.0, 8.5, 9.0, 9.5, 10.0].map do |yv|
    y = p2_y.call(yv).round(1)
    %(<line x1="548" y1="#{y}" x2="918" y2="#{y}" stroke="#26373b" stroke-width="1"/>) +
      %(<text x="538" y="#{(y + 4).round(1)}" text-anchor="end" fill="#a6b7b8" font-size="11">#{format('%.1f', yv)}</text>)
  end.join("\n    ")

  r4_coords = r4.fetch("manuscripts").each_with_object({}) do |ms, acc|
    sc = ms["scores"]["Neon"]
    rigor = (sc["correctness"] + sc["depth"]) / 2.0
    acc[ms["id"]] = [p2_x.call(sc["readability"]).round(1), p2_y.call(rigor).round(1), ms]
  end

  ox, oy, = r4_coords.fetch("astra")
  p2_arrows = %w[astra-by-astra astra-by-opus astra-by-neon].map do |tid|
    tx, ty, = r4_coords.fetch(tid)
    color = tid == "astra-by-astra" ? "#7ce0ca" : (tid == "astra-by-opus" ? "#ffbc8a" : "#89a3a6")
    %(<line x1="#{ox}" y1="#{oy}" x2="#{tx}" y2="#{ty}" stroke="#{color}" stroke-width="#{tid == 'astra-by-astra' ? 2.2 : 1.6}" stroke-dasharray="5,4" opacity="0.85"/>)
  end.join("\n    ")

  p2_offsets = {
    "astra"          => [10, 18, "start"],
    "astra-by-neon"  => [0, 20, "middle"],
    "astra-by-opus"  => [-10, -10, "end"],
    "astra-by-astra" => [-12, -10, "end"]
  }

  p2_pts = r4_coords.map do |id, (cx, cy, ms)|
    dx, dy, anchor = p2_offsets.fetch(id)
    fill = case id
           when "astra-by-astra" then "#7ce0ca"
           when "astra-by-opus"  then "#ffbc8a"
           when "astra"          then "#9ab0b2"
           else "#d7e3e2"
           end
    ring = id == "astra-by-astra" ? %(<circle cx="#{cx}" cy="#{cy}" r="11" fill="none" stroke="#7ce0ca" stroke-width="1.5" opacity="0.6"/>) : ""
    label = "#{ms['label']} (#{ms['pages']}p)"
    <<~SVG.chomp
      #{ring}
      <circle cx="#{cx}" cy="#{cy}" r="#{id == 'astra-by-astra' ? 6.5 : 5.2}" fill="#{fill}" stroke="#101618" stroke-width="1.5"/>
      <text x="#{(cx + dx).round(1)}" y="#{(cy + dy).round(1)}" text-anchor="#{anchor}" fill="#{fill}" font-size="11.5" font-weight="#{id == 'astra-by-astra' || id == 'astra-by-opus' ? '700' : '500'}">#{h(label)}</text>
    SVG
  end.join("\n    ")

  <<~HTML
    <div class="chart-box">
      <svg viewBox="0 0 960 326" role="img" aria-label="Readability versus Mathematical Depth and Rigor across Stage 1 and Stage 2">
        <rect x="0" y="0" width="960" height="326" fill="#192225" rx="4"/>
        <!-- Left Panel -->
        <text x="253" y="28" text-anchor="middle" fill="#f9f6ec" font-family="Spectral, Georgia, serif" font-size="14.5" font-weight="600">Stage 1: Readability vs. Depth (Round 2, 3-Judge Mean)</text>
        <text x="253" y="47" text-anchor="middle" fill="#a6b7b8" font-size="11.5">Depth hurts readability in a single pass (Astra 9.83 depth, 7.50 read.)</text>
        #{p1_grid}
        #{p1_ygrid}
        <rect x="68" y="64" width="370" height="204" fill="none" stroke="#36474b" stroke-width="1.2"/>
        #{p1_pts}
        <text x="253" y="312" text-anchor="middle" fill="#a6b7b8" font-size="12">Readability (0&ndash;10)</text>
        <text x="22" y="166" text-anchor="middle" fill="#a6b7b8" font-size="12" transform="rotate(-90 22 166)">Math Depth (0&ndash;10)</text>

        <!-- Right Panel -->
        <text x="733" y="28" text-anchor="middle" fill="#f9f6ec" font-family="Spectral, Georgia, serif" font-size="14.5" font-weight="600">Stage 2 Control: Breaking the Trade-off (Round 4, Neon)</text>
        <text x="733" y="47" text-anchor="middle" fill="#a6b7b8" font-size="11.5">Second-pass rewriting jumps +2.0 to +3.0 in readability without losing rigor</text>
        #{p2_grid}
        #{p2_ygrid}
        <rect x="548" y="64" width="370" height="204" fill="none" stroke="#36474b" stroke-width="1.2"/>
        #{p2_arrows}
        #{p2_pts}
        <text x="733" y="312" text-anchor="middle" fill="#a6b7b8" font-size="12">Readability (0&ndash;10)</text>
        <text x="500" y="166" text-anchor="middle" fill="#a6b7b8" font-size="12" transform="rotate(-90 500 166)">Mean(Correctness, Depth)</text>
      </svg>
      <p class="chart-caption">Plotted directly from <a href="#{GH_REPO}/blob/main/data/scores.json"><code>data/scores.json</code></a>. Each panel uses a single blind rubric (left: Round&nbsp;2 3-judge panel; right: Round&nbsp;4 4-way Neon control) with no cross-round score mixing.</p>
    </div>
  HTML
end

def page_shell(filename, title, description, body_html)
  nav_links = NAV_ITEMS.map do |href, label|
    current = (href == filename) ? ' aria-current="page"' : ""
    %(<a href="#{href}"#{current}>#{h(label)}</a>)
  end
  nav_links << %(<a href="#{GH_REPO}">GitHub &#8599;</a>)
  canonical = filename == "index.html" ? "#{SITE_URL}/" : "#{SITE_URL}/#{filename}"

  <<~HTML
    <!doctype html>
    <html lang="en">
    <head>
      <meta charset="utf-8">
      <meta name="viewport" content="width=device-width,initial-scale=1">
      <title>#{h(title)} &middot; LaTeX AI Rewrite Benchmark</title>
      <meta name="description" content="#{h(description)}">
      <meta property="og:title" content="#{h(title)} · LaTeX AI Rewrite Benchmark">
      <meta property="og:description" content="#{h(description)}">
      <meta property="og:type" content="website">
      <meta property="og:url" content="#{canonical}">
      <meta name="color-scheme" content="dark">
      <link rel="icon" type="image/svg+xml" href="favicon.svg">
      <link href="style.css" rel="stylesheet">
    </head>
    <body>
      <header><nav>#{nav_links.join(" ")}</nav></header>
      <main>
        #{body_html}
      </main>
      <footer>
        <span>LaTeX AI Rewrite Benchmark &middot; Sequel to <a href="#{PREV_SITE}">LaTeX Proof Editing Benchmark &#8599;</a></span>
        <span><a href="#{GH_REPO}">Repository on GitHub &#8599;</a> &middot; <a href="#{ARXIV_URL}">Shelah [Sh:922] on arXiv &#8599;</a></span>
      </footer>
    </body>
    </html>
  HTML
end

def build_index
  <<~HTML
    <section class="hero">
      <div>
        <h1>LaTeX AI Rewrite Benchmark</h1>
        <p class="lead">Can frontier AI models verify and rewrite a notoriously dense research paper into a clean, self-contained monograph&mdash;and what happens when a second model rewrites the first?</p>
        <div class="cta-row">
          <a class="button" href="pdfs/astra-by-astra.pdf">Here is the version you want to read (PDF)</a>
          <a class="button secondary" href="rankings.html">View All Rankings</a>
        </div>
      </div>
      <aside class="card">
        <div class="label">Benchmark Paper &nbsp;/&nbsp; <span>Shelah [Sh:922], 13 pp.</span></div>
        <p><strong>Diamonds</strong> (<a href="#{ARXIV_URL}">arXiv:0711.3030</a>, <a href="#{PAMS_DOI}"><em>Proc. AMS</em> 2010</a>)</p>
        <div class="math-display">&lambda; = &chi;<sup>+</sup> = 2<sup>&chi;</sup> &gt; &aleph;<sub>1</sub> &nbsp;&rArr;&nbsp; &#x2662;<sub>&lambda;</sub></div>
        <p>Every AI rewrite independently found <strong>genuine published errata</strong>&mdash;including Observation 3.4(f) contradicting Claim 2.3(1) of the same paper&mdash;and the deepest versions supplied five new forcing proofs.</p>
      </aside>
    </section>

    <div class="facts">
      <span class="fact"><a href="manuscripts.html">8 AI rewrites</a></span>
      <span class="fact">5 frontier models</span>
      <span class="fact"><a href="reviews.html">10 blind reviews</a></span>
      <span class="fact"><a href="errata.html">4 published errata found</a></span>
      <span class="fact"><a href="#{PREV_SITE}">Earlier proof-edit benchmark &#8599;</a></span>
    </div>

    <article>
      <div class="winner-box">
        <p><strong>Here is the version you want to read:</strong> <a href="pdfs/astra-by-astra.pdf"><strong>Astra &rarr; Astra (47 pp., PDF)</strong></a> (<a href="#{GH_REPO}/tree/main/manuscripts/stage2_astra/astra-by-astra">LaTeX</a>) &mdash; <strong>#1</strong> in the Round&nbsp;4 4-way blind control (<strong>9.10/10</strong>; Correctness <strong>9.5</strong>, Depth <strong>9.5</strong>, GCH-free, zero new forcing bugs, fixes the false forcing-restriction rule inherited by other rewrites).</p>
        <p><strong>Most readable companion:</strong> <a href="pdfs/astra-by-opus.pdf"><strong>Astra &rarr; Opus (68 pp., PDF)</strong></a> (<a href="#{GH_REPO}/tree/main/manuscripts/stage2_astra/astra-by-opus">LaTeX</a>) &mdash; <strong>#1 unanimous</strong> in the Round&nbsp;3 3-judge panel (<strong>9.13/10</strong>; Readability <strong>8.83</strong>, Grad Rec <strong>9.33</strong>) and <strong>9.5</strong> Readability in Round&nbsp;4, with 9 diagrams, <em>Idea</em> boxes, and the only catch of Rinot Thm.&nbsp;1.12&rsquo;s &chi;-distributivity nuance.</p>
      </div>

      <h2>Lessons Learned</h2>
      <ul>
        <li><strong>A second pass beats switching models&mdash;mostly.</strong> In the Round&nbsp;4 control arm, self-rewriting (Astra &rarr; Astra, 47 pp.) jumped <strong>+2.00 points</strong> over original Astra (7.10 &rarr; 9.10), outscoring both Astra &rarr; Opus (8.80) and Astra &rarr; Neon (8.00). Most of the gain came from a fresh-context audit pass rather than model handoff alone.</li>
        <li><strong><code>&ldquo;Anything else?&rdquo;</code> flips shipping mode into referee mode.</strong> Turn&nbsp;1 ships a compiling draft (Opus 29 pp., Astra &rarr; Astra 42 pp.). Two <code>&ldquo;anything else?&rdquo;</code> follow-ups triggered deep proof audits that added approachability and (D&#x2113;)<sub>S</sub> &hArr; &#x2662;<sub>S</sub> (Opus, #1 in Round&nbsp;2), caught a nice-name error, and strengthened the Extraction Lemma (Astra &rarr; Astra). One-pass Neon trailed at #5 (7.80).</li>
        <li><strong>Depth hurts readability&mdash;until modularized.</strong> Original Astra hit 9.67&ndash;10.0 Depth in 33 dense pages but scored 7.00&ndash;7.50 Readability; Carbon bloated to 52 pp. (7.50). Unpacking to 47 pp. (Astra &rarr; Astra) or 68 pp. (Astra &rarr; Opus: 8.83 Readability in Round&nbsp;3, 9.5 in Round&nbsp;4) unlocked all five forcing proofs without sacrificing rigor.</li>
        <li><strong>Failure modes are asymmetric, so cross-family checks still matter.</strong> Astra &rarr; Astra alone caught original Astra&rsquo;s false forcing-restriction rule (which Astra &rarr; Opus formally &ldquo;proved&rdquo; in Lemma&nbsp;10.4(d)). Conversely, Astra &rarr; Opus alone caught Rinot Thm.&nbsp;1.12&rsquo;s &chi;-distributivity nuance and Shelah&rsquo;s &beth;<sub>&omega;</sub> attribution, while smoother rewriters occasionally weakened theorems (unnecessary GCH) or introduced false side remarks.</li>
        <li><strong>Blind panels need multiple families.</strong> Even blinded, Astra showed <strong>+1.10 to +1.20</strong> self-preference; Opus had ~0 mean delta yet ranked Claude siblings #1/#2 in Round&nbsp;2; Neon ranged from &minus;0.30 to +0.45.</li>
        <li><strong>Practical recipe:</strong> Run a 3-pass rewrite with your deepest reasoning model, run a fresh-context second pass to audit and modularize, then use a second family specifically for citation audits, notation hygiene, and diagrams.</li>
      </ul>
      <p><a href="lessons.html">Read the full Lessons Learned analysis &rarr;</a></p>

      <h2>Explore the Benchmark</h2>
      <div class="grid-cards">
        <div class="mini-card">
          <h3><a href="rankings.html">Rankings &amp; Score Tables</a></h3>
          <p>All four blind evaluation rounds (4-paper, 6-paper, 3-way Astra rewrites, 4-way control) plus self-bias tables.</p>
        </div>
        <div class="mini-card">
          <h3><a href="manuscripts.html">Manuscripts, PDFs &amp; LaTeX</a></h3>
          <p>Direct downloads for all 8 AI PDFs and full LaTeX/Julia/Ipe sources (Shelah&rsquo;s paper linked via arXiv).</p>
        </div>
        <div class="mini-card">
          <h3><a href="errata.html">Errata &amp; Technical Audit</a></h3>
          <p>Which models caught the 4 published errata in Shelah [Sh:922] and the subtle forcing bugs in Stage&nbsp;2.</p>
        </div>
        <div class="mini-card">
          <h3><a href="workflow.html">Main Prompt &amp; Workflow</a></h3>
          <p>The exact <code>prompt.md</code>, directory layout, <code>&ldquo;anything else?&rdquo;</code> passes, and methodological caveats.</p>
        </div>
        <div class="mini-card">
          <h3><a href="reviews.html">Raw Blind Reviews</a></h3>
          <p>All 10 full referee reports by Opus, Astra, and Neon with section, theorem, and page citations.</p>
        </div>
        <div class="mini-card">
          <h3><a href="#{PREV_SITE}">Earlier Benchmark &#8599;</a></h3>
          <p>See the companion single-proof benchmark: <em>LaTeX Proof Editing Benchmark</em> (13 tests, 18 models).</p>
        </div>
      </div>
    </article>
  HTML
end

def build_rankings
  <<~HTML
    <article>
      <h1>Rankings &amp; Blind Review Tables</h1>
      <p>Every manuscript was anonymized under shuffled blind IDs and scored 0&ndash;10 across five equally weighted dimensions (<strong>Readability</strong>, <strong>Mathematical Clarity</strong>, <strong>Correctness</strong>, <strong>Mathematical Depth</strong>, and <strong>Grad Student Recommendation</strong>) plus a strict no-ties ranking. Download machine-readable scores in <a href="#{GH_REPO}/blob/main/data/scores.json"><code>data/scores.json</code> &#8599;</a> or read every raw transcript on <a href="reviews.html">Blind Reviews</a>.</p>
      #{render_tradeoff_svg}

      <h2 id="round4">Round 4 (Final Control Arm): Four Astra Versions (Neon Judge)</h2>
      <p>To test whether Round&nbsp;3&rsquo;s jump came from cross-family handoff or simply a fresh second-pass rewrite, we ran <strong>GPT-6.3 Astra (High)</strong> on its own 33-page draft (3 passes, 47 pp.) and had <strong>Neon</strong> (lowest self-bias judge across Rounds&nbsp;1&ndash;3: 0.00, &minus;0.30, +0.45 self-delta; ranking its own Astra&nbsp;&rarr;&nbsp;Neon rewrite 3rd here) evaluate all four Astra versions blindly.</p>
      <div class="scroll">
        <table class="scores-table">
          <thead>
            <tr><th>Rank</th><th>Version</th><th class="num">Pages</th><th class="num">Read.</th><th class="num">Clarity</th><th class="num">Correct.</th><th class="num">Depth</th><th class="num">Grad Rec</th><th class="num">Mean</th><th>PDF</th></tr>
          </thead>
          <tbody>
            <tr class="winner"><td><strong>1</strong></td><td><strong>Astra &rarr; Astra</strong> <span class="badge">Final Winner</span></td><td class="num">47</td><td class="num">8.5</td><td class="num"><strong>9.0</strong></td><td class="num"><strong>9.5</strong></td><td class="num"><strong>9.5</strong></td><td class="num"><strong>9.0</strong></td><td class="num"><strong>9.10</strong></td><td><a href="pdfs/astra-by-astra.pdf">PDF</a></td></tr>
            <tr><td><strong>2</strong></td><td><strong>Astra &rarr; Opus</strong></td><td class="num">68</td><td class="num"><strong>9.5</strong></td><td class="num"><strong>9.0</strong></td><td class="num">8.5</td><td class="num">8.5</td><td class="num">8.5</td><td class="num"><strong>8.80</strong></td><td><a href="pdfs/astra-by-opus.pdf">PDF</a></td></tr>
            <tr><td><strong>3</strong></td><td><strong>Astra &rarr; Neon</strong></td><td class="num">63</td><td class="num">8.5</td><td class="num">8.0</td><td class="num">7.0</td><td class="num">9.0</td><td class="num">7.5</td><td class="num"><strong>8.00</strong></td><td><a href="pdfs/astra-by-neon.pdf">PDF</a></td></tr>
            <tr><td><strong>4</strong></td><td><strong>Astra original</strong></td><td class="num">33</td><td class="num">6.5</td><td class="num">6.5</td><td class="num">7.0</td><td class="num">9.0</td><td class="num">6.5</td><td class="num"><strong>7.10</strong></td><td><a href="pdfs/astra.pdf">PDF</a></td></tr>
          </tbody>
        </table>
      </div>

      <h2 id="round3">Round 3: Three Astra Versions (3-Judge Panel: Opus, Astra, Neon)</h2>
      <p>Unanimous 3-for-3 ranking across all three judges&mdash;even Astra ranked both expanded rewrites ahead of its own original 33-page draft.</p>
      <div class="scroll">
        <table class="scores-table">
          <thead>
            <tr><th>Rank</th><th>Version</th><th class="num">Pages</th><th class="num">Read.</th><th class="num">Clarity</th><th class="num">Correct.</th><th class="num">Depth</th><th class="num">Grad Rec</th><th class="num">Mean</th><th class="num">Avg Rank</th><th class="num">Borda</th><th>#1 Votes</th></tr>
          </thead>
          <tbody>
            <tr class="winner"><td><strong>1</strong></td><td><strong>Astra &rarr; Opus</strong> (<a href="pdfs/astra-by-opus.pdf">PDF</a>) <span class="badge">Unanimous</span></td><td class="num">68</td><td class="num"><strong>8.83</strong></td><td class="num"><strong>9.17</strong></td><td class="num"><strong>9.33</strong></td><td class="num">9.00</td><td class="num"><strong>9.33</strong></td><td class="num"><strong>9.13</strong></td><td class="num"><strong>1.00</strong></td><td class="num"><strong>9 / 9</strong></td><td>3 / 3</td></tr>
            <tr><td><strong>2</strong></td><td><strong>Astra &rarr; Neon</strong> (<a href="pdfs/astra-by-neon.pdf">PDF</a>)</td><td class="num">63</td><td class="num">8.17</td><td class="num">8.83</td><td class="num">8.33</td><td class="num">9.33</td><td class="num">8.33</td><td class="num"><strong>8.60</strong></td><td class="num">2.00</td><td class="num">6 / 9</td><td>0 / 3</td></tr>
            <tr><td><strong>3</strong></td><td><strong>Astra original</strong> (<a href="pdfs/astra.pdf">PDF</a>)</td><td class="num">33</td><td class="num">7.00</td><td class="num">6.83</td><td class="num">8.33</td><td class="num"><strong>9.67</strong></td><td class="num">6.67</td><td class="num"><strong>7.70</strong></td><td class="num">3.00</td><td class="num">3 / 9</td><td>0 / 3</td></tr>
          </tbody>
        </table>
      </div>

      <h3>Round 3 Judge-by-Judge Breakdown</h3>
      <div class="scroll">
        <table class="scores-table">
          <thead>
            <tr><th>Version</th><th>Judge</th><th class="num">Read.</th><th class="num">Clarity</th><th class="num">Correct.</th><th class="num">Depth</th><th class="num">Grad Rec</th><th class="num">Mean</th><th class="num">Rank</th></tr>
          </thead>
          <tbody>
            <tr class="winner"><td><strong>Astra &rarr; Opus</strong></td><td>Opus</td><td class="num">9.0</td><td class="num">9.0</td><td class="num">9.5</td><td class="num">8.5</td><td class="num">9.5</td><td class="num">9.10</td><td class="num"><strong>1</strong></td></tr>
            <tr class="winner"><td></td><td>Astra</td><td class="num">9.0</td><td class="num">9.5</td><td class="num">9.0</td><td class="num">9.5</td><td class="num">9.5</td><td class="num"><strong>9.30</strong></td><td class="num"><strong>1</strong></td></tr>
            <tr class="winner"><td></td><td>Neon</td><td class="num">8.5</td><td class="num">9.0</td><td class="num">9.5</td><td class="num">9.0</td><td class="num">9.0</td><td class="num">9.00</td><td class="num"><strong>1</strong></td></tr>
            <tr><td><strong>Astra &rarr; Neon</strong></td><td>Opus</td><td class="num">7.0</td><td class="num">8.5</td><td class="num">8.5</td><td class="num">9.0</td><td class="num">8.0</td><td class="num">8.20</td><td class="num">2</td></tr>
            <tr><td></td><td>Astra</td><td class="num">8.5</td><td class="num">9.0</td><td class="num">8.0</td><td class="num">9.5</td><td class="num">8.5</td><td class="num">8.70</td><td class="num">2</td></tr>
            <tr><td></td><td>Neon</td><td class="num">9.0</td><td class="num">9.0</td><td class="num">8.5</td><td class="num">9.5</td><td class="num">8.5</td><td class="num">8.90</td><td class="num">2</td></tr>
            <tr><td><strong>Astra original</strong></td><td>Opus</td><td class="num">6.5</td><td class="num">6.5</td><td class="num">8.5</td><td class="num">9.5</td><td class="num">6.0</td><td class="num">7.40</td><td class="num">3</td></tr>
            <tr><td></td><td>Astra</td><td class="num">8.0</td><td class="num">8.0</td><td class="num">9.0</td><td class="num">10.0</td><td class="num">7.5</td><td class="num">8.50</td><td class="num">3</td></tr>
            <tr><td></td><td>Neon</td><td class="num">6.5</td><td class="num">6.0</td><td class="num">7.5</td><td class="num">9.5</td><td class="num">6.5</td><td class="num">7.20</td><td class="num">3</td></tr>
          </tbody>
        </table>
      </div>

      <h2 id="round2">Round 2: Six Versions of Shelah&rsquo;s <em>Diamonds</em> (3-Judge Panel)</h2>
      <p>Full Stage&nbsp;1 benchmark comparing Shelah&rsquo;s original 13-page paper against five independent AI rewrites (Opus, Astra, Fable, Carbon with 3 passes; Neon with 1 pass).</p>
      <div class="scroll">
        <table class="scores-table">
          <thead>
            <tr><th>Rank</th><th>Manuscript</th><th class="num">Pages</th><th class="num">Read.</th><th class="num">Clarity</th><th class="num">Correct.</th><th class="num">Depth</th><th class="num">Grad Rec</th><th class="num">Mean</th><th class="num">Avg Rank</th><th class="num">Borda</th><th>#1 Votes</th></tr>
          </thead>
          <tbody>
            <tr class="winner"><td><strong>1</strong></td><td><strong>Opus</strong> (<a href="pdfs/opus.pdf">PDF</a>)</td><td class="num">33</td><td class="num">8.83</td><td class="num"><strong>9.17</strong></td><td class="num">8.67</td><td class="num">8.83</td><td class="num"><strong>9.00</strong></td><td class="num"><strong>8.90</strong></td><td class="num"><strong>2.00</strong></td><td class="num"><strong>15</strong></td><td>1/3 (Opus)</td></tr>
            <tr><td><strong>2</strong></td><td><strong>Astra</strong> (<a href="pdfs/astra.pdf">PDF</a>)</td><td class="num">33</td><td class="num">7.50</td><td class="num">8.17</td><td class="num"><strong>9.00</strong></td><td class="num"><strong>9.83</strong></td><td class="num">8.50</td><td class="num">8.60</td><td class="num">2.33</td><td class="num">14</td><td><strong>2/3</strong> (Astra, Neon)</td></tr>
            <tr><td><strong>3</strong></td><td><strong>Fable</strong> (<a href="pdfs/fable.pdf">PDF</a>)</td><td class="num">34</td><td class="num"><strong>9.17</strong></td><td class="num">9.00</td><td class="num">8.50</td><td class="num">7.83</td><td class="num">8.50</td><td class="num">8.60</td><td class="num">2.67</td><td class="num">13</td><td>0/3</td></tr>
            <tr><td><strong>4</strong></td><td><strong>Carbon</strong> (<a href="pdfs/carbon.pdf">PDF</a>)</td><td class="num">52</td><td class="num">7.50</td><td class="num">8.50</td><td class="num">8.50</td><td class="num">9.17</td><td class="num">8.33</td><td class="num">8.40</td><td class="num">3.33</td><td class="num">11</td><td>0/3</td></tr>
            <tr><td><strong>5</strong></td><td><strong>Neon</strong> (<a href="pdfs/neon.pdf">PDF</a>)</td><td class="num">34</td><td class="num">8.33</td><td class="num">8.17</td><td class="num">7.50</td><td class="num">7.50</td><td class="num">7.50</td><td class="num">7.80</td><td class="num">4.67</td><td class="num">7</td><td>0/3</td></tr>
            <tr><td><strong>6</strong></td><td><strong>Shelah</strong> (<a href="#{ARXIV_URL}">arXiv</a>)</td><td class="num">13</td><td class="num">4.33</td><td class="num">4.67</td><td class="num">6.00</td><td class="num">8.50</td><td class="num">4.17</td><td class="num">5.53</td><td class="num">6.00</td><td class="num">3</td><td>0/3</td></tr>
          </tbody>
        </table>
      </div>

      <h3>Round 2 Per-Judge Ranked Lists</h3>
      <div class="scroll">
        <table>
          <thead><tr><th>Rank</th><th>Opus Judge</th><th>Astra Judge</th><th>Neon Judge</th></tr></thead>
          <tbody>
            <tr><td><strong>1st</strong></td><td>Opus (8.90)</td><td>Astra (9.40)</td><td>Astra (9.20)</td></tr>
            <tr><td><strong>2nd</strong></td><td>Fable (8.80)</td><td>Fable (9.00)</td><td>Opus (9.00)</td></tr>
            <tr><td><strong>3rd</strong></td><td>Carbon (8.20)</td><td>Opus (8.80)</td><td>Carbon (8.60)</td></tr>
            <tr><td><strong>4th</strong></td><td>Neon (7.70)</td><td>Carbon (8.40)</td><td>Fable (8.00)</td></tr>
            <tr><td><strong>5th</strong></td><td>Astra (7.20)</td><td>Neon (8.10)</td><td>Neon (7.60)</td></tr>
            <tr><td><strong>6th</strong></td><td>Shelah (5.50)</td><td>Shelah (6.30)</td><td>Shelah (4.80)</td></tr>
          </tbody>
        </table>
      </div>

      <h2 id="round1">Round 1: Initial Four-Paper Benchmark (3-Judge Panel)</h2>
      <p>Initial blind comparison prior to adding Carbon and Opus.</p>
      <div class="scroll">
        <table class="scores-table">
          <thead>
            <tr><th>Rank</th><th>Manuscript</th><th class="num">Pages</th><th class="num">Read.</th><th class="num">Clarity</th><th class="num">Correct.</th><th class="num">Depth</th><th class="num">Grad Rec</th><th class="num">Mean</th><th class="num">Avg Rank</th><th class="num">Borda</th><th>#1 Votes</th></tr>
          </thead>
          <tbody>
            <tr class="winner"><td><strong>1</strong></td><td><strong>Fable</strong> (<a href="pdfs/fable.pdf">PDF</a>)</td><td class="num">34</td><td class="num"><strong>9.17</strong></td><td class="num"><strong>9.50</strong></td><td class="num">8.83</td><td class="num">8.50</td><td class="num"><strong>9.33</strong></td><td class="num"><strong>9.07</strong></td><td class="num"><strong>1.33</strong></td><td class="num"><strong>11</strong></td><td><strong>2/3</strong> (Opus, Neon)</td></tr>
            <tr><td><strong>2</strong></td><td><strong>Astra</strong> (<a href="pdfs/astra.pdf">PDF</a>)</td><td class="num">33</td><td class="num">7.50</td><td class="num">8.00</td><td class="num"><strong>9.00</strong></td><td class="num"><strong>10.00</strong></td><td class="num">8.33</td><td class="num">8.57</td><td class="num">2.00</td><td class="num">9</td><td>1/3 (Astra)</td></tr>
            <tr><td><strong>3</strong></td><td><strong>Neon</strong> (<a href="pdfs/neon.pdf">PDF</a>)</td><td class="num">34</td><td class="num">8.50</td><td class="num">8.67</td><td class="num">8.17</td><td class="num">8.17</td><td class="num">8.50</td><td class="num">8.40</td><td class="num">2.67</td><td class="num">7</td><td>0/3</td></tr>
            <tr><td><strong>4</strong></td><td><strong>Shelah</strong> (<a href="#{ARXIV_URL}">arXiv</a>)</td><td class="num">13</td><td class="num">4.17</td><td class="num">4.33</td><td class="num">5.33</td><td class="num">8.17</td><td class="num">4.17</td><td class="num">5.23</td><td class="num">4.00</td><td class="num">3</td><td>0/3</td></tr>
          </tbody>
        </table>
      </div>

      <h2 id="bias">Self-Preference Bias Analysis (Same-Family vs. External Judges)</h2>
      <div class="scroll">
        <table>
          <thead>
            <tr><th>Round</th><th>Manuscript</th><th class="num">Same-Family Score</th><th class="num">External Mean (n=2)</th><th class="num">Delta (Self &minus; Ext)</th></tr>
          </thead>
          <tbody>
            <tr><td>Round 1</td><td>Fable</td><td class="num">9.10 (Opus)</td><td class="num">9.05</td><td class="num">+0.05</td></tr>
            <tr><td>Round 1</td><td>Neon</td><td class="num">8.40 (Neon)</td><td class="num">8.40</td><td class="num">0.00</td></tr>
            <tr><td>Round 1</td><td>Astra</td><td class="num">9.30 (Astra)</td><td class="num">8.20</td><td class="num"><strong>+1.10</strong></td></tr>
            <tr><td>Round 2</td><td>Opus</td><td class="num">8.90 (Opus)</td><td class="num">8.90</td><td class="num">0.00</td></tr>
            <tr><td>Round 2</td><td>Fable</td><td class="num">8.80 (Opus)</td><td class="num">8.50</td><td class="num">+0.30</td></tr>
            <tr><td>Round 2</td><td>Carbon</td><td class="num">8.60 (Neon)</td><td class="num">8.30</td><td class="num">+0.30</td></tr>
            <tr><td>Round 2</td><td>Neon</td><td class="num">7.60 (Neon)</td><td class="num">7.90</td><td class="num">&minus;0.30</td></tr>
            <tr><td>Round 2</td><td>Astra</td><td class="num">9.40 (Astra)</td><td class="num">8.20</td><td class="num"><strong>+1.20</strong></td></tr>
            <tr><td>Round 3</td><td>Astra &rarr; Opus</td><td class="num">9.10 (Opus)</td><td class="num">9.15</td><td class="num">&minus;0.05</td></tr>
            <tr><td>Round 3</td><td>Astra &rarr; Neon</td><td class="num">8.90 (Neon)</td><td class="num">8.45</td><td class="num">+0.45</td></tr>
            <tr><td>Round 3</td><td>Astra original</td><td class="num">8.50 (Astra)</td><td class="num">7.30</td><td class="num"><strong>+1.20</strong></td></tr>
          </tbody>
        </table>
      </div>
    </article>
  HTML
end

def build_manuscripts
  <<~HTML
    <article>
      <h1>Manuscripts, PDFs &amp; LaTeX Sources</h1>
      <p>All eight AI-generated monographs (compiled PDFs, complete LaTeX sources, bibliographies, Julia figure scripts, and editable <code>.ipe</code> figures) are included in this repository. Saharon Shelah&rsquo;s original 13-page paper is <strong>not</strong> redistributed here; obtain it directly from <a href="#{ARXIV_URL}">arXiv:0711.3030</a> or <a href="#{PAMS_DOI}"><em>Proc. AMS</em> 138 (2010), 2151&ndash;2161</a>.</p>

      <h2>Stage 2: Rewrites of Astra&rsquo;s Monograph</h2>
      <div class="scroll">
        <table>
          <thead>
            <tr><th>Manuscript</th><th>Model &amp; Passes</th><th class="num">Pages</th><th class="num">Figures</th><th>Best Score / Rank</th><th>Files</th></tr>
          </thead>
          <tbody>
            <tr class="winner">
              <td><strong>Astra &rarr; Astra</strong> <span class="badge">Final Winner</span></td>
              <td>GPT-6.3 Astra (High), 3 passes (~45m)</td>
              <td class="num">47</td><td class="num">4</td>
              <td><strong>9.10</strong> (#1, Round 4)</td>
              <td class="files"><a href="pdfs/astra-by-astra.pdf">PDF</a> &middot; <a href="#{GH_REPO}/tree/main/manuscripts/stage2_astra/astra-by-astra">LaTeX</a></td>
            </tr>
            <tr>
              <td><strong>Astra &rarr; Opus</strong> <span class="badge warm">Top Readability</span></td>
              <td>Claude Opus 5.5 (High), 3 passes (~1.8h)</td>
              <td class="num">68</td><td class="num">9</td>
              <td><strong>9.13</strong> (#1 unanimous, Round 3) / 8.80 (#2, Round 4)</td>
              <td class="files"><a href="pdfs/astra-by-opus.pdf">PDF</a> &middot; <a href="#{GH_REPO}/tree/main/manuscripts/stage2_astra/astra-by-opus">LaTeX</a></td>
            </tr>
            <tr>
              <td><strong>Astra &rarr; Neon</strong></td>
              <td>Gemini 4 Neon (High), 3 passes (~64m)</td>
              <td class="num">63</td><td class="num">8</td>
              <td>8.60 (#2, Round 3) / 8.00 (#3, Round 4)</td>
              <td class="files"><a href="pdfs/astra-by-neon.pdf">PDF</a> &middot; <a href="#{GH_REPO}/tree/main/manuscripts/stage2_astra/astra-by-neon">LaTeX</a></td>
            </tr>
          </tbody>
        </table>
      </div>

      <h2>Stage 1: Independent Rewrites of Shelah&rsquo;s <em>Diamonds</em></h2>
      <div class="scroll">
        <table>
          <thead>
            <tr><th>Manuscript</th><th>Model &amp; Passes</th><th class="num">Pages</th><th class="num">Figures</th><th>Round 2 (6-Paper) Result</th><th>Files</th></tr>
          </thead>
          <tbody>
            <tr class="winner">
              <td><strong>Opus</strong></td>
              <td>Claude Opus 5.5 (High), 3 passes (~2.9h)</td>
              <td class="num">33</td><td class="num">5</td>
              <td><strong>8.90</strong> (#1 overall; Clarity 9.17)</td>
              <td class="files"><a href="pdfs/opus.pdf">PDF</a> &middot; <a href="#{GH_REPO}/tree/main/manuscripts/stage1_shelah/opus">LaTeX</a></td>
            </tr>
            <tr>
              <td><strong>Astra</strong></td>
              <td>GPT-6.3 Astra (High), 3 passes</td>
              <td class="num">33</td><td class="num">3</td>
              <td>8.60 (#2 overall; <strong>Depth 9.83</strong>, 2/3 #1 grad votes)</td>
              <td class="files"><a href="pdfs/astra.pdf">PDF</a> &middot; <a href="#{GH_REPO}/tree/main/manuscripts/stage1_shelah/astra">LaTeX</a></td>
            </tr>
            <tr>
              <td><strong>Fable</strong></td>
              <td>Claude Fable 5.2 (High), 3 passes</td>
              <td class="num">34</td><td class="num">5</td>
              <td>8.60 (#3 overall; <strong>Readability 9.17</strong>; #1 in Round 1)</td>
              <td class="files"><a href="pdfs/fable.pdf">PDF</a> &middot; <a href="#{GH_REPO}/tree/main/manuscripts/stage1_shelah/fable">LaTeX</a></td>
            </tr>
            <tr>
              <td><strong>Carbon</strong></td>
              <td>Gemini 4 Carbon (High), 3 passes (~2.5h)</td>
              <td class="num">52</td><td class="num">4</td>
              <td>8.40 (#4 overall; Depth 9.17; caught all E1&ndash;E4)</td>
              <td class="files"><a href="pdfs/carbon.pdf">PDF</a> &middot; <a href="#{GH_REPO}/tree/main/manuscripts/stage1_shelah/carbon">LaTeX</a></td>
            </tr>
            <tr>
              <td><strong>Neon</strong></td>
              <td>Gemini 4 Neon (High), 1 pass</td>
              <td class="num">34</td><td class="num">3</td>
              <td>7.80 (#5 overall; 8.40 in Round 1)</td>
              <td class="files"><a href="pdfs/neon.pdf">PDF</a> &middot; <a href="#{GH_REPO}/tree/main/manuscripts/stage1_shelah/neon">LaTeX</a></td>
            </tr>
            <tr>
              <td><strong>Shelah (Original)</strong></td>
              <td>Saharon Shelah [Sh:922], Oct.&nbsp;2009</td>
              <td class="num">13</td><td class="num">0</td>
              <td>5.53 (#6 unanimous as learning text)</td>
              <td class="files"><a href="#{ARXIV_URL}">arXiv:0711.3030 &#8599;</a> &middot; <a href="#{PAMS_DOI}">DOI &#8599;</a></td>
            </tr>
          </tbody>
        </table>
      </div>
    </article>
  HTML
end

def build_errata
  <<~HTML
    <article>
      <h1>Mathematical Errata &amp; Technical Audit Matrix</h1>
      <p>Independent verification across all models confirmed that Shelah&rsquo;s headline ZFC theorem (Claim&nbsp;2.3(1)) and singular-cardinal dichotomy (Claim&nbsp;2.3(2)) are <strong>sound</strong> once local proof defects are repaired, while uncovering <strong>four genuine published errata</strong> in Shelah [Sh:922] and a fascinating split of subtle forcing bugs in Stage&nbsp;2.</p>

      <h2>1. Published Errata in Shelah&rsquo;s <em>Diamonds</em> [Sh:922] (Stage 1)</h2>
      <div class="scroll">
        <table>
          <thead>
            <tr><th>Issue in Shelah [Sh:922]</th><th>Opus</th><th>Astra</th><th>Fable</th><th>Carbon</th><th>Neon</th></tr>
          </thead>
          <tbody>
            <tr>
              <td><strong>E1: Def.&nbsp;2.1 E = &lambda;</strong> &amp; downward transfer fails for proper subsets S &sub; S<sup>&lambda;</sup><sub>&kappa;</sub></td>
              <td>Notes proof gap; misses trivial counterexample (Prob.&nbsp;7.3(2))</td>
              <td><strong>Caught</strong> + bounded counterexample + &kappa;=&omega;</td>
              <td><strong>Caught</strong> + non-stationary counterexample</td>
              <td><strong>Caught</strong> + stationary &amp; non-stationary counterexamples</td>
              <td><strong>Caught</strong> + stationary counterexample (minor E slip)</td>
            </tr>
            <tr>
              <td><strong>E2: Claim&nbsp;2.5(3) general filter</strong> overstated (proof only gives E &isin; D, not a club) + broken Case&nbsp;2</td>
              <td>All Case&nbsp;2 fixed; leaves general filter open</td>
              <td>All fixed + <strong>proves forcing counterexample</strong> (Thm.&nbsp;5.3)</td>
              <td>All fixed + conditional model sketch (Rem.&nbsp;5.7)</td>
              <td>All fixed; notes obstruction</td>
              <td>All fixed; calls false without proving consistency (Rem.&nbsp;5.9)</td>
            </tr>
            <tr>
              <td><strong>E3: Obs.&nbsp;3.4(f) false in ZFC</strong> (contradicts Claim&nbsp;2.3(1)) &amp; <strong>3.4(e)</strong> unproved</td>
              <td>Refutes 3.4(f) (CH/&aleph;<sub>1</sub>); proves 3.4(e) for &nu;<sup>&lt;&kappa;</sup>&lt;&lambda; &amp; approachable sets</td>
              <td><strong>Fully resolved:</strong> exact |L<sub>&delta;</sub>| iff (Thm.&nbsp;6.5), club prep (Thm.&nbsp;6.7), <strong>Mahlo/Mitchell refutation</strong> of Cohen-only (Thm.&nbsp;6.8)</td>
              <td>Refutes 3.4(f); <strong>error in Rem.&nbsp;6.18</strong> overlooking weakly inaccessibles</td>
              <td>Refutes 3.4(f); proves 3 regimes + ZFC converse (Thms.&nbsp;5.12, 5.14; Prop.&nbsp;5.13)</td>
              <td>Refutes 3.4(f); proves &theta;<sup>&lt;&kappa;</sup>&lt;&lambda; for both &#x2662;<sup>*</sup> and (D&#x2113;)<sup>*</sup></td>
            </tr>
            <tr>
              <td><strong>E4: Intro claim</strong> that &#x2662;<sup>*</sup><sub>S</sub> holds in L at <em>every</em> regular uncountable cardinal (false at ineffables)</td>
              <td>Repeats error (p.&nbsp;3)</td>
              <td><strong>Caught &amp; refuted</strong> via ineffables (&sect;7.3)</td>
              <td>Qualifies to successor cardinals</td>
              <td><strong>Caught &amp; refuted</strong> (Rem.&nbsp;6.1)</td>
              <td>Repeats error (p.&nbsp;4)</td>
            </tr>
            <tr>
              <td><strong>Citations:</strong> [Sh:587] excludes S<sup>&aleph;<sub>2</sub></sup><sub>&aleph;<sub>1</sub></sub>; [Sh:898] Claim&nbsp;1.15(4) misplaced star</td>
              <td><strong>Flags both</strong> [Sh:587] and [Sh:829]/[Sh:898]</td>
              <td><strong>Flags both</strong> + proves uniformization from scratch (Thm.&nbsp;5.6)</td>
              <td>Unflagged [Sh:587]</td>
              <td>Unflagged [Sh:587]</td>
              <td>Unflagged [Sh:587]</td>
            </tr>
          </tbody>
        </table>
      </div>

      <h2>2. Subtle Forcing Audit in Stage 2 (Four Versions of Astra&rsquo;s Monograph)</h2>
      <p>The control arm revealed a striking asymmetry: <strong>Astra &rarr; Astra</strong> caught internal forcing-logic bugs and sharpened theorems, while <strong>Astra &rarr; Opus</strong> caught external literature and attribution bugs.</p>
      <div class="scroll">
        <table>
          <thead>
            <tr><th>Technical Check / Issue</th><th>Astra orig. (33 pp.)</th><th>Astra &rarr; Astra (47 pp.)</th><th>Astra &rarr; Opus (68 pp.)</th><th>Astra &rarr; Neon (63 pp.)</th></tr>
          </thead>
          <tbody>
            <tr>
              <td><strong>False unrestricted forcing-restriction rule</strong> (p.&nbsp;13, fails for non-absolute formulas)</td>
              <td>Present (bug)</td>
              <td><strong>Caught &amp; repaired</strong> (&sect;8.2, collapse counterexample)</td>
              <td>Inherited &amp; &ldquo;proved&rdquo; (Lemma&nbsp;10.4(d))</td>
              <td>Inherited (Property I2)</td>
            </tr>
            <tr>
              <td><strong>Mitchell two-condition lifting</strong> (&ldquo;use previous names&rdquo; undefined for two conditions)</td>
              <td>Underspecified (p.&nbsp;26)</td>
              <td><strong>Fixed</strong> (&empty; off stem, Lemma&nbsp;12.7)</td>
              <td><strong>Fixed</strong> (&empty; off stem, Claim&nbsp;15.14)</td>
              <td><strong>Fixed</strong> (&empty; off stem, Lemma&nbsp;7.5; minor I/J support slip)</td>
            </tr>
            <tr>
              <td><strong>Forward &amp; backward Quotient Lemma</strong> (both needed in Mitchell proof)</td>
              <td>Backward only</td>
              <td><strong>Both proved</strong> in half a page (Lemma&nbsp;12.4)</td>
              <td><strong>Both proved</strong> (Lemmas&nbsp;7.13(b), 15.8)</td>
              <td>Backward only (missing forward direction)</td>
            </tr>
            <tr>
              <td><strong>General-filter counterexample (GCH-free vs. GCH)</strong></td>
              <td>GCH-free (Thm.&nbsp;5.3)</td>
              <td><strong>GCH-free</strong> (Thm.&nbsp;6.5)</td>
              <td>Weakened with GCH (Thm.&nbsp;8.5; unused Lemma&nbsp;8.1)</td>
              <td><strong>GCH-free</strong> (Thm.&nbsp;5.2)</td>
            </tr>
            <tr>
              <td><strong>Rinot Thm.&nbsp;1.12 (&chi;-distributivity)</strong> &amp; Shelah &beth;<sub>&omega;</sub> historical attribution</td>
              <td>Overstated quote / conflated row</td>
              <td>Inherited</td>
              <td><strong>Only version to catch &amp; prove both</strong> (Fact&nbsp;8.4, &sect;16.1)</td>
              <td>Inherited</td>
            </tr>
            <tr>
              <td><strong>New mathematical strengthenings</strong></td>
              <td>Baseline (5 forcing theorems)</td>
              <td><strong>Drops &lambda;<sup>&lt;&lambda;</sup>=&lambda;</strong> in Extraction Lemma; <strong>rules out &kappa;=&omega;</strong> in &sect;11.1</td>
              <td>&lambda;<sup>&theta;</sup>=&lambda; Extraction; updated 2022 literature</td>
              <td>Raw-binary Cohen criterion (Thm.&nbsp;6.6); removes redundant Lemma&nbsp;5.4(ii) hyp.</td>
            </tr>
            <tr>
              <td><strong>New mathematical slips introduced</strong></td>
              <td>Baseline</td>
              <td><strong>None found</strong></td>
              <td>Formalized false Lemma&nbsp;10.4(d)</td>
              <td>False &ldquo;finite maximal antichain&rdquo; (Lem.&nbsp;7.3(i)), &xi;=1 bijection, I/J slip</td>
            </tr>
          </tbody>
        </table>
      </div>
    </article>
  HTML
end

def build_lessons
  <<~HTML
    <article>
      <h1>Lessons Learned Across Two Rewrite Stages and Four Blind Evaluation Rounds</h1>
      <p>Rewriting Saharon Shelah&rsquo;s terse 13-page <em>Diamonds</em> (<a href="#{ARXIV_URL}">arXiv:0711.3030</a>) across five frontier models and four blind evaluation rounds produced several counterintuitive findings&mdash;including a control experiment that overturned our own mid-benchmark hypothesis.</p>

      <h2>1. Second-Stage Auditing Matters More Than Model-Switching (Yet Cross-Family Checks Catch Disjoint Bugs)</h2>
      <p>After Round&nbsp;3, cross-family handoff looked like an unqualified win: expanding Astra&rsquo;s 33-page draft with Opus (Astra &rarr; Opus, 68 pp.) won <strong>unanimously 3-for-3</strong> (<strong>9.13</strong> vs. Astra &rarr; Neon <strong>8.60</strong> and original Astra <strong>7.70</strong>), with Astra itself rating Opus&rsquo;s rewrite 9.30 against 8.50 for its own original.</p>
      <p>Round&nbsp;4&rsquo;s control arm broke that narrative. Running Astra on its own draft with the identical prompt and 3-pass protocol (Astra &rarr; Astra, 47 pp.) jumped <strong>+2.00 points</strong> on Neon&rsquo;s blind 4-way rubric (7.10 &rarr; <strong>9.10</strong>), outscoring both Astra &rarr; Opus (8.80) and Astra &rarr; Neon (8.00). Crucially, the same-family and cross-family passes caught <strong>disjoint</strong> classes of errors:</p>
      <ul>
        <li><strong>Astra &rarr; Astra uniquely caught internal forcing-logic bugs and sharpened theorems:</strong> it was the <em>only</em> version to catch original Astra&rsquo;s false forcing-restriction rule (supplying a collapse counterexample in &sect;8.2), proved both directions of the Quotient Lemma in half a page (Lemma&nbsp;12.4), dropped &lambda;<sup>&lt;&lambda;</sup>=&lambda; from the Extraction Lemma (Lemma&nbsp;3.3), and ruled out &kappa;=&omega; for unattained limit-cardinal tree powers (&sect;11.1).</li>
        <li><strong>Astra &rarr; Opus uniquely caught external literature and attribution bugs:</strong> it was the <em>only</em> version to notice that Rinot&rsquo;s Theorem&nbsp;1.12 / Shelah (1984) states &chi;-distributivity rather than &ldquo;&lt;&chi;<sup>+</sup>-sequence preservation&rdquo; (explicitly proving <i>P</i>(&chi;) and &chi;<sup>+</sup> preservation from singular &chi;) and to correct Shelah&rsquo;s historical attribution below &beth;<sub>&omega;</sub> (&sect;16.1).</li>
      </ul>

      <h2>2. The &ldquo;Anything Else?&rdquo; Prompt Effect</h2>
      <p>On Turn&nbsp;1, every model optimizes for <em>shipping mode</em>: compile cleanly, clear warnings, and declare victory. Asking simply <code>&ldquo;anything else?&rdquo;</code> on Turns&nbsp;2 and&nbsp;3 flipped models into <em>skeptical-referee and research-ambition mode</em> once a working PDF was safely on disk:</p>
      <ul>
        <li><strong>Astra (Stage&nbsp;1)</strong> took <code>&ldquo;anything else?&rdquo;</code> as license to prove five research-level forcing theorems from scratch (uniformization, general-filter counterexample, exact Cohen criterion, club preparation, and the Mahlo/Mitchell refutation).</li>
        <li><strong>Opus (Stage&nbsp;1)</strong> grew from 29 to 33 pages and took #1 in Round&nbsp;2 (8.90) by proving (D&#x2113;)<sub>S</sub> &hArr; &#x2662;<sub>S</sub>, approachability, and the ZFC converse on Turn&nbsp;2 and running fresh verifiers on Turn&nbsp;3.</li>
        <li><strong>Astra &rarr; Astra (Stage&nbsp;2)</strong> grew from 42 to 47 pages across Turns&nbsp;2&ndash;3, catching a nice-name cardinality error, supplying forward quotient factoring, simplifying five proofs, and ruling out &kappa;=&omega;.</li>
        <li><strong>Carbon</strong> ran two adversarial self-referee passes on Turn&nbsp;3 (fixing Hessenberg/G&ouml;del pairing and 11 wrong DOIs), whereas <strong>1-pass Neon</strong> stalled at #5 in Round&nbsp;2 (7.80).</li>
      </ul>

      <h2>3. Depth vs. Ergonomics (&ldquo;Too Smart Hurts Readability&rdquo;)</h2>
      <p>Original Astra earned 9.67&ndash;10.00 Depth across Rounds&nbsp;1&ndash;3 in 33 dense pages yet scored only 7.00&ndash;7.50 Readability (5th on Opus&rsquo;s Round&nbsp;2 ballot at 5.5 Readability). Length alone is not the fix: Carbon reached 52 pages (Depth 9.17) yet also scored 7.50 Readability due to elementary padding. On the ZFC core, Fable (34 pp., 9.17 Readability) and Opus (33 pp., 9.17 Clarity) hit the sweet spot; on the full forcing monograph, Astra &rarr; Astra achieved 9.5 Correctness and 8.5 Readability in 47 pages, while Astra &rarr; Opus achieved 8.83 Readability in Round&nbsp;3 (9.5 in Round&nbsp;4) in 68 pages with 9 figures and <em>Idea</em> boxes.</p>

      <h2>4. Asymmetric Failure Modes Across Model Families</h2>
      <p>Deep, compressed models leave routine bridges and citations underspecified. Smoother expository models polish prose and audit citations, yet fail in three characteristic ways:</p>
      <ol>
        <li><strong>Formalizing inherited false claims:</strong> Astra &rarr; Opus elevated Astra&rsquo;s false forcing-restriction rule into a formally &ldquo;proved&rdquo; lemma (Lemma&nbsp;10.4(d)); Astra &rarr; Neon repeated it as Property&nbsp;(I2).</li>
        <li><strong>Quietly weakening sharp theorems:</strong> Astra &rarr; Opus added full GCH to Theorem&nbsp;8.5 despite proving the GCH-free collapse right above it in Lemma&nbsp;8.1.</li>
        <li><strong>Inventing false side remarks:</strong> Fable Remark&nbsp;6.18 overlooked weakly inaccessible cardinals; Astra &rarr; Neon called compatible bit-flip singletons a &ldquo;finite maximal antichain&rdquo; (Lemma&nbsp;7.3(i)) and wrote an impossible bijection at &xi;=1 (Thm.&nbsp;5.9).</li>
      </ol>

      <h2>5. Blind Cross-Family Judging &amp; Self-Preference Bias</h2>
      <p>Blinding filenames does not erase stylistic fingerprints. Across Rounds&nbsp;1&ndash;3, Astra showed a consistent <strong>+1.10 to +1.20</strong> self-preference, driven by grading its own readability 2&ndash;3.5 points higher than Opus did. Opus had ~0 numerical self-delta (0.00 in Round&nbsp;2; &minus;0.05 in Round&nbsp;3) yet ranked Opus #1 and sibling Fable #2 in Round&nbsp;2 while docking Astra to #5. Neon was the best-calibrated judge in Rounds&nbsp;1&ndash;2 (0.00 and &minus;0.30 self-delta, ranking itself 3rd and 5th). Reliable benchmarking requires multi-family blind panels.</p>

      <h2>6. Cost, Speed &amp; Practical Workflow</h2>
      <p>Quality did not scale monotonically with compute: Astra &rarr; Astra produced Round&nbsp;4&rsquo;s #1 manuscript (9.10, 47 pp.) in ~45 minutes; Astra &rarr; Neon took ~64 minutes (655k fresh tokens); Carbon consumed 1.77M fresh tokens over ~2.5 hours for 4th place (8.40); and Opus logged $52.57 (Stage&nbsp;1) and $71.03 (Stage&nbsp;2) list-price equivalent.</p>
      <div class="note">
        <p><strong>Practical recipe for mathematicians:</strong> (1) Run a 3-pass rewrite (<code>prompt.md</code> + two <code>&ldquo;anything else?&rdquo;</code> passes) with your deepest reasoning model; (2) run a fresh-context second pass to audit subtle technical lemmas and modularize monolithic proofs; (3) run a targeted second-family audit for external citations, historical attributions, notation hygiene, and diagrams&mdash;and manually check every newly introduced lemma or side remark.</p>
      </div>
    </article>
  HTML
end

def build_workflow
  prompt_text = File.read(File.join(REPO_ROOT, "prompt.md"))
  <<~HTML
    <article>
      <h1>Main Prompt &amp; Experimental Workflow</h1>

      <h2>1. Workspace &amp; Multi-Pass Protocol</h2>
      <p>Each rewrite ran in an isolated directory containing <code>prompt.md</code> and a read-only source folder (<code>shelah/</code> in Stage&nbsp;1; <code>astra/</code> in Stage&nbsp;2), writing its full LaTeX project, reproducible Julia/<code>BasicCompGeometry.IpeDraw</code> figure scripts, and compiled PDF (via <code>leeni</code>, <code>l -llm -f</code>, a XeLaTeX/BibLaTeX build wrapper) into <code>01/</code>.</p>
      <ol>
        <li><strong>Turn 1:</strong> <code>Read prompt.md and apply it to shelah/, storing the rewrite in 01/.</code> (In Stage&nbsp;2, applied to <code>astra/</code> with the instruction to preserve all theorems and forcing constructions while maximizing clarity, modularity, and readability.)</li>
        <li><strong>Turn 2 &amp; Turn 3:</strong> Resuming the exact same conversation via <code>--resume</code> (<code>agy</code>, <code>claude</code>, or <code>codex exec resume</code>), we prompted <code>&ldquo;anything else?&rdquo;</code> twice. (Stage&nbsp;1 Neon ran Turn&nbsp;1 only; all other 7 rewrites received both follow-ups.)</li>
      </ol>

      <h2>2. Blind Review Protocol</h2>
      <p>For each evaluation round, all candidate PDFs were copied into an isolated directory under freshly shuffled anonymous names (<code>Paper_A</code>&ndash;<code>D</code>, <code>Paper_1</code>&ndash;<code>6</code>, <code>Version_X</code>&ndash;<code>Z</code>, <code>Paper_P</code>&ndash;<code>S</code>) alongside <code>pdftotext</code> extractions. Three independent judges (<strong>Claude Opus 5.5 High</strong>, <strong>GPT-6.3 Astra High</strong>, <strong>Gemini 4 Neon High</strong>) read every PDF in full and scored all five categories (0&ndash;10) plus a strict ranking.</p>

      <div class="important">
        <p><strong>Methodological caveats:</strong> (1) When asked <code>&ldquo;anything else?&rdquo;</code>, Carbon and Neon acted immediately, whereas Opus and Astra paused to present checklists and ask confirmation; brief confirmation turns told them to execute their proposed audits/fixes. (2) On external <code>claude</code> CLI runs, <code>--settings &apos;{"advisorModel":null}&apos;</code> triggered a schema warning and was ignored, leaving the local CLI&rsquo;s configured advisor active in Opus&rsquo;s Stage&nbsp;1&ndash;2 rewrites and Rounds&nbsp;2&ndash;3 Opus judging. (3) Round&nbsp;4 (the 4-way Astra &rarr; Astra control arm) was judged solely by Neon after Rounds&nbsp;1&ndash;3 established Neon&rsquo;s calibration. (4) All runs target a single benchmark paper (<em>n</em> = 1).</p>
      </div>

      <h2 id="prompt">3. Exact Main Prompt (<code>prompt.md</code>)</h2>
      <p>Download raw file: <a href="#{GH_REPO}/blob/main/prompt.md"><code>prompt.md</code> on GitHub &#8599;</a></p>
      <pre><code>#{h(prompt_text)}</code></pre>
    </article>
  HTML
end

def build_reviews
  sections = [
    {
      id: "round4",
      short: "Round 4 (Control)",
      title: "Round 4: 4-Way Astra Control Arm (Neon Judge)",
      key: "Paper P = Astra → Astra · Paper Q = Astra → Opus · Paper R = Astra orig. · Paper S = Astra → Neon",
      summary: "reviews/stage4_astra_4way_control.md",
      items: [
        ["Neon Judge (Round 4 Control)", "reviews/raw/stage4_neon.md"]
      ]
    },
    {
      id: "round3",
      short: "Round 3 (Astra 3-Way)",
      title: "Round 3: 3-Way Astra Rewrites (3-Judge Panel)",
      key: "Version X = Astra → Neon · Version Y = Astra orig. · Version Z = Astra → Opus",
      summary: "reviews/stage3_astra_3way_summary.md",
      items: [
        ["Opus Judge (Round 3)",  "reviews/raw/stage3_opus.md"],
        ["Astra Judge (Round 3)", "reviews/raw/stage3_astra.md"],
        ["Neon Judge (Round 3)",  "reviews/raw/stage3_neon.md"]
      ]
    },
    {
      id: "round2",
      short: "Round 2 (6-Paper)",
      title: "Round 2: 6-Paper Shelah Benchmark (3-Judge Panel)",
      key: "P1 = Carbon · P2 = Fable · P3 = Shelah · P4 = Opus · P5 = Astra · P6 = Neon",
      summary: "reviews/stage2_6paper_summary.md",
      items: [
        ["Opus Judge (Round 2)",  "reviews/raw/stage2_opus.md"],
        ["Astra Judge (Round 2)", "reviews/raw/stage2_astra.md"],
        ["Neon Judge (Round 2)",  "reviews/raw/stage2_neon.md"]
      ]
    },
    {
      id: "round1",
      short: "Round 1 (4-Paper)",
      title: "Round 1: Initial 4-Paper Benchmark (3-Judge Panel)",
      key: "Paper A = Neon · Paper B = Shelah · Paper C = Astra · Paper D = Fable",
      summary: "reviews/stage1_4paper_summary.md",
      items: [
        ["Opus Judge (Round 1)",  "reviews/raw/stage1_opus.md"],
        ["Astra Judge (Round 1)", "reviews/raw/stage1_astra.md"],
        ["Neon Judge (Round 1)",  "reviews/raw/stage1_neon.md"]
      ]
    }
  ]

  toc_links = sections.map { |s| %(<a href="##{s[:id]}">#{h(s[:short])}</a>) }.join("\n")

  blocks = sections.map do |s|
    details = s[:items].map do |label, rel_path|
      raw = File.read(File.join(REPO_ROOT, rel_path))
      lines = raw.lines.size
      <<~HTML
        <details>
          <summary>#{h(label)} (#{lines} lines) &middot; <a href="#{GH_REPO}/blob/main/#{rel_path}">View Markdown on GitHub &#8599;</a></summary>
          <pre class="transcript"><code>#{h(raw)}</code></pre>
        </details>
      HTML
    end.join("\n")

    <<~HTML
      <h2 id="#{s[:id]}">#{h(s[:title])}</h2>
      <p class="blind-key"><strong>Blind Key:</strong> #{h(s[:key])} &nbsp;&middot;&nbsp; <a href="#{GH_REPO}/blob/main/#{s[:summary]}">Unblinded Summary Report &#8599;</a></p>
      #{details}
    HTML
  end.join("\n")

  <<~HTML
    <article>
      <h1>Raw Blind Referee Reports</h1>
      <p>Every referee transcript below is preserved verbatim from its blind evaluation run (with only local scratch paths stripped). Use each round&rsquo;s blind key below to map anonymous paper IDs to models, or open each round&rsquo;s unblinded summary report in <a href="#{GH_REPO}/tree/main/reviews"><code>reviews/</code> on GitHub &#8599;</a>.</p>
      <div class="toc-bar">
        #{toc_links}
      </div>
      #{blocks}
    </article>
  HTML
end

verify_scores_data!

pages = {
  "index.html"       => ["Overview",          "Can frontier AI models verify and rewrite Shelah's Diamonds into a graduate-readable monograph? 8 AI rewrites, 5 models, 4 blind evaluation rounds.", build_index],
  "rankings.html"    => ["Rankings",          "All four blind evaluation round score tables, Readability vs. Depth trade-off charts, and self-preference bias measurements.", build_rankings],
  "manuscripts.html" => ["PDFs & LaTeX",      "Direct PDF downloads and full LaTeX, Julia, and Ipe sources for all eight AI-generated monographs of Shelah's Diamonds.", build_manuscripts],
  "errata.html"      => ["Errata Audit",      "Cross-model audit matrix covering four published errata in Shelah [Sh:922] and subtle forcing bugs uncovered in Stage 2.", build_errata],
  "lessons.html"     => ["Lessons Learned",   "Empirical findings across two rewrite stages and four blind rounds: second-pass auditing, the 'anything else?' effect, depth vs. readability, and blind judging bias.", build_lessons],
  "workflow.html"    => ["Prompt & Workflow", "Exact prompt.md, multi-pass 'anything else?' rewrite workflow, blind review protocol, and methodological caveats.", build_workflow],
  "reviews.html"     => ["Blind Reviews",     "All 10 verbatim blind referee reports by Claude Opus, GPT Astra, and Gemini Neon across all four evaluation rounds.", build_reviews]
}

pages.each do |filename, (title, desc, body)|
  File.write(File.join(DOCS_DIR, filename), page_shell(filename, title, desc, body))
end

puts "Verified scores.json and built #{pages.size} HTML pages in #{DOCS_DIR}"
