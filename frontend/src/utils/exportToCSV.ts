// src/utils/exportToCSV.ts
export const exportToCSV = (rows: any[], fileName: string) => {
  if (!rows || rows.length === 0) return;

  const header = Object.keys(rows[0]).join(",");
  const values = rows.map(row =>
    Object.values(row).map(val => `"${val}"`).join(",")
  );
  const csvContent = [header, ...values].join("\n");

  const blob = new Blob([csvContent], { type: "text/csv;charset=utf-8;" });
  const url = URL.createObjectURL(blob);

  const link = document.createElement("a");
  link.href = url;
  link.download = `${fileName}.csv`;
  link.click();
};
