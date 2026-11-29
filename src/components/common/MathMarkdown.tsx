'use client';

import React from 'react';
import ReactMarkdown from 'react-markdown';
import remarkGfm from 'remark-gfm';
import remarkMath from 'remark-math';
import rehypeKatex from 'rehype-katex';

interface MathMarkdownProps {
  content: string;
  className?: string;
  inline?: boolean;
}

/**
 * Clean Light-Paper Hebrew Textbook Markdown + Math + Code renderer.
 * Preserves strict LTR isolation for math formulas and C code inside RTL Hebrew prose.
 */
export function MathMarkdown({ content, className = '', inline = false }: MathMarkdownProps) {
  if (!content) return null;

  return (
    <div
      dir="rtl"
      className={`ee-prose ${inline ? 'inline [&>p]:inline' : ''} ${className}`}
    >
      <ReactMarkdown
        remarkPlugins={[remarkGfm, remarkMath]}
        rehypePlugins={[[rehypeKatex, { strict: false, trust: true, throwOnError: false }]]}
        components={{
          h1: ({ children }) => (
            <h1 className="text-2xl font-bold tracking-tight text-slate-900 mt-6 mb-3">
              {children}
            </h1>
          ),
          h2: ({ children }) => (
            <h2 className="text-xl font-bold text-slate-900 mt-6 mb-3">{children}</h2>
          ),
          h3: ({ children }) => (
            <h3 className="text-lg font-bold text-slate-900 mt-6 mb-3 pb-1.5 border-b border-slate-100">
              {children}
            </h3>
          ),
          h4: ({ children }) => (
            <h4 className="text-base font-bold text-blue-900 mt-5 mb-2">{children}</h4>
          ),
          hr: () => <hr className="my-6 border-slate-200" />,
          p: ({ children }) => (
            <p className="text-[15.5px] leading-8 text-slate-700 mb-4 last:mb-0">{children}</p>
          ),
          ul: ({ children }) => (
            <ul className="list-disc pr-6 space-y-2 mb-4 text-[15.5px] text-slate-700">
              {children}
            </ul>
          ),
          ol: ({ children }) => (
            <ol className="list-decimal pr-6 space-y-2 mb-4 text-[15.5px] text-slate-700">
              {children}
            </ol>
          ),
          li: ({ children }) => <li className="leading-8">{children}</li>,
          strong: ({ children }) => (
            <strong className="font-semibold text-slate-900">{children}</strong>
          ),
          blockquote: ({ children }) => (
            <blockquote className="border-r-4 border-blue-600 bg-blue-50/70 pr-4 pl-4 py-3 my-4 rounded-l-xl text-slate-800">
              {children}
            </blockquote>
          ),
          table: ({ children }) => (
            <div className="overflow-x-auto my-5 rounded-xl border border-slate-200 bg-white shadow-xs">
              <table className="w-full text-sm text-right border-collapse">{children}</table>
            </div>
          ),
          thead: ({ children }) => <thead className="bg-slate-50">{children}</thead>,
          tbody: ({ children }) => (
            <tbody className="divide-y divide-slate-200/80">{children}</tbody>
          ),
          tr: ({ children }) => (
            <tr className="even:bg-slate-50/50 hover:bg-blue-50/30 transition-colors">{children}</tr>
          ),
          th: ({ children }) => (
            <th className="px-4 py-3 font-bold text-slate-900 border-b border-slate-200 whitespace-nowrap">
              {children}
            </th>
          ),
          td: ({ children }) => (
            <td className="px-4 py-3 text-slate-700 leading-7 align-top">{children}</td>
          ),
          pre: ({ children }) => (
            <pre
              dir="ltr"
              className="ee-code-block text-left font-mono text-[13.5px] leading-6 bg-slate-900 text-slate-100 border border-slate-800 rounded-xl p-4 my-4 overflow-x-auto"
            >
              {children}
            </pre>
          ),
          code: ({ className: codeClassName, children, ...props }) => {
            const isBlock = Boolean(codeClassName && codeClassName.includes('language-'));
            if (isBlock) {
              return (
                <code
                  dir="ltr"
                  className={`font-mono text-left block ${codeClassName ?? ''}`}
                  {...props}
                >
                  {children}
                </code>
              );
            }
            return (
              <code
                dir="ltr"
                className="ee-inline-code font-mono text-[0.87em] px-1.5 py-0.5 rounded-md bg-slate-100 text-blue-900 border border-slate-200"
                {...props}
              >
                {children}
              </code>
            );
          },
          a: ({ href, children }) => (
            <a
              href={href}
              target="_blank"
              rel="noopener noreferrer"
              className="text-blue-700 underline underline-offset-4 hover:text-blue-800"
            >
              {children}
            </a>
          ),
        }}
      >
        {content}
      </ReactMarkdown>
    </div>
  );
}
