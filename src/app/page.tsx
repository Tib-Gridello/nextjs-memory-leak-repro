export const dynamic = "force-dynamic";

export default async function Home() {
  const res = await fetch("https://jsonplaceholder.typicode.com/posts", {
    cache: "no-store",
  });
  const posts = await res.json();

  return (
    <main>
      <h1>Next.js Memory Leak Reproduction</h1>
      <p>Loaded {posts.length} posts via server-side fetch.</p>
    </main>
  );
}
