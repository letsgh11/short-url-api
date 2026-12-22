/** Liczba kliknięć z polską odmianą: 1 klik, 2 kliki, 5 klików, 12 klików, 22 kliki. */
export function formatClicks(count: number): string {
  if (count === 1) return "1 klik";
  const units = count % 10;
  const teens = count % 100;
  const few = units >= 2 && units <= 4 && !(teens >= 12 && teens <= 14);
  return `${count} ${few ? "kliki" : "klików"}`;
}
