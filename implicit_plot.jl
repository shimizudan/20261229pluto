### A Pluto.jl notebook ###
# v1.1.0

#> [frontmatter]
#> title = "陰関数のグラフ"

using Markdown
using InteractiveUtils

# This Pluto notebook uses @bind for interactivity. When running this notebook outside of Pluto, the following 'mock version' of @bind gives bound variables a default value (instead of an error).
macro bind(def, element)
    #! format: off
    return quote
        local iv = try Base.loaded_modules[Base.PkgId(Base.UUID("6e696c72-6542-2067-7265-42206c756150"), "AbstractPlutoDingetjes")].Bonds.initial_value catch; b -> missing; end
        local el = $(esc(element))
        global $(esc(def)) = Core.applicable(Base.get, el) ? Base.get(el) : iv(el)
        el
    end
    #! format: on
end

# ╔═╡ a1f0c0de-0000-4000-8000-000000000010
using PlutoUI, Unicode

# ╔═╡ a1f0c0de-0000-4000-8000-000000000004
md"""
| | |
|:--|:--|
| 定数 ``a`` | $(@bind a Slider(-5:0.1:5; default=1, show_value=true)) |
| 定数 ``b`` | $(@bind b Slider(-5:0.1:5; default=1, show_value=true)) |
| 表示範囲(中心からの幅) | $(@bind w Slider([1:0.5:10; 12:2:30]; default=5, show_value=true)) |
| 中心の ``x`` 座標 | $(@bind cx Slider(-10:0.5:10; default=0, show_value=true)) |
| 中心の ``y`` 座標 | $(@bind cy Slider(-10:0.5:10; default=0, show_value=true)) |
"""

# ╔═╡ a1f0c0de-0000-4000-8000-000000000007
md"""
## 式の書き方

| 書きたいもの | 入力 |
|:--|:--|
| ``x^2y`` | `x^2y` または `x²y` |
| ``3axy`` | `3axy`(掛け算の `*` は省略できます) |
| ``\dfrac{x}{2y}`` | `x/(2y)`(`x/2y` は ``\frac{x}{2}y`` になります) |
| ``x^{\frac{2}{3}}`` | `x^(2/3)`(``x<0`` では定義されません) |
| ``\lvert x\rvert`` | `abs(x)`(縦棒で囲んでもかまいません) |
| ``\sqrt{x}`` | `sqrt(x)` または `√(x)` |
| 三角関数・指数・対数 | `sin(x)`, `cos(x)`, `tan(x)`, `exp(x)`, `log(x)`(自然対数) |
| 定数 | `a`, `b`(スライダーの値), `pi` または `π`, `e` |

- 関数には必ず括弧をつけます。``\sin^2 x`` は `sin(x)^2` と書きます。
- `=` を省くと「``=0``」とみなします。全角文字で入力してもかまいません。

!!! note "描けない曲線"
	両辺の差 ``F-G`` の**符号が変わる場所**を探して描いています。
	``(x-y)^2=0`` や ``x^2+y^2=0`` のように、符号が変わらずに ``0`` になる図形は表示されません。
"""

# ╔═╡ a1f0c0de-0000-4000-8000-000000000008
md"""
## 考えてみよう

1. `x^2+axy+y^2=3` で ``a`` を動かすと、曲線の種類はどこで変わるでしょうか。
2. `y^2=x^3-3x+b` で ``b`` を動かすと、曲線が2つに分かれるのは ``b`` がどんな範囲のときでしょうか。
3. `x^3+y^3=3axy` で ``a=0`` とすると、どんな図形になるでしょうか。それはなぜでしょうか。
4. `x^2-y^2=a` で ``a`` を正から負へ動かすと、``a=0`` の前後で何が起こるでしょうか。
"""

# ╔═╡ a1f0c0de-0000-4000-8000-000000000009
md"""
## プログラム

ここから下は、ノートブックを動かしているコードです。
"""

# ╔═╡ a1f0c0de-0000-4000-8000-000000000101
# 表示用フォント(BIZ UDPゴシック)。Mac に入っていればそれを、なければ Google Fonts を使う
html"""
<style>
@import url("https://fonts.googleapis.com/css2?family=BIZ+UDGothic:wght@400;700&family=BIZ+UDPGothic:wght@400;700&display=swap");
pluto-output {
	--ud: "BIZ UDPGothic", "BIZ UDPゴシック", "Hiragino Sans", sans-serif;
	--ud-mono: JuliaMono, "BIZ UDGothic", "BIZ UDゴシック", monospace;
}
pluto-output div.markdown,
pluto-output div.markdown :is(h1, h2, h3, p, li, th, td, strong, select),
pluto-output div.admonition .admonition-title {
	font-family: var(--ud) !important;
}
pluto-output div.markdown :is(p, li) { font-size: 17px; line-height: 1.8; }
pluto-output div.markdown :is(th, td) { font-size: 16px; line-height: 1.7; }
pluto-output div.markdown :is(select, input[type="text"]) { font-size: 17px; padding: 3px 6px; }
pluto-output div.markdown :is(code, input[type="text"]) { font-family: var(--ud-mono) !important; }
pluto-output div.markdown :is(th, td) code { font-size: 15px; }
pluto-output div.markdown input[type="text"] { max-width: 100%; box-sizing: border-box; }

/* 公開ページ(操作できない見本)でだけ表示する案内 */
.static-note { display: none; }
pluto-editor.static_preview .static-note { display: block; margin-top: 1em; padding: 0.6em 1em; border: 2px solid #4a7fc1; border-radius: 8px; }
.static-note button { font: inherit; padding: 2px 10px; cursor: pointer; }

/* 2段組み: 左に設定、右に図。画面の幅が狭いときは縦に並べる */
@media screen and (min-width: 1100px) {
	pluto-editor main { max-width: 1120px !important; width: calc(100% - 60px) !important; margin-inline: auto !important; }
	pluto-notebook {
		display: grid !important;
		grid-template-columns: 420px minmax(0, 1fr);
		grid-template-rows: auto auto auto auto 1fr;
		column-gap: 32px;
	}
	pluto-notebook > pluto-cell { grid-column: 1 / -1; min-width: 0; }
	pluto-notebook > :is(pluto-cell[id="a1f0c0de-0000-4000-8000-000000000002"], pluto-cell[id="a1f0c0de-0000-4000-8000-000000000003"], pluto-cell[id="a1f0c0de-0000-4000-8000-000000000004"], pluto-cell[id="a1f0c0de-0000-4000-8000-000000000005"]) { grid-column: 1; }
	pluto-notebook > pluto-cell[id="a1f0c0de-0000-4000-8000-000000000006"] { grid-column: 2; grid-row: 2 / span 4; }
	/* 図のセルの透明なつまみ(幅2000px)が左の設定を覆わないようにする */
	pluto-notebook > pluto-cell[id="a1f0c0de-0000-4000-8000-000000000006"] > pluto-shoulder { --shoulder-width: 32px !important; }
}
</style>
"""

# ╔═╡ a1f0c0de-0000-4000-8000-000000000102
# 公開ページ用の案内(Pluto で動かしているときは表示されない)
static_note = html"""
<div class="static-note">
<p><strong>このページは見本です。式の入力やスライダーは、次のどちらかの方法で使えるようになります。</strong></p>
<ul>
<li><strong>ブラウザーで動かす:</strong> <button onclick="window.open_edit_or_run_popup?.()">起動メニューを開く</button> を押し、「binder」のボタンを選びます。インストールは不要ですが、起動に数分かかります。</li>
<li><strong>自分のパソコンで動かす:</strong> <a href="implicit_plot.jl" download="implicit_plot.jl">ノートブックをダウンロード</a>して、<a href="https://plutojl.org/#install" target="_blank">Julia と Pluto</a> で開きます。</li>
</ul>
</div>
""";

# ╔═╡ a1f0c0de-0000-4000-8000-000000000001
md"""
# 陰関数のグラフ

``x^2+y^2=4`` のように、``x`` と ``y`` の関係式 ``F(x,y)=G(x,y)`` で表される曲線を描きます。
下の入力欄に式を書くと、すぐにグラフが変わります。

$(static_note)
"""

# ╔═╡ a1f0c0de-0000-4000-8000-000000000011
examples = [
	"x^2+y^2=4" => "円",
	"x^2/9+y^2/4=1" => "楕円",
	"x^2-y^2=a" => "双曲線(a を動かす)",
	"x^2+axy+y^2=3" => "傾いた2次曲線(a を動かす)",
	"y^2=x^3-3x+b" => "楕円曲線(b を動かす)",
	"x^3+y^3=3axy" => "デカルトの葉線(a を動かす)",
	"(x^2+y^2)^2=8(x^2-y^2)" => "レムニスケート",
	"(x^2+y^2)^2-8(x^2-y^2)=b" => "カッシーニの卵形線(b を動かす)",
	"|x|^(2/3)+|y|^(2/3)=4^(2/3)" => "アステロイド",
	"(x^2+y^2-1)^3=x^2y^3" => "ハート",
	"y=tan(x)" => "y = tan x",
	"sin(x)+sin(2y)=cos(xy)" => "不思議な模様",
]

# ╔═╡ a1f0c0de-0000-4000-8000-000000000002
md"""
**例から選ぶ** $(@bind preset Select(examples))
"""

# ╔═╡ a1f0c0de-0000-4000-8000-000000000003
md"""
**式を入力** $(@bind input TextField(50; default=preset))
"""

# ╔═╡ a1f0c0de-0000-4000-8000-000000000012
# 使える関数。定義されない値は NaN にして、エラーで止まらないようにする
const FUNCTIONS = Dict{String,Function}(
	"sin" => t -> isfinite(t) ? sin(t) : NaN,
	"cos" => t -> isfinite(t) ? cos(t) : NaN,
	"tan" => t -> isfinite(t) ? tan(t) : NaN,
	"exp" => exp, "abs" => abs,
	"log" => t -> t > 0 ? log(t) : NaN,
	"sqrt" => t -> t >= 0 ? sqrt(t) : NaN,
)

# ╔═╡ a1f0c0de-0000-4000-8000-000000000014
# 四則・累乗・登録した関数だけでできた式であることを確かめる
function check(ex)
	ok = ex isa Real || ex isa Symbol ||
		(ex isa Expr && ex.head == :call && length(ex.args) >= 2 &&
		(ex.args[1] in (:+, :-, :*, :/, :^) || haskey(FUNCTIONS, string(ex.args[1]))))
	ok || error("式を読み取れません。括弧の数や演算記号を確かめてください。")
	ex isa Expr && foreach(check, ex.args[2:end])
end

# ╔═╡ a1f0c0de-0000-4000-8000-000000000013
"""
入力文字列を記号の列に分け、省略された掛け算を補って Julia の式にする。
`x^2y` は `x^2*y`、`3axy` は `3*a*x*y` になる。
"""
function parse_side(s)
	out = IOBuffer()
	bars = 0          # 開いている | の数
	value = false     # 直前が「値の終わり」か
	i = firstindex(s)
	times() = value && print(out, " * ")
	while i <= lastindex(s)
		ch = s[i]
		rest = SubString(s, i)
		if isspace(ch)
			i = nextind(s, i)
		elseif (m = match(r"^(\d+(\.\d+)?|\.\d+)", rest)) !== nothing
			times(); print(out, startswith(m.match, ".") ? "0" : "", m.match)
			value = true; i += ncodeunits(m.match)
		elseif (m = match(r"^(sin|cos|tan|exp|log|ln|sqrt|abs|√)\s*", rest)) !== nothing
			name = m[1] == "ln" ? "log" : m[1] == "√" ? "sqrt" : m[1]
			i += ncodeunits(m.match)
			(i <= lastindex(s) && s[i] == '(') || error("関数 $name のあとには括弧が必要です。例: $name(x)")
			times(); print(out, name, "("); value = false; i += 1
		elseif (m = match(r"^(pi|π|[xyabe])", rest)) !== nothing
			times(); print(out, m.match == "π" ? "pi" : m.match)
			value = true; i += ncodeunits(m.match)
		elseif ch == '('
			times(); print(out, "("); value = false; i += 1
		elseif ch == ')'
			print(out, ")"); value = true; i += 1
		elseif ch == '|'
			if value && bars > 0
				print(out, ")"); bars -= 1
			else
				times(); print(out, "abs("); bars += 1; value = false
			end
			i += 1
		elseif ch in "+-*/^"
			print(out, " ", ch, " "); value = false; i += 1
		else
			error("「$ch」は使えません。使える文字は x, y, a, b, e, π と、式の書き方の表にある関数です。")
		end
	end
	value || error("式が途中で終わっているか、空になっています。")
	bars == 0 || error("絶対値の記号 | の数が合っていません。")
	ex = try
		Meta.parse(String(take!(out)))
	catch
		error("式を読み取れません。括弧の数や演算記号を確かめてください。")
	end
	check(ex)
	ex
end

# ╔═╡ a1f0c0de-0000-4000-8000-000000000015
"""
方程式を `(左辺, 右辺)` にする。読み取れないときは説明の文字列を返す。
"""
function parse_equation(str)
	s = replace(str, '²' => "^2", '³' => "^3")
	s = Unicode.normalize(s; compat=true)   # 全角 → 半角
	s = replace(s, '−' => '-', '–' => '-', 'ー' => '-', '×' => '*', '·' => '*', '・' => '*', '÷' => '/')
	s = replace(lowercase(s), "**" => "^")
	occursin(r"[<>≤≥≦≧]", s) && return "不等式には対応していません。= を使った式を入力してください。"
	sides = split(s, '=')
	length(sides) > 2 && return "= は1つだけにしてください。"
	try
		lhs = parse_side(String(sides[1]))
		rhs = length(sides) == 2 ? parse_side(String(sides[2])) : 0
		(lhs, rhs)
	catch err
		err isa ErrorException ? err.msg : rethrow()
	end
end

# ╔═╡ a1f0c0de-0000-4000-8000-000000000016
equation = parse_equation(input)

# ╔═╡ a1f0c0de-0000-4000-8000-000000000017
# 式を配列のまま計算する(eval は使わない)
begin
	evaluate(ex::Real, env) = Float64(ex)
	evaluate(ex::Symbol, env) = env[ex]
	function evaluate(ex::Expr, env)
		op = ex.args[1]
		v = [evaluate(t, env) for t in ex.args[2:end]]
		op == :+ && return reduce((p, q) -> p .+ q, v)
		op == :* && return reduce((p, q) -> p .* q, v)
		op == :- && return length(v) == 1 ? .-v[1] : v[1] .- v[2]
		op == :/ && return v[1] ./ v[2]
		op == :^ && return power.(v[1], v[2])
		FUNCTIONS[string(op)].(v[1])
	end
	power(p, q) = p < 0 && !isinteger(q) ? NaN : p^q
end

# ╔═╡ a1f0c0de-0000-4000-8000-000000000103
"""
線分の集まりを、座標軸と目盛りのついた SVG の図にする。
"""
function draw_curve(xs, ys, x0, x1, y0, y1)
	left, top, len = 50, 12, 520                      # 図の枠の位置と大きさ
	px(x) = round(left + (x - x0) / (x1 - x0) * len; digits=1)
	py(y) = round(top + (y1 - y) / (y1 - y0) * len; digits=1)
	# 目盛りの間隔は 1, 2, 5 × 10ⁿ から選ぶ
	unit = 10.0^floor(log10((x1 - x0) / 5))
	step = unit * first(m for m in (1, 2, 5, 10) if (x1 - x0) / (m * unit) <= 10)
	ticks(lo, hi) = [k * step for k in ceil(Int, lo / step - 1e-9):floor(Int, hi / step + 1e-9)]
	label(v) = replace(isinteger(round(v; digits=6)) ? string(round(Int, v)) : string(round(v; digits=6)), "-" => "−")
	line(xa, ya, xb, yb, style) = """<line x1="$xa" y1="$ya" x2="$xb" y2="$yb" $style/>"""

	io = IOBuffer()
	print(io, """<svg viewBox="0 0 590 580" style="width:100%;max-width:600px;display:block;background:white" role="img" aria-label="曲線のグラフ" font-family="'BIZ UDPGothic','BIZ UDPゴシック',sans-serif" font-size="15" fill="#333">""")
	print(io, """<defs><clipPath id="frame"><rect x="$left" y="$top" width="$len" height="$len"/></clipPath></defs>""")
	for v in ticks(x0, x1)
		print(io, line(px(v), top, px(v), top + len, abs(v) < step / 2 ? "stroke=\"#666\" stroke-width=\"1.3\"" : "stroke=\"#e2e2e2\""))
		print(io, """<text x="$(px(v))" y="$(top + len + 20)" text-anchor="middle">$(label(v))</text>""")
	end
	for v in ticks(y0, y1)
		print(io, line(left, py(v), left + len, py(v), abs(v) < step / 2 ? "stroke=\"#666\" stroke-width=\"1.3\"" : "stroke=\"#e2e2e2\""))
		print(io, """<text x="$(left - 8)" y="$(py(v) + 5)" text-anchor="end">$(label(v))</text>""")
	end
	print(io, """<path clip-path="url(#frame)" fill="none" stroke="royalblue" stroke-width="2.5" stroke-linecap="round" d=\"""")
	for k in 1:3:length(xs)
		print(io, "M", px(xs[k]), " ", py(ys[k]), "L", px(xs[k+1]), " ", py(ys[k+1]))
	end
	print(io, """"/><rect x="$left" y="$top" width="$len" height="$len" fill="none" stroke="#333"/>""")
	print(io, """<text x="$(left + len / 2)" y="$(top + len + 42)" text-anchor="middle" font-style="italic" font-family="serif" font-size="19">x</text>""")
	print(io, """<text x="12" y="$(top + len / 2 + 5)" text-anchor="middle" font-style="italic" font-family="serif" font-size="19">y</text>""")
	isempty(xs) && print(io, """<text x="$(left + len / 2)" y="$(top + 40)" text-anchor="middle" font-size="18" fill="#b04000">この範囲に曲線は見つかりません</text>""")
	print(io, "</svg>")
	HTML(String(take!(io)))
end

# ╔═╡ a1f0c0de-0000-4000-8000-000000000018
"""
曲線 `左辺 = 右辺` を短い線分の集まりとして求める(マーチングスクエア法)。

格子の辺の両端で F の符号が違えば、二分法で交点を求める。
tan x や 1/x のように、符号が変わっても 0 にならない場所(漸近線)は除く。
"""
function implicit_curve((lhs, rhs), x0, x1, y0, y1; a, b, n=400)
	F(X, Y) = begin
		env = Dict{Symbol,Any}(:x => X, :y => Y, :a => Float64(a), :b => Float64(b),
			:pi => Float64(π), :e => Float64(ℯ))
		zero(X) .+ evaluate(lhs, env) .- evaluate(rhs, env)
	end
	# 格子点が曲線にぴったり重ならないよう、範囲の外側へ少しだけずらす
	dx, dy = (x1 - x0) / n, (y1 - y0) / n
	xs = range(x0 - 0.317dx, x1 + 0.419dx; length=n + 1)
	ys = range(y0 - 0.273dy, y1 + 0.461dy; length=n + 1)
	X = [x for x in xs, _ in ys]
	Y = [y for _ in xs, y in ys]
	Z = F(X, Y)

	# 辺 P-Q 上の交点。なければ NaN
	function crossings(Xp, Yp, Zp, Xq, Yq, Zq)
		Cx, Cy = fill(NaN, size(Zp)), fill(NaN, size(Zp))
		k = findall(isfinite.(Zp) .& isfinite.(Zq) .& ((Zp .>= 0) .!= (Zq .>= 0)))
		isempty(k) && return Cx, Cy
		px, py, qx, qy, positive = Xp[k], Yp[k], Xq[k], Yq[k], Zp[k] .>= 0
		mx, my = px, py
		for _ in 1:40
			mx, my = (px .+ qx) ./ 2, (py .+ qy) ./ 2
			same = (F(mx, my) .>= 0) .== positive
			px, py = ifelse.(same, mx, px), ifelse.(same, my, py)
			qx, qy = ifelse.(same, qx, mx), ifelse.(same, qy, my)
		end
		isroot = abs.(F(mx, my)) .<= 0.01 .* max.(abs.(Zp[k]), abs.(Zq[k]))
		Cx[k] .= ifelse.(isroot, mx, NaN)
		Cy[k] .= ifelse.(isroot, my, NaN)
		Cx, Cy
	end
	H = @views crossings(X[1:end-1, :], Y[1:end-1, :], Z[1:end-1, :], X[2:end, :], Y[2:end, :], Z[2:end, :])
	V = @views crossings(X[:, 1:end-1], Y[:, 1:end-1], Z[:, 1:end-1], X[:, 2:end], Y[:, 2:end], Z[:, 2:end])

	px, py = Float64[], Float64[]
	segment(P, Q) = (append!(px, (P[1], Q[1], NaN)); append!(py, (P[2], Q[2], NaN)))
	for j in 1:n, i in 1:n
		bottom, top = (H[1][i, j], H[2][i, j]), (H[1][i, j+1], H[2][i, j+1])
		left, right = (V[1][i, j], V[2][i, j]), (V[1][i+1, j], V[2][i+1, j])
		found = filter(P -> !isnan(P[1]), (bottom, right, top, left))
		if length(found) == 2
			segment(found...)
		elseif length(found) == 4
			# 4辺すべてと交わるときは、中央の符号でつなぎ方を決める
			center = F([(xs[i] + xs[i+1]) / 2], [(ys[j] + ys[j+1]) / 2])[1]
			if (center >= 0) == (Z[i, j] >= 0)
				segment(bottom, right); segment(top, left)
			else
				segment(bottom, left); segment(top, right)
			end
		end
	end
	px, py
end

# ╔═╡ a1f0c0de-0000-4000-8000-000000000006
if equation isa String
	nothing
else
	draw_curve(implicit_curve(equation, cx - w, cx + w, cy - w, cy + w; a, b)..., cx - w, cx + w, cy - w, cy + w)
end

# ╔═╡ a1f0c0de-0000-4000-8000-000000000019
# 読み取った式を数式として表示するための変換
begin
	to_latex((lhs, rhs)::Tuple) = tex(lhs) * " = " * tex(rhs)
	tex(ex::Real) = string(ex)
	tex(ex::Symbol) = ex == :pi ? "\\pi" : string(ex)
	function tex(ex::Expr)
		op, args = ex.args[1], ex.args[2:end]
		op == :+ && return join([k == 1 ? tex(t) : paren(t, 1.5) for (k, t) in enumerate(args)], " + ")
		op == :- && return length(args) == 1 ? "-" * paren(args[1], 2) : tex(args[1]) * " - " * paren(args[2], 2)
		op == :/ && return "\\frac{$(tex(args[1]))}{$(tex(args[2]))}"
		op == :^ && return "{$(paren(args[1], 4))}^{$(tex(args[2]))}"
		if op == :*
			out = paren(args[1], 2)
			for t in args[2:end]
				u = paren(t, 2)
				out *= (isdigit(first(lstrip(u, '{'))) ? " \\cdot " : " ") * u
			end
			return out
		end
		op == :abs && return "\\left|$(tex(args[1]))\\right|"
		op == :sqrt && return "\\sqrt{$(tex(args[1]))}"
		op == :exp && return "e^{$(tex(args[1]))}"
		"\\$op\\left($(tex(args[1]))\\right)"
	end
	# 優先順位が min より低い式には括弧をつける
	paren(ex, min) = level(ex) < min ? "\\left($(tex(ex))\\right)" : tex(ex)
	level(ex) = 5
	function level(ex::Expr)
		op = ex.args[1]
		op == :- && length(ex.args) == 2 && return 1
		op == :+ ? 1.7 : op == :- ? 1.7 : op == :* ? 2 : op == :/ ? 3 : op in (:^, :exp) ? 3 : op == :abs ? 5 : 3.5
	end
end

# ╔═╡ a1f0c0de-0000-4000-8000-000000000005
if equation isa String
	Markdown.MD(Markdown.Admonition("warning", "式を確認してください", [Markdown.Paragraph([equation])]))
else
	Markdown.MD(Markdown.LaTeX(to_latex(equation)))
end

# ╔═╡ 00000000-0000-0000-0000-000000000001
PLUTO_PROJECT_TOML_CONTENTS = """
[deps]
PlutoUI = "7f904dfe-b85e-4ff6-b463-dae2292396a8"
Unicode = "4ec0a83e-493e-50e2-b9ac-8f72acf5a8f5"

[compat]
PlutoUI = "~0.7.83"
"""

# ╔═╡ 00000000-0000-0000-0000-000000000002
PLUTO_MANIFEST_TOML_CONTENTS = """
# This file is machine-generated - editing it directly is not advised

julia_version = "1.13.6"
manifest_format = "2.1"
project_hash = "752be0e6e21294b155df1340b6445a4b0e50c824"

[[deps.AbstractPlutoDingetjes]]
git-tree-sha1 = "e71ee7b4aa06b045259a7d6101e1cb45ad140bce"
registries = "General"
uuid = "6e696c72-6542-2067-7265-42206c756150"
version = "1.4.1"

[[deps.ArgTools]]
uuid = "0dad84c5-d112-42e6-8d28-ef12dabb789f"
version = "1.1.2"

[[deps.Artifacts]]
uuid = "56f22d72-fd6d-98f1-02f0-08ddc0907c33"
version = "1.11.0"

[[deps.Base64]]
uuid = "2a0f44e3-6c83-55bd-87e4-b1978d98bd5f"
version = "1.11.0"

[[deps.ColorTypes]]
deps = ["FixedPointNumbers", "Random"]
git-tree-sha1 = "af523e59de94de05b9b367a2ca4d63233aacd222"
registries = "General"
uuid = "3da002f7-5984-5a60-b8a6-cbb66c0b333f"
version = "0.12.5"
weakdeps = ["StyledStrings"]

    [deps.ColorTypes.extensions]
    StyledStringsExt = "StyledStrings"

[[deps.CompilerSupportLibraries_jll]]
deps = ["Artifacts", "Libdl"]
uuid = "e66e0078-7015-5450-92f7-15fbd957f2ae"
version = "1.5.5+2"

[[deps.Dates]]
deps = ["Printf"]
uuid = "ade2ca70-3891-5945-98fb-dc099432e06a"
version = "1.11.0"

[[deps.Downloads]]
deps = ["ArgTools", "FileWatching", "LibCURL", "NetworkOptions"]
uuid = "f43a241f-c20a-4ad4-852c-f6b1247861c6"
version = "1.7.1"

[[deps.FileWatching]]
uuid = "7b1f6079-737a-58dc-b8bc-7a2ca5c1b5ee"
version = "1.11.0"

[[deps.FixedPointNumbers]]
deps = ["Random", "Statistics"]
git-tree-sha1 = "59af96b98217c6ef4ae0dfe065ac7c20831d1a84"
registries = "General"
uuid = "53c48c17-4a7d-5ca2-90c5-79b7896eea93"
version = "0.8.6"

[[deps.Hyperscript]]
deps = ["Test"]
git-tree-sha1 = "179267cfa5e712760cd43dcae385d7ea90cc25a4"
registries = "General"
uuid = "47d2ed2b-36de-50cf-bf87-49c2cf4b8b91"
version = "0.0.5"

[[deps.HypertextLiteral]]
deps = ["Tricks"]
git-tree-sha1 = "d1a86724f81bcd184a38fd284ce183ec067d71a0"
registries = "General"
uuid = "ac1192a8-f4b3-4bfe-ba22-af5b92cd3ab2"
version = "1.0.0"

[[deps.IOCapture]]
deps = ["Logging", "Random"]
git-tree-sha1 = "0ee181ec08df7d7c911901ea38baf16f755114dc"
registries = "General"
uuid = "b5f81e59-6552-4d32-b1f0-c071b021bf89"
version = "1.0.0"

[[deps.InteractiveUtils]]
deps = ["Markdown"]
uuid = "b77e0a4c-d291-57a0-90e8-8db25a27a240"
version = "1.11.0"

[[deps.JuliaSyntaxHighlighting]]
deps = ["StyledStrings"]
uuid = "ac6e5ff7-fb65-4e79-a425-ec3bc9c03011"
version = "1.12.0"

[[deps.LibCURL]]
deps = ["LibCURL_jll", "MozillaCACerts_jll"]
uuid = "b27032c2-a3e7-50c8-80cd-2d36dbcbfd21"
version = "1.0.0"

[[deps.LibCURL_jll]]
deps = ["Artifacts", "CompilerSupportLibraries_jll", "LibSSH2_jll", "Libdl", "OpenSSL_jll", "Zlib_jll", "Zstd_jll", "nghttp2_jll"]
uuid = "deac9b47-8bc7-5906-a0fe-35ac56dc84c0"
version = "8.24.0+0"

[[deps.LibSSH2_jll]]
deps = ["Artifacts", "CompilerSupportLibraries_jll", "Libdl", "OpenSSL_jll", "Zlib_jll"]
uuid = "29816b5a-b9ab-546f-933c-edad1886dfa8"
version = "1.11.104+0"

[[deps.Libdl]]
uuid = "8f399da3-3557-5675-b5ff-fb832c97cbdb"
version = "1.11.0"

[[deps.LinearAlgebra]]
deps = ["Libdl", "OpenBLAS_jll", "libblastrampoline_jll"]
uuid = "37e2e46d-f89d-539d-b4ee-838fcccc9c8e"
version = "1.13.0"

[[deps.Logging]]
uuid = "56ddb016-857b-54e1-b83d-db4d58db5568"
version = "1.11.0"

[[deps.MIMEs]]
git-tree-sha1 = "c64d943587f7187e751162b3b84445bbbd79f691"
registries = "General"
uuid = "6c6e2e6c-3030-632d-7369-2d6c69616d65"
version = "1.1.0"

[[deps.Markdown]]
deps = ["Base64", "JuliaSyntaxHighlighting", "StyledStrings"]
uuid = "d6f4376e-aef5-505a-96c1-9c027394607a"
version = "1.11.0"

[[deps.MozillaCACerts_jll]]
uuid = "14a3606d-f60d-562e-9121-12d972cd8159"
version = "2026.12.3"

[[deps.NetworkOptions]]
uuid = "ca575930-c2e3-43a9-ace4-1e988b2c1908"
version = "1.3.0"

[[deps.OpenBLAS_jll]]
deps = ["Artifacts", "CompilerSupportLibraries_jll", "Libdl"]
uuid = "4536629a-c528-5b80-bd46-f80d51c5b363"
version = "0.3.30+1"

[[deps.OpenSSL_jll]]
deps = ["Artifacts", "Libdl"]
uuid = "458c3c95-2e84-50aa-8efc-19380b2a3a95"
version = "3.5.1001+0"

[[deps.PlutoUI]]
deps = ["AbstractPlutoDingetjes", "Base64", "ColorTypes", "Dates", "Downloads", "FixedPointNumbers", "Hyperscript", "HypertextLiteral", "IOCapture", "InteractiveUtils", "Logging", "MIMEs", "Markdown", "Random", "Reexport", "URIs", "UUIDs"]
git-tree-sha1 = "e189d0623e7ce9c37389bac17e80aac3b0302e75"
registries = "General"
uuid = "7f904dfe-b85e-4ff6-b463-dae2292396a8"
version = "0.7.83"

[[deps.Printf]]
deps = ["Unicode"]
uuid = "de0858da-6303-5e67-8744-51eddeeeb8d7"
version = "1.11.0"

[[deps.Random]]
deps = ["SHA"]
uuid = "9a3f8284-a2c9-5f02-9a11-845980a1fd5c"
version = "1.11.0"

[[deps.Reexport]]
git-tree-sha1 = "45e428421666073eab6f2da5c9d310d99bb12f9b"
registries = "General"
uuid = "189a3867-3050-52da-a836-e630ba90ab69"
version = "1.2.2"

[[deps.SHA]]
uuid = "ea8e919c-243c-51af-8825-aaa63cd721ce"
version = "1.0.0"

[[deps.Serialization]]
uuid = "9e88b42a-f829-5b0c-bbe9-9e923198166b"
version = "1.11.0"

[[deps.Statistics]]
deps = ["LinearAlgebra"]
git-tree-sha1 = "e2b53ce13a53367e96601081e33d34746b571bad"
registries = "General"
uuid = "10745b16-79ce-11e8-11f9-7d13ad32a3b2"
version = "1.11.5"

    [deps.Statistics.extensions]
    SparseArraysExt = ["SparseArrays"]

    [deps.Statistics.weakdeps]
    SparseArrays = "2f01184e-e22b-5df5-ae63-d93ebab69eaf"

[[deps.StyledStrings]]
uuid = "f489334b-da3d-4c2e-b8f0-e476e12c162b"
version = "1.11.0"

[[deps.Test]]
deps = ["InteractiveUtils", "Logging", "Random", "Serialization"]
uuid = "8dfed614-e22c-5e08-85e1-65c5234f0b40"
version = "1.11.0"

[[deps.Tricks]]
git-tree-sha1 = "311349fd1c93a31f783f977a71e8b062a57d4101"
registries = "General"
uuid = "410a4b4d-49e4-4fbc-ab6d-cb71b17b3775"
version = "0.1.13"

[[deps.URIs]]
deps = ["Serialization"]
git-tree-sha1 = "0a90f22045ab5e6a76b04698c74588ccd96de0a8"
registries = "General"
uuid = "5c2747f8-b7ea-4ff2-ba2e-563bfd36b1d4"
version = "1.8.1"

[[deps.UUIDs]]
deps = ["Random", "SHA"]
uuid = "cf7118a7-6976-5b1a-9a39-7adc72f591a4"
version = "1.11.0"

[[deps.Unicode]]
uuid = "4ec0a83e-493e-50e2-b9ac-8f72acf5a8f5"
version = "1.11.0"

[[deps.Zlib_jll]]
deps = ["Libdl"]
uuid = "83775a58-1f1d-513f-b197-d71354ab007a"
version = "1.4.0+0"

[[deps.Zstd_jll]]
deps = ["CompilerSupportLibraries_jll", "Libdl"]
uuid = "3161d3a3-bdf6-5164-811a-617609db77b4"
version = "1.6.0+1"

[[deps.libblastrampoline_jll]]
deps = ["Artifacts", "Libdl"]
uuid = "8e850b90-86db-534c-a0d3-1478176c7d93"
version = "5.15.0+0"

[[deps.nghttp2_jll]]
deps = ["Artifacts", "CompilerSupportLibraries_jll", "Libdl"]
uuid = "8e850ede-7688-5339-a07c-302acd2aaf8d"
version = "1.72.0+0"

[registries.General]
url = "https://github.com/JuliaRegistries/General.git"
uuid = "23338594-aafe-5451-b93e-139f81909106"
"""

# ╔═╡ Cell order:
# ╟─a1f0c0de-0000-4000-8000-000000000001
# ╟─a1f0c0de-0000-4000-8000-000000000002
# ╟─a1f0c0de-0000-4000-8000-000000000003
# ╟─a1f0c0de-0000-4000-8000-000000000004
# ╟─a1f0c0de-0000-4000-8000-000000000005
# ╟─a1f0c0de-0000-4000-8000-000000000006
# ╟─a1f0c0de-0000-4000-8000-000000000007
# ╟─a1f0c0de-0000-4000-8000-000000000008
# ╟─a1f0c0de-0000-4000-8000-000000000009
# ╠═a1f0c0de-0000-4000-8000-000000000010
# ╟─a1f0c0de-0000-4000-8000-000000000101
# ╟─a1f0c0de-0000-4000-8000-000000000102
# ╟─a1f0c0de-0000-4000-8000-000000000011
# ╟─a1f0c0de-0000-4000-8000-000000000012
# ╟─a1f0c0de-0000-4000-8000-000000000013
# ╟─a1f0c0de-0000-4000-8000-000000000014
# ╟─a1f0c0de-0000-4000-8000-000000000015
# ╠═a1f0c0de-0000-4000-8000-000000000016
# ╟─a1f0c0de-0000-4000-8000-000000000017
# ╟─a1f0c0de-0000-4000-8000-000000000103
# ╟─a1f0c0de-0000-4000-8000-000000000018
# ╟─a1f0c0de-0000-4000-8000-000000000019
# ╟─00000000-0000-0000-0000-000000000001
# ╟─00000000-0000-0000-0000-000000000002
