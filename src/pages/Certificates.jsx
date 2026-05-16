import React from 'react'

export default function Certificates() {
  return (
    <section>
      <h2>Certificates & PKI Work</h2>
      <p>
        I specialize in X.509 certificate management and applying PKI practices to automotive software.
        My work includes creating trust anchors, defining certificate usage restrictions, and signing
        embedded firmware and delivery artifacts.
      </p>
      <h3>Key PKI practices</h3>
      <ul>
        <li>Private CA and certificate chain management for internal trust.</li>
        <li>KeyUsage and Extended Key Usage (EKU) to enforce certificate purpose.</li>
        <li>Detached CMS/PKCS7 signatures for software and firmware artifacts.</li>
        <li>Secure delivery of signed assets with traceable verification processes.</li>
      </ul>
      <p>
        I also document certificate workflows clearly, including how X.509 trust chains work,
        how verification is performed, and how automotive systems can safely use signed components.
      </p>
      <p>
        See <a href="/docs/usage.md">docs/usage.md</a> for concrete OpenSSL commands and verification examples.
      </p>
    </section>
  )
}
