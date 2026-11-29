import type { NextConfig } from 'next';

const isGitHubPages = process.env.GITHUB_PAGES === 'true';

const nextConfig: NextConfig = {
  allowedDevOrigins: ['*.e2b.app', 'localhost', '127.0.0.1'],
  images: {
    unoptimized: true,
  },
  ...(isGitHubPages
    ? {
        output: 'export',
        basePath: '/learning_app',
        assetPrefix: '/learning_app/',
        trailingSlash: true,
        env: {
          NEXT_PUBLIC_STATIC_EXPORT: 'true',
          NEXT_PUBLIC_BASE_PATH: '/learning_app',
        },
      }
    : {
        env: {
          NEXT_PUBLIC_STATIC_EXPORT: 'false',
          NEXT_PUBLIC_BASE_PATH: '',
        },
      }),
};

export default nextConfig;
