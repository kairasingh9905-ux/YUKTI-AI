import type { Metadata } from "next"
import Navbar from "@/components/layout/Navbar"
import "./globals.css"

export const metadata: Metadata = {
  title: "YUKTI-AI",
  description: "Campus services for students and wardens.",
}

export default function RootLayout({
  children,
}: Readonly<{
  children: React.ReactNode
}>) {
  return (
    <html lang="en">
      <body>
        <Navbar />
        {children}
      </body>
    </html>
  )
}
