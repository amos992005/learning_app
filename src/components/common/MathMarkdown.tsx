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
 * RTL-aware academic Markdown + KaTeX + Code renderer.
 * Guarantees LTR isolation on all inline math ($...$), display math ($$...$$),
 * inline code (`...`), and fenced C99 code blocks so minus signs, arrows,
 * integrals, and pointer syntax never flip inside Hebrew text.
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
            <h1 className="text-xl font-bold tracking-tight text-slate-900 dark:text-white mt-4 mb-2">
              {children}
            </h1>
          ),
          h2: ({ children }) => (
            <h2 className="text-lg font-bold text-slate-900 dark:text-slate-100 mt-4 mb-2">
              {children}
            </h2>
          ),
          h3: ({ children }) => (
            <h3 className="text-base font-bold text-sky-900 dark:text-amber-300 mt-3 mb-2 flex items-center gap-2">
              {children}
            </h3>
          ),
          p: ({ children }) => (
            <p className="leading-7 text-slate-700 dark:text-slate-200 mb-3 last:mb-0">
              {children}
            </p>
          ),
          ul: ({ children }) => (
            <ul className="list-disc pr-5 space-y-1.5 mb-3 text-slate-700 dark:text-slate-200">
              {children}
            </ul>
          ),
          ol: ({ children }) => (
            <ol className="list-decimal pr-5 space-y-1.5 mb-3 text-slate-700 dark:text-slate-200">
              {children}
            </ol>
          ),
          li: ({ children }) => <li className="leading-7">{children}</li>,
          strong: ({ children }) => (
            <strong className="font-semibold text-slate-950 dark:text-white">{children}</strong>
          ),
          blockquote: ({ children }) => (
            <blockquote className="border-r-4 border-amber-500/70 bg-amber-500/5 pr-4 pl-3 py-2 my-3 rounded-l-lg text-slate-700 dark:text-slate-200">
              {children}
            </blockquote>
          ),
          table: ({ children }) => (
            <div className="overflow-x-auto my-3 rounded-xl border border-slate-200 dark:border-slate-700/70">
              <table className="w-full text-sm text-right">{children}</table>
            </div>
          ),
          th: ({ children }) => (
            <th className="bg-slate-100 dark:bg-slate-800/80 px-3 py-2 font-semibold text-slate-900 dark:text-slate-100 border-b border-slate-200 dark:border-slate-700">
              {children}
            </th>
          ),
          td: ({ children }) => (
            <td className="px-3 py-2 border-b border-slate-200/70 dark:border-slate-800 text-slate-700 dark:text-slate-200">
              {children}
            </td>
          ),
          pre: ({ children }) => (
            <pre
              dir="ltr"
              className="ee-code-block text-left font-mono text-[13px] leading-6 bg-[#071122] text-slate-100 border border-slate-700/80 rounded-xl p-4 my-3 overflow-x-auto shadow-inner"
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
                className="ee-inline-code font-mono text-[0.87em] px-1.5 py-0.5 rounded-md bg-slate-200/80 dark:bg-slate-800 text-sky-900 dark:text-cyan-300 border border-slate-300/70 dark:border-slate-700/70"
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
              className="text-sky-600 dark:text-cyan-400 underline underline-offset-4 hover:text-sky-500 dark:hover:text-cyan-300"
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
