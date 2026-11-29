export type FormulaTabId = 'all' | '01040064' | '01040012' | '01140071' | '02340117';

export interface FormulaCard {
  id: string;
  courseId: Exclude<FormulaTabId, 'all'>;
  categoryHe: string;
  titleHe: string;
  bodyMd: string;
  copySnippet: string;
  tags: string[];
}

export const FORMULA_TABS: Array<{
  id: FormulaTabId;
  labelHe: string;
  code?: string;
}> = [
  { id: 'all', labelHe: 'הכל' },
  { id: '01040064', labelHe: 'אלגברה 1מ1', code: '01040064' },
  { id: '01040012', labelHe: 'חדו״א 1ת׳', code: '01040012' },
  { id: '01140071', labelHe: 'פיזיקה 1מ׳', code: '01140071' },
  { id: '02340117', labelHe: 'מדמ״ח C99', code: '02340117' },
];

export const TECHNION_FORMULA_CARDS: FormulaCard[] = [
  // ================= ALGEBRA 1M1 (01040064) =================
  {
    id: 'alg-complex-demoivre',
    courseId: '01040064',
    categoryHe: 'מספרים מרוכבים',
    titleHe: 'הצגה קוטבית, אוילר, דה-מואבר ושורשים מסדר n',
    bodyMd: `$$z = a + bi = r(\\cos\\theta + i\\sin\\theta) = r e^{i\\theta}, \\quad r = |z| = \\sqrt{a^2+b^2}$$
- **דה-מואבר:** $z^n = r^n e^{in\\theta} = r^n(\\cos n\\theta + i\\sin n\\theta)$
- **שורשים מסדר $n$:** $w_k = \\sqrt[n]{r}\\,e^{i\\frac{\\theta + 2\\pi k}{n}},\\quad k = 0,1,\\dots,n-1$`,
    copySnippet: 'z = r e^{i\\theta}, \\quad w_k = r^{1/n} e^{i(\\theta + 2\\pi k)/n}',
    tags: ['complex', 'מרוכבים', 'דה מואבר', 'אוילר', 'שורשים', 'euler'],
  },
  {
    id: 'alg-rank-nullity',
    courseId: '01040064',
    categoryHe: 'מרחבים והעתקות לינאריות',
    titleHe: 'משפט הדרגה (Rank-Nullity) ומשפט הממדים לסכום מרחבים',
    bodyMd: `עבור העתקה לינארית $T: V \\to W$ ($\\dim V < \\infty$):
$$\\dim V = \\dim(\\ker T) + \\dim(\\text{Im}\\,T) = \\text{nullity}(T) + \\text{rank}(T)$$
עבור תתי-מרחבים $U, W \\subseteq V$:
$$\\dim(U + W) = \\dim U + \\dim W - \\dim(U \\cap W)$$`,
    copySnippet: '\\dim V = \\dim(\\ker T) + \\dim(\\text{Im}\\,T)',
    tags: ['rank', 'nullity', 'דרגה', 'גרעין', 'תמונה', 'ממד', 'ker', 'im'],
  },
  {
    id: 'alg-det-cramer',
    courseId: '01040064',
    categoryHe: 'דטרמיננטות ומטריצות',
    titleHe: 'תכונות דטרמיננטה, מטריצה הפיכה ונוסחת קרמר',
    bodyMd: `- $\\det(AB) = \\det(A)\\det(B)$, $\\quad \\det(A^T) = \\det(A)$, $\\quad \\det(\\alpha A_{n\\times n}) = \\alpha^n \\det(A)$
- $A$ הפיכה $\\iff \\det(A) \\neq 0$, ואז $\\det(A^{-1}) = \\frac{1}{\\det A}$ ו-$A^{-1} = \\frac{1}{\\det A}\\operatorname{adj}(A)$
- **קרמר:** $x_i = \\frac{\\det(A_i)}{\\det(A)}$ (החלפת עמודה $i$ בווקטור $b$)`,
    copySnippet: '\\det(AB) = \\det(A)\\det(B), \\quad A^{-1} = \\frac{1}{\\det A}\\operatorname{adj}(A)',
    tags: ['determinant', 'דטרמיננטה', 'קרמר', 'הפיכה', 'adj'],
  },
  {
    id: 'alg-eigen-diag',
    courseId: '01040064',
    categoryHe: 'ערכים עצמיים ולכסון',
    titleHe: 'פולינום אופייני, לכסון, עקבה ודטרמיננטה',
    bodyMd: `$$p_A(\\lambda) = \\det(\\lambda I - A) = 0, \\quad A\\vec{v} = \\lambda\\vec{v}\\;(\\vec{v}\\neq\\vec{0})$$
- **עקבה ודטרמיננטה:** $\\operatorname{tr}(A) = \\sum \\lambda_i$, $\\quad \\det(A) = \\prod \\lambda_i$
- **קריטריון לכסון:** $A = PDP^{-1} \\iff$ לכל ע״ע מתקיים ריבוי גיאומטרי $=$ ריבוי אלגברי ($\\dim\\ker(\\lambda I - A) = m_a(\\lambda)$) ו-$p_A$ מתפרק לגורמים לינאריים
- **חזקות:** $A^k = P D^k P^{-1}$`,
    copySnippet: 'p_A(\\lambda) = \\det(\\lambda I - A), \\quad A = PDP^{-1}',
    tags: ['eigenvalue', 'ערכים עצמיים', 'לכסון', 'פולינום אופייני', 'trace'],
  },
  {
    id: 'alg-inner-gs-spectral',
    courseId: '01040064',
    categoryHe: 'מכפלה פנימית, גרם-שמידט וספקטרום',
    titleHe: 'קושי-שוורץ, גרם-שמידט, הטלה אורתוגונלית ומשפט הספקטרום',
    bodyMd: `- **קושי-שוורץ:** $|\\langle u, v \\rangle| \\le \\|u\\|\\|v\\|$
- **גרם-שמידט:** $u_k = v_k - \\sum_{j=1}^{k-1} \\frac{\\langle v_k, u_j\\rangle}{\\|u_j\\|^2} u_j$, $\\quad e_k = \\frac{u_k}{\\|u_k\\|}$
- **משפט הספקטרום (ממשי):** $A = A^T \\iff A = Q D Q^T$ עם $Q^T Q = I$ וכל הע״ע ממשיים
- **ריבועים פחותים (Least Squares):** $A^T A \\hat{x} = A^T b$`,
    copySnippet: 'u_k = v_k - \\sum_{j=1}^{k-1} \\frac{\\langle v_k, u_j\\rangle}{\\|u_j\\|^2} u_j',
    tags: ['gram schmidt', 'גרם שמידט', 'אורתוגונלי', 'ספקטרום', 'קושי שוורץ', 'הטלה', 'least squares'],
  },
  {
    id: 'alg-svd',
    courseId: '01040064',
    categoryHe: 'השלמת פער 1מ1 (ALG-07)',
    titleHe: 'פירוק לערכים סינגולריים (SVD)',
    bodyMd: `לכל מטריצה $A \\in \\mathbb{R}^{m\\times n}$ קיים פירוק:
$$A = U \\Sigma V^T$$
כאשר $U \\in \\mathbb{R}^{m\\times m}, V \\in \\mathbb{R}^{n\\times n}$ אורתוגונליות, והערכים הסינגולריים $\\sigma_i = \\sqrt{\\lambda_i(A^T A)} \\ge 0$ (מסודרים בסדר יורד), עמודות $V$ הן ו״ע של $A^T A$, ועמודות $U$ הן $u_i = \\frac{1}{\\sigma_i} A v_i$.`,
    copySnippet: 'A = U \\Sigma V^T, \\quad \\sigma_i = \\sqrt{\\lambda_i(A^T A)}',
    tags: ['svd', 'סינגולרי', 'פער', 'alg-07'],
  },

  // ================= CALCULUS 1T (01040012) =================
  {
    id: 'calc-limits',
    courseId: '01040012',
    categoryHe: 'גבולות וסדרות',
    titleHe: 'הגדרת ε-δ וגבולות מרכזיים',
    bodyMd: `$$\\lim_{x\\to x_0} f(x) = L \\iff \\forall\\varepsilon>0\\;\\exists\\delta>0:\\; 0<|x-x_0|<\\delta \\implies |f(x)-L|<\\varepsilon$$
- $\\lim_{x\\to 0}\\frac{\\sin x}{x} = 1$, $\\quad \\lim_{x\\to 0}\\frac{1-\\cos x}{x^2} = \\frac{1}{2}$, $\\quad \\lim_{x\\to 0}\\frac{e^x - 1}{x} = 1$, $\\quad \\lim_{x\\to 0}\\frac{\\ln(1+x)}{x} = 1$
- $\\lim_{n\\to\\infty}\\left(1 + \\frac{a}{n}\\right)^n = e^a$, $\\quad \\lim_{n\\to\\infty}\\sqrt[n]{n} = 1$, $\\quad \\lim_{n\\to\\infty}\\frac{a^n}{n!} = 0$`,
    copySnippet: '\\lim_{x\\to 0}\\frac{\\sin x}{x} = 1, \\quad \\lim_{n\\to\\infty}\\left(1 + \\frac{a}{n}\\right)^n = e^a',
    tags: ['גבול', 'limit', 'epsilon', 'delta', 'אפסילון', 'דלתא', 'סדרות', 'e'],
  },
  {
    id: 'calc-mvt-lhopital',
    courseId: '01040012',
    categoryHe: 'נגזרות ומשפטי ערך ביניים',
    titleHe: 'רול, לגראנז׳ (MVT), קושי, כלל לופיטל ונגזרת פונקציה הפוכה',
    bodyMd: `- **לגראנז׳ (MVT):** $f$ רציפה ב-$[a,b]$ וגזירה ב-$(a,b) \\implies \\exists c\\in(a,b):\\; f'(c) = \\frac{f(b)-f(a)}{b-a}$
- **קושי:** $\\frac{f'(c)}{g'(c)} = \\frac{f(b)-f(a)}{g(b)-g(a)}$ (ממנו נובע כלל **לופיטל** למצבי $\\frac{0}{0}, \\frac{\\infty}{\\infty}$)
- **נגזרת פונקציה הפוכה:** $(f^{-1})'(y_0) = \\frac{1}{f'(x_0)}$ כאשר $y_0 = f(x_0)$
- **נגזרת לוגריתמית:** $(u^v)' = u^v\\left(v'\\ln u + v\\frac{u'}{u}\\right)$`,
    copySnippet: 'f\'(c) = \\frac{f(b)-f(a)}{b-a}',
    tags: ['לגראנז', 'mvt', 'רול', 'קושי', 'לופיטל', 'נגזרת', 'הפוכה'],
  },
  {
    id: 'calc-taylor',
    courseId: '01040012',
    categoryHe: 'פיתוחי טיילור ומקלורן',
    titleHe: 'פולינום טיילור, שארית לגראנז׳ ופיתוחי מקלורן חיוניים',
    bodyMd: `$$f(x) = \\sum_{k=0}^{n} \\frac{f^{(k)}(x_0)}{k!}(x-x_0)^k + R_n(x), \\quad R_n(x) = \\frac{f^{(n+1)}(c)}{(n+1)!}(x-x_0)^{n+1}$$
- $e^x = 1 + x + \\frac{x^2}{2!} + \\frac{x^3}{3!} + \\dots \\quad (x\\in\\mathbb{R})$
- $\\sin x = x - \\frac{x^3}{3!} + \\frac{x^5}{5!} - \\dots$, $\\quad \\cos x = 1 - \\frac{x^2}{2!} + \\frac{x^4}{4!} - \\dots$
- $\\ln(1+x) = x - \\frac{x^2}{2} + \\frac{x^3}{3} - \\dots \\;(-1<x\\le 1)$, $\\quad \\frac{1}{1-x} = \\sum_{n=0}^{\\infty} x^n \\;(|x|<1)$
- $\\arctan x = x - \\frac{x^3}{3} + \\frac{x^5}{5} - \\dots \\;(|x|\\le 1)$`,
    copySnippet: 'R_n(x) = \\frac{f^{(n+1)}(c)}{(n+1)!}(x-x_0)^{n+1}',
    tags: ['taylor', 'טיילור', 'מקלורן', 'שארית', 'לגראנז', 'sin', 'cos', 'exp', 'ln'],
  },
  {
    id: 'calc-integrals',
    courseId: '01040012',
    categoryHe: 'אינטגרלים ושיטות אינטגרציה',
    titleHe: 'המשפט היסודי (FTC), לייבניץ, אינטגרציה בחלקים והצבות',
    bodyMd: `- **גזירה תחת סימן האינטגרל (לייבניץ):** $\\frac{d}{dx}\\int_{a(x)}^{b(x)} f(t)\\,dt = f(b(x))b'(x) - f(a(x))a'(x)$
- **בחלקים:** $\\int u\\,dv = uv - \\int v\\,du$
- **מידיים חשובים:** $\\int \\frac{dx}{x^2+a^2} = \\frac{1}{a}\\arctan\\frac{x}{a}$, $\\quad \\int \\frac{dx}{\\sqrt{a^2-x^2}} = \\arcsin\\frac{x}{a}$
- **הצבת ויירשטראס:** $t = \\tan\\frac{x}{2} \\implies \\sin x = \\frac{2t}{1+t^2},\\; \\cos x = \\frac{1-t^2}{1+t^2},\\; dx = \\frac{2\\,dt}{1+t^2}$`,
    copySnippet: '\\frac{d}{dx}\\int_{a(x)}^{b(x)} f(t)\\,dt = f(b(x))b\'(x) - f(a(x))a\'(x)',
    tags: ['אינטגרל', 'ftc', 'לייבניץ', 'בחלקים', 'ויירשטראס', 'arctan', 'arcsin'],
  },
  {
    id: 'calc-series-improper',
    courseId: '01040012',
    categoryHe: 'טורים ואינטגרלים לא-אמיתיים',
    titleHe: 'מבחני התכנסות לטורים, טור-p, לייבניץ ורדיוס התכנסות',
    bodyMd: `- **טור $p$:** $\\sum \\frac{1}{n^p}$ מתכנס $\\iff p > 1$; אינטגרל $\\int_1^\\infty \\frac{dx}{x^p}$ מתכנס $\\iff p>1$; $\\int_0^1 \\frac{dx}{x^p}$ מתכנס $\\iff p<1$
- **מבחן המנה / השורש:** $L = \\lim\\left|\\frac{a_{n+1}}{a_n}\\right|$ או $\\lim\\sqrt[n]{|a_n|}$: $L<1$ מתכנס בהחלט, $L>1$ מתבדר
- **לייבניץ:** $a_n \\ge 0$ יורדת ל-$0 \\implies \\sum (-1)^n a_n$ מתכנס (בתנאי אם $\\sum a_n = \\infty$)
- **קושי-אדמר (רדיוס התכנסות):** $\\frac{1}{R} = \\limsup_{n\\to\\infty} \\sqrt[n]{|c_n|}$`,
    copySnippet: '\\frac{1}{R} = \\limsup_{n\\to\\infty} \\sqrt[n]{|c_n|}',
    tags: ['טורים', 'series', 'התכנסות', 'לייבניץ', 'מנה', 'שורש', 'רדיוס', 'לא אמיתי'],
  },

  // ================= PHYSICS 1M (01140071) =================
  {
    id: 'phys-polar',
    courseId: '01140071',
    categoryHe: 'קינמטיקה פולרית',
    titleHe: 'וקטורי יחידה, מהירות ותאוצה בקואורדינטות פולריות',
    bodyMd: `$$\\dot{\\hat{r}} = \\dot{\\theta}\\hat{\\theta}, \\qquad \\dot{\\hat{\\theta}} = -\\dot{\\theta}\\hat{r}$$
$$\\vec{v} = \\dot{r}\\hat{r} + r\\dot{\\theta}\\hat{\\theta}$$
$$\\vec{a} = (\\ddot{r} - r\\dot{\\theta}^2)\\hat{r} + (r\\ddot{\\theta} + 2\\dot{r}\\dot{\\theta})\\hat{\\theta}$$`,
    copySnippet: '\\vec{a} = (\\ddot{r} - r\\dot{\\theta}^2)\\hat{r} + (r\\ddot{\\theta} + 2\\dot{r}\\dot{\\theta})\\hat{\\theta}',
    tags: ['פולריות', 'polar', 'תאוצה', 'מהירות', 'קואורדינטות', 'צנטריפטלי'],
  },
  {
    id: 'phys-noninertial',
    courseId: '01140071',
    categoryHe: 'מערכות לא-אינרציאליות',
    titleHe: 'כוחות מדומים במערכת מסתובבת (צנטריפוגלי, קוריוליס ואוילר)',
    bodyMd: `במערכת המסתובבת במהירות זוויתית $\\vec{\\omega}$ ומאיצה ב-$\\vec{a}_0$:
$$m\\vec{a}' = \\vec{F}_{\\text{real}} - m\\vec{a}_0 \\underbrace{- 2m(\\vec{\\omega}\\times\\vec{v}')}_{\\text{קוריוליס}} \\underbrace{- m\\vec{\\omega}\\times(\\vec{\\omega}\\times\\vec{r}')}_{\\text{צנטריפוגלי}} \\underbrace{- m(\\dot{\\vec{\\omega}}\\times\\vec{r}')}_{\\text{אוילר}}$$`,
    copySnippet: '\\vec{F}_{\\text{cor}} = -2m(\\vec{\\omega}\\times\\vec{v}\'), \\quad \\vec{F}_{\\text{cf}} = -m\\vec{\\omega}\\times(\\vec{\\omega}\\times\\vec{r}\')',
    tags: ['קוריוליס', 'צנטריפוגלי', 'מסתובבת', 'לא אינרציאלית', 'מדומה', 'coriolis'],
  },
  {
    id: 'phys-energy-momentum',
    courseId: '01140071',
    categoryHe: 'אנרגיה, תנע ומסה משתנה',
    titleHe: 'כוח משמר, מרכז מסה, התנגשויות ומשוואת הטיל של ציאולקובסקי',
    bodyMd: `- **כוח משמר:** $\\vec{F} = -\\nabla U \\iff \\nabla\\times\\vec{F} = \\vec{0}$, $\\quad W_{\\text{nc}} = \\Delta E_{\\text{mech}}$
- **התנגשות אלסטית 1D:** $v_1 - v_2 = -(v_1' - v_2')$
- **משוואת הטיל (מסה משתנה):** $m\\frac{d\\vec{v}}{dt} = \\vec{F}_{\\text{ext}} + \\vec{u}_{\\text{rel}}\\frac{dm}{dt} \\implies \\Delta v = u\\ln\\left(\\frac{M_0}{m(t)}\\right) - gt$`,
    copySnippet: '\\vec{F} = -\\nabla U, \\quad \\Delta v = u\\ln\\left(\\frac{M_0}{m}\\right) - gt',
    tags: ['אנרגיה', 'כוח משמר', 'תנע', 'טיל', 'ציאולקובסקי', 'מסה משתנה', 'התנגשות'],
  },
  {
    id: 'phys-rigid-body',
    courseId: '01140071',
    categoryHe: 'תנע זוויתי וגוף קשיח',
    titleHe: 'מומנטי התמד, משפט שטיינר, גלגול ללא החלקה ומומנט כוח',
    bodyMd: `- **מומנט ותנע זוויתי:** $\\vec{\\tau} = \\vec{r}\\times\\vec{F} = \\frac{d\\vec{L}}{dt}$, $\\quad I = \\int r_\\perp^2\\,dm$
- **שטיינר (צירים מקבילים):** $I = I_{\\text{CM}} + Md^2$
- **ערכים שכיחים:** מוט סביב מרכז $\\frac{1}{12}ML^2$ (קצה $\\frac{1}{3}ML^2$); דסקה/גליל מלא $\\frac{1}{2}MR^2$; טבעת $MR^2$; כדור מלא $\\frac{2}{5}MR^2$; קליפה $\\frac{2}{3}MR^2$
- **אנרגיה קינטית ואילוץ גלגול:** $K = \\frac{1}{2}Mv_{\\text{cm}}^2 + \\frac{1}{2}I_{\\text{cm}}\\omega^2$, $\\quad v_{\\text{cm}} = \\omega R,\\; a_{\\text{cm}} = \\alpha R$`,
    copySnippet: 'I = I_{\\text{CM}} + Md^2, \\quad K = \\frac{1}{2}Mv_{\\text{cm}}^2 + \\frac{1}{2}I_{\\text{cm}}\\omega^2',
    tags: ['גוף קשיח', 'שטיינר', 'מומנט התמד', 'גלגול', 'תנע זוויתי', 'inertia'],
  },
  {
    id: 'phys-gravity-oscillations',
    courseId: '01140071',
    categoryHe: 'כבידה ותנודות מאולצות (PHYS-09)',
    titleHe: 'פוטנציאל אפקטיבי, קפלר, ומתנד הרמוני מרוסן ומאולץ (Q ותהודה)',
    bodyMd: `- **כבידה וקפלר:** $U_{\\text{eff}}(r) = -\\frac{GMm}{r} + \\frac{L^2}{2mr^2}$, $\\quad E = -\\frac{GMm}{2a}$, $\\quad T^2 = \\frac{4\\pi^2}{GM}a^3$
- **מתנד מאולץ מרוסן:** $\\ddot{x} + 2\\gamma\\dot{x} + \\omega_0^2 x = \\frac{F_0}{m}\\cos(\\omega t)$ ($\\omega_0=\\sqrt{k/m},\\; \\gamma=\\frac{b}{2m}$)
- **אמפליטודה, פאזה וגורם איכות $Q$:**
$$A(\\omega) = \\frac{F_0/m}{\\sqrt{(\\omega_0^2 - \\omega^2)^2 + (2\\gamma\\omega)^2}}, \\quad \\tan\\delta = \\frac{2\\gamma\\omega}{\\omega_0^2-\\omega^2}, \\quad Q = \\frac{\\omega_0}{2\\gamma}, \\quad \\omega_{\\text{res}} = \\sqrt{\\omega_0^2 - 2\\gamma^2}$$`,
    copySnippet: 'A(\\omega) = \\frac{F_0/m}{\\sqrt{(\\omega_0^2 - \\omega^2)^2 + (2\\gamma\\omega)^2}}, \\quad Q = \\frac{\\omega_0}{2\\gamma}',
    tags: ['כבידה', 'קפלר', 'מתנד', 'הרמוני', 'תהודה', 'ריסון', 'Q', 'resonance'],
  },
  {
    id: 'phys-relativity',
    courseId: '01140071',
    categoryHe: 'יחסות פרטית ו-4-וקטורים',
    titleHe: 'טרנספורמציית לורנץ, חיבור מהירויות, דופלר ואינווריאנט 4-תנע',
    bodyMd: `- **פקטור לורנץ:** $\\gamma = \\frac{1}{\\sqrt{1-\\beta^2}},\\; \\beta = \\frac{v}{c}$; $\\quad x' = \\gamma(x - vt),\\; t' = \\gamma\\left(t - \\frac{vx}{c^2}\\right)$
- **התארכות זמן והתקצרות אורך:** $\\Delta t = \\gamma\\Delta\\tau$, $\\quad L = L_0/\\gamma$, $\\quad (\\Delta s)^2 = (c\\Delta t)^2 - (\\Delta x)^2$
- **חיבור מהירויות ודופלר:** $u_x' = \\frac{u_x - v}{1 - u_x v/c^2}$, $\\quad f_{\\text{obs}} = f_0\\sqrt{\\frac{1-\\beta}{1+\\beta}}$ (התרחקות)
- **אנרגיה ותנע יחסותיים:** $E = \\gamma mc^2 = mc^2 + K$, $\\quad \\vec{p} = \\gamma m\\vec{v}$, $\\quad E^2 - (pc)^2 = (mc^2)^2$`,
    copySnippet: 'E^2 - (pc)^2 = (mc^2)^2, \\quad \\gamma = \\frac{1}{\\sqrt{1 - v^2/c^2}}',
    tags: ['יחסות', 'לורנץ', 'דופלר', 'תנע יחסותי', 'אינווריאנט', 'relativity', 'lorentz'],
  },

  // ================= CS C99 (02340117) =================
  {
    id: 'cs-io-types',
    courseId: '02340117',
    categoryHe: 'תחביר בסיסי וקלט/פלט',
    titleHe: 'מזהי פורמט ב-printf/scanf ודגלי קומפילציה טכניוניים',
    bodyMd: `\`\`\`c
int x;        scanf("%d", &x);      printf("%02d\\n", x);
long long ll; scanf("%lld", &ll);   printf("%lld\\n", ll);
double d;     scanf("%lf", &d);     printf("%.2f\\n", d);
size_t sz;                          printf("%zu\\n", sz);
char s[128];  scanf("%127s", s);    fgets(s, sizeof(s), stdin);
\`\`\`
דגלי קומפילציה חובה: \`gcc -std=c99 -O2 -Wall -Wextra -Werror -pedantic-errors main.c -lm\``,
    copySnippet: 'gcc -std=c99 -O2 -Wall -Wextra -Werror -pedantic-errors main.c -lm',
    tags: ['scanf', 'printf', 'c99', 'gcc', 'format', 'types'],
  },
  {
    id: 'cs-pointers-heap',
    courseId: '02340117',
    categoryHe: 'מצביעים וזיכרון דינמי (Heap)',
    titleHe: 'אריתמטיקת מצביעים, הקצאה דינמית ומניעת דליפות זיכרון',
    bodyMd: `\`\`\`c
/* a[i] === *(a + i),  &a[i] === (a + i) */
int *arr = (int *)malloc((size_t)n * sizeof(int));
if (!arr) return 1; /* Always check NULL! */
int *zeros = (int *)calloc((size_t)n, sizeof(int));
char *copy = (char *)malloc(strlen(src) + 1); /* +1 for '\\0'! */
free(copy); free(zeros); free(arr);
\`\`\``,
    copySnippet: 'int *arr = (int *)malloc((size_t)n * sizeof(int));\nif (!arr) return 1;',
    tags: ['malloc', 'calloc', 'free', 'pointer', 'מצביע', 'זיכרון', 'heap', 'מחרוזות'],
  },
  {
    id: 'cs-complexity-sort',
    courseId: '02340117',
    categoryHe: 'אלגוריתמים וסיבוכיות',
    titleHe: 'טבלת סיבוכיות חיפוש, מיון ורקורסיה',
    bodyMd: `- **חיפוש בינארי (Binary Search):** זמן $O(\\log n)$, מקום $O(1)$ (איטרטיבי). השתמש ב-\`mid = lo + (hi - lo) / 2\` למניעת overflow.
- **Merge Sort:** תמיד $O(n\\log n)$, יציב, מקום עזר $O(n)$.
- **Quick Sort:** ממוצע $O(n\\log n)$, מקרה גרוע $O(n^2)$, מקום מחסנית $O(\\log n)$ בממוצע.
- **Insertion / Selection / Bubble:** $O(n^2)$ במקרה גרוע, במקום $O(1)$.
- **Backtracking:** Choose $\\to$ Recurse $\\to$ Unchoose (גיזום מוקדם + שחזור מצב).`,
    copySnippet: 'int mid = lo + (hi - lo) / 2;',
    tags: ['סיבוכיות', 'binary search', 'merge sort', 'quick sort', 'backtracking', 'complexity'],
  },
  {
    id: 'cs-structs-linked-list',
    courseId: '02340117',
    categoryHe: 'השלמת פער C (CS-11)',
    titleHe: 'מבנים (struct), typedef ורשימה מקושרת בטוחה',
    bodyMd: `\`\`\`c
typedef struct Node {
    int val;
    struct Node *next;
} Node;

/* Reverse linked list in-place O(n) time, O(1) space: */
Node *prev = NULL;
while (head) {
    Node *nxt = head->next;
    head->next = prev;
    prev = head;
    head = nxt;
}
/* Safe free_list: save head->next BEFORE free(head)! */
\`\`\``,
    copySnippet: 'typedef struct Node {\n    int val;\n    struct Node *next;\n} Node;',
    tags: ['struct', 'typedef', 'linked list', 'רשימה מקושרת', 'cs-11', 'מבנים'],
  },
];
