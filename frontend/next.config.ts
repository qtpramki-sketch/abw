import type { NextConfig } from "next";

const nextConfig: NextConfig = {
  basePath: process.env.FAST_BASE_PATH || "",
  /* other config options here */
};

export default nextConfig;

