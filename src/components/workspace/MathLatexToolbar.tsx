'use client';

import React, { useState } from 'react';
import { Sigma } from 'lucide-react';

interface LatexButtonItem {
  label: string;
  insert: string;
  title: string;
}

const TOOLBAR_GROUPS: Record<'logic' | 'calc' | 'alg_phys', { nameHe: string; items: LatexButtonItem[] }> = {
  logic: {
    nameHe: 'לוגיקה וקבוצות',
    items: [
      { label: '∀', insert: '$\\forall $', title: 'לכל (forall)' },
      { label: '∃', insert: '$\\exists $', title: 'קיים (exists)' },
      { label: '⟹', insert: '$\\implies $', title: 'גורר (implies)' },
      { label: '⟺', insert: '$\\iff $', title: 'אם ורק אם (iff)' },
      { label: '∈', insert: '$\\in $', title: 'שייך ל-' },
      { label: '⊆', insert: '$\\subseteq $', title: 'מוכל ב-' },
      { label: 'ℝ', insert: '$\\mathbb{R}$', title: 'ממשיים' },
      { label: 'ℂ', insert: '$\\mathbb{C}$', title: 'מרוכבים' },
      { label: 'ℕ', insert: '$\\mathbb{N}$', title: 'טבעיים' },
      { label: '$$...$$', insert: '\n$$\n\n$$\n', title: 'בלוק משוואה ממורכז' },
    ],
  },
  calc: {
    nameHe: 'חדו״א',
    items: [
      { label: 'ε', insert: '$\\varepsilon$', title: 'אפסילון' },
      { label: 'δ', insert: '$\\delta$', title: 'דלתא' },
      { label: 'lim x→x₀', insert: '$\\lim_{x \\to x_0} $', title: 'גבול פונקציה' },
      { label: 'lim n→∞', insert: '$\\lim_{n \\to \\infty} $', title: 'גבול סדרה' },
      { label: 'sup', insert: '$\\sup $', title: 'סופרמום' },
      { label: 'inf', insert: '$\\inf $', title: 'אינפימום' },
      { label: '∫ₐᵇ', insert: '$\\int_{a}^{b} f(x)\\,dx$', title: 'אינטגרל מסוים' },
      { label: 'Σₙ₌₁^∞', insert: '$\\sum_{n=1}^{\\infty} $', title: 'טור אינסופי' },
      { label: 'd/dx', insert: '$\\frac{d}{dx}$', title: 'נגזרת' },
      { label: '∞', insert: '$\\infty$', title: 'אינסוף' },
      { label: 'a/b', insert: '$\\frac{a}{b}$', title: 'שבר' },
    ],
  },
  alg_phys: {
    nameHe: 'אלגברה ופיזיקה',
    items: [
      { label: 'det(A)', insert: '$\\det(A)$', title: 'דטרמיננטה' },
      { label: 'Span', insert: '$\\text{Span}\\{ \\}$', title: 'פרישה לינארית' },
      { label: 'ker(T)', insert: '$\\ker(T)$', title: 'גרעין העתקה' },
      { label: 'Im(T)', insert: '$\\text{Im}(T)$', title: 'תמונה של העתקה' },
      { label: 'λ', insert: '$\\lambda$', title: 'ערך עצמי / למדא' },
      { label: 'r⃗', insert: '$\\vec{r}$', title: 'וקטור מיקום' },
      { label: 'v⃗', insert: '$\\vec{v}$', title: 'וקטור מהירות' },
      { label: 'a⃗', insert: '$\\vec{a}$', title: 'וקטור תאוצה' },
      { label: 'F⃗', insert: '$\\vec{F}$', title: 'וקטור כוח' },
      { label: 'r̂', insert: '$\\hat{r}$', title: 'וקטור יחידה רדיאלי' },
      { label: 'θ̂', insert: '$\\hat{\\theta}$', title: 'וקטור יחידה משיקי' },
      { label: 'ω', insert: '$\\omega$', title: 'מהירות זוויתית' },
      { label: 'τ', insert: '$\\tau$', title: 'מומנט כוח (טאו)' },
      { label: 'γ', insert: '$\\gamma$', title: 'פקטור לורנץ / ריסון' },
      {
        label: 'מטריצה 2×2',
        insert: '\n$$\\begin{pmatrix} a & b \\\\ c & d \\end{pmatrix}$$\n',
        title: 'תבנית מטריצה 2x2',
      },
      {
        label: 'מטריצה 3×3',
        insert:
          '\n$$\\begin{pmatrix} a_{11} & a_{12} & a_{13} \\\\ a_{21} & a_{22} & a_{23} \\\\ a_{31} & a_{32} & a_{33} \\end{pmatrix}$$\n',
        title: 'תבנית מטריצה 3x3',
      },
    ],
  },
};

interface MathLatexToolbarProps {
  onInsert: (snippet: string) => void;
}

export function MathLatexToolbar({ onInsert }: MathLatexToolbarProps) {
  const [group, setGroup] = useState<'logic' | 'calc' | 'alg_phys'>('calc');

  return (
    <div className="rounded-xl border border-slate-200 dark:border-slate-700/80 bg-slate-100/80 dark:bg-[#091326] p-2.5 space-y-2">
      <div className="flex flex-wrap items-center justify-between gap-2">
        <div className="inline-flex items-center gap-1.5 text-xs font-bold text-slate-700 dark:text-amber-300">
          <Sigma className="w-4 h-4" />
          <span>מקלדת מתמטית מהירה (Quick LaTeX Toolbar)</span>
        </div>

        <div className="flex flex-wrap items-center gap-1">
          {(Object.keys(TOOLBAR_GROUPS) as Array<'logic' | 'calc' | 'alg_phys'>).map((key) => (
            <button
              key={key}
              type="button"
              onClick={() => setGroup(key)}
              className={`px-2.5 py-1 rounded-lg text-[11px] font-bold transition-colors cursor-pointer ${
                group === key
                  ? 'bg-sky-600 text-white shadow-sm'
                  : 'bg-white dark:bg-[#0D1A33] text-slate-600 dark:text-slate-300 border border-slate-200 dark:border-slate-700 hover:border-sky-400'
              }`}
            >
              {TOOLBAR_GROUPS[key].nameHe}
            </button>
          ))}
        </div>
      </div>

      <div className="flex flex-wrap items-center gap-1.5" dir="ltr">
        {TOOLBAR_GROUPS[group].items.map((item) => (
          <button
            key={item.label}
            type="button"
            title={item.title}
            onClick={() => onInsert(item.insert)}
            className="px-2.5 py-1 rounded-lg text-xs font-mono font-semibold bg-white dark:bg-[#102140] text-slate-800 dark:text-cyan-200 border border-slate-200 dark:border-slate-700/90 hover:border-amber-400 hover:bg-amber-50 dark:hover:bg-[#17305c] transition-colors cursor-pointer"
          >
            {item.label}
          </button>
        ))}
      </div>
    </div>
  );
}
