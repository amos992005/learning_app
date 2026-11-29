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
      { label: '∀', insert: '$\\forall $', title: 'לכל' },
      { label: '∃', insert: '$\\exists $', title: 'קיים' },
      { label: '⟹', insert: '$\\implies $', title: 'גורר' },
      { label: '⟺', insert: '$\\iff $', title: 'אם ורק אם' },
      { label: '∈', insert: '$\\in $', title: 'שייך ל-' },
      { label: '⊆', insert: '$\\subseteq $', title: 'מוכל ב-' },
      { label: 'ℝ', insert: '$\\mathbb{R}$', title: 'ממשיים' },
      { label: 'ℂ', insert: '$\\mathbb{C}$', title: 'מרוכבים' },
      { label: 'ℕ', insert: '$\\mathbb{N}$', title: 'טבעיים' },
      { label: 'משוואה במרכז', insert: '\n$$\n\n$$\n', title: 'שורת משוואה ממורכזת' },
    ],
  },
  calc: {
    nameHe: 'חדו״א',
    items: [
      { label: 'ε', insert: '$\\varepsilon$', title: 'אפסילון' },
      { label: 'δ', insert: '$\\delta$', title: 'דלתא' },
      { label: 'lim x→x₀', insert: '$\\lim_{x \\to x_0} $', title: 'גבול פונקציה' },
      { label: 'lim n→∞', insert: '$\\lim_{n \\to \\infty} $', title: 'גבול סדרה' },
      { label: 'sup', insert: '$\\sup $', title: 'סופרימום' },
      { label: 'inf', insert: '$\\inf $', title: 'אינפימום' },
      { label: '∫ₐᵇ', insert: '$\\int_{a}^{b} f(x)\\,dx$', title: 'אינטגרל מסוים' },
      { label: 'Σ', insert: '$\\sum_{n=1}^{\\infty} $', title: 'סכום / טור' },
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
      { label: 'τ', insert: '$\\tau$', title: 'מומנט כוח' },
      { label: 'γ', insert: '$\\gamma$', title: 'גמא' },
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
  const [group, setGroup] = useState<'logic' | 'calc' | 'alg_phys'>('logic');

  return (
    <div className="rounded-xl border border-slate-200 bg-[#F8FAFC] p-3 space-y-2.5">
      <div className="flex flex-wrap items-center justify-between gap-2">
        <div className="inline-flex items-center gap-1.5 text-xs font-bold text-slate-800">
          <Sigma className="w-4 h-4 text-blue-700" />
          <span>הוספת סימנים מתמטיים</span>
        </div>

        <div className="flex flex-wrap items-center gap-1">
          {(Object.keys(TOOLBAR_GROUPS) as Array<'logic' | 'calc' | 'alg_phys'>).map((key) => (
            <button
              key={key}
              type="button"
              onClick={() => setGroup(key)}
              className={`px-2.5 py-1 rounded-lg text-xs font-semibold transition-colors cursor-pointer ${
                group === key
                  ? 'bg-blue-700 text-white'
                  : 'bg-white text-slate-600 border border-slate-200 hover:border-blue-300 hover:text-blue-800'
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
            className="px-2.5 py-1 rounded-lg text-xs font-mono font-medium bg-white text-slate-800 border border-slate-200 hover:border-blue-400 hover:bg-blue-50 hover:text-blue-900 transition-colors cursor-pointer"
          >
            {item.label}
          </button>
        ))}
      </div>
    </div>
  );
}
