import { NextResponse } from "next/server";
import v8 from "v8";

export const dynamic = "force-dynamic";

const gc = globalThis.gc;

export async function GET() {
  if (gc) gc();

  const mem = process.memoryUsage();
  const heapStats = v8.getHeapStatistics();

  const info = {
    rss: Math.round(mem.rss / 1024 / 1024),
    heapUsed: Math.round(mem.heapUsed / 1024 / 1024),
    heapTotal: Math.round(mem.heapTotal / 1024 / 1024),
    heapLimit: Math.round(heapStats.heap_size_limit / 1024 / 1024),
    external: Math.round(mem.external / 1024 / 1024),
    arrayBuffers: Math.round(mem.arrayBuffers / 1024 / 1024),
  };

  return NextResponse.json({ status: "ok", memory: info });
}
