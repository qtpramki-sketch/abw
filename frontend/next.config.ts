import type { NextConfig } from "next";

const nextConfig: NextConfig = {
  basePath: process.env.FAST_BASE_PATH || "/abw",
  /* other config options here */
};

export default nextConfig;

