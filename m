Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B71A606A33E
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 13:39:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=dqdTijdP;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZEzmFNaw
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6D38C60730;
	Mon, 30 Nov 2026 13:39:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4-NHH8sTBzHn; Mon, 30 Nov 2026 13:39:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0D2166076A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796045974;
	b=Wu9p0YKzhV6N4+zdHxn9QaWQjENDc/vJ24v7yvrWRARWaqOcDkZ3t57aUH4bTuN6K8F4
	 icu1fAWhRm3ZMoqJUJB2Lz4UwUXViyWiT8vl4rsqisWDa4buQTY57i/IWQ83Y92sATUTb
	 1wwU2wFVoqqunDSPJFOlbw6oJp+c/UrsV5dORFWLd2l9a5WRJDWcHVhVFo57sZP8z4bq2
	 gY9LB2aY4kcZKgX9a3GDxcIJ+w9+Cbgl2KBEVcp6L2cLyWZ0LxuIrv4DcB0RFNrhEZ/z3
	 KVBrgoCC3L3pIkoZZePHe9sUSiV3cw2KkNYNCRnOS8FG6DFDlq5FeGdko0i/P0SxmaA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796045974;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type:X-Virus-Scanned:
	 X-Virus-Status:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=1QKGPAVftgPBYHkdTOV5HX4t0aSxwK4/9JNOUK1cvOo=;
	b=AaYen6M7YaRFAn+TqE9RcFa8/f+q9j6AH1KFI0ZFT3YpcrFdtrKfpJXamRlYHnQ0EE3k
	 39ZtKlpuOZw3NFgUeRZy2XUagG35PtTqr2fQTLJBmJCA/VSFSZMojaxRvWCEEcItphn8x
	 DyWfgZznqUl4jndFDq8QgvPtLMYXzaDvM6ZvMXL8gu4frn6I6/3Ox6ULQwDIC9xFczmTh
	 QPrElkzHfnfZ4MkL0j5tlFxnVWYPigiVmwou9zbPwljWh1lIA2gkYbCMDhqpZnbpFvHJZ
	 vQleUDulyHGRCu1349Q3JfU+VQR4mYD1P0+ArYb765L/shILzBq/pgo2C9iwjG424eg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796045974;
	bh=1QKGPAVftgPBYHkdTOV5HX4t0aSxwK4/9JNOUK1cvOo=;
	h=From:Date:Subject:To:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=dqdTijdP+5R+FHpGQJT8e6nSD98osCTcavHt8dyPzGRNC55U79SpK1qH7z3lAueu4
	 rsp8DJNvZAxK1gMjjAWwC/hEF0bdudPTE2BZ2wQLCBiDZDwca8H0RNm2HmlIHGsQsJ
	 TLaLJissB2fRWpRKFfUrKXFgcI3nFZ7pTE/ar0T65JL0FYQhnpD+67lvXrbDQcGRZe
	 DZohZa6mEeYplkTAwVzswZA4DoG2/DhZZTZ9Tn6q1a4XXdWleYLyLKq+EZDt5p7Ydm
	 cnYw5nowUf+J/3QnF6Y9uYHpcGVvhNFKMDOAFGMIIRDOI1DyTPKVAZTL/GptaJDkqD
	 KwQkelCUyWaKA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0D2166076A;
	Mon, 30 Nov 2026 13:39:34 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id A337ED1
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 11:44:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 953AD809F6
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 11:44:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YP4XZMDaHq6g for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 11:44:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3FF3980965
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=85.214.62.61
X-Comment: SPF check N/A for local connections - client-ip=85.214.62.61;
 helo=phobos.denx.de; envelope-from=blake970612@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; spf=fail smtp.mailfrom=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=ZEzmFNaw
Received: from phobos.denx.de (phobos.denx.de [85.214.62.61])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 3FF3980965
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 11:44:05 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id 1E1D2847DF; Mon, 30 Nov 2026 12:44:04 +0100 (CET)
Received: from mail-oo1-xc2e.google.com (mail-oo1-xc2e.google.com
 [IPv6:2607:f8b0:4864:20::c2e])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id D1CCF83FEE
 for <u-boot@lists.denx.de>; Mon, 30 Nov 2026 12:43:56 +0100 (CET)
Authentication-Results: phobos.denx.de;
 dmarc=fail (p=none dis=none) header.from=gmail.com
Authentication-Results: phobos.denx.de;
 spf=pass smtp.mailfrom=blake970612@gmail.com
Received: by mail-oo1-xc2e.google.com with SMTP id
 006d021491bc7-716d052dc23so4884729eaf.1
 for <u-boot@lists.denx.de>; Mon, 30 Nov 2026 03:43:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796039035; x=1796643835; darn=lists.denx.de;
 h=content-type:to:subject:message-id:date:from:mime-version:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=1QKGPAVftgPBYHkdTOV5HX4t0aSxwK4/9JNOUK1cvOo=;
 b=ZEzmFNawQDTBtsy0Ofyb6TCXxpNJTge3Lh4ScoO+Jfd98MSJ9skf48WArclYMzCc+7
 DB53Hw2oiZO0pJwyb3YXzB99d2WtIVzj05MAc5MCIEBE5DV242YADxwZ60jjR8Sz9WbB
 XTAd6F9wqCH+iOxB/vxi7N0RHHPnMVtboGfxT+3RhLMTeTzlqgT+53zm5DJTSCVItcBI
 85cffdORKty4mEHMmgJmqgERAogyKWzpRCnG4zm2n0JRlGHUR2/P8jhza0OffgWj97BS
 gMr0qmnnHzU93QDBbVo4CfTWbTM41apGUJJ6PhgbiLaDJr4MYGuZ+2euSwr6Uhq2mJ30
 4Akw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796039035; x=1796643835;
 h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1QKGPAVftgPBYHkdTOV5HX4t0aSxwK4/9JNOUK1cvOo=;
 b=pBqT+/fRy3TOcZx7SIyOAQ1QGKuLVg66Q6dToAfnRG4mGYDFIzDFyJC5zHqStuhrRN
 sxFj2KeCxEDYaSJnnXUcfoR9v4xeFZGlMYbsJXbp3xk75NlRG8t4c8GX7GteJttdZLv3
 hqfIa4EUrLbUexAhGMEHLTykk/PrT1G1NcqU1Vlo7RlSLYwiC/veOQEuafMyup/aGHWR
 okMuwGq5Fs0DCTPQVt9DraJqFa7Zga9krS/DcUUF6suYaCS1VVKIGZTIfKPxhyYPb2Jk
 306TWQZoOhe9qNWMOfco7q2lwkmgvt0GghR8pSuk9uO9rqREbbJwMHGVeNj6RyPhZwSm
 /OIw==
X-Gm-Message-State: APuU4Z/33Oo+0QSQC8xUVxmezf6QRSYukW8ibGytGgt+2LqiFkaGS9Q4
 S1ffGE3pX4f2QqGzXACk7ZjL8H4R6647QnVtvjMZsX9PMNmJV/nS8SDlLWRfJHfinLT/FBENKS+
 TCTvfWXIrwdQezw0FfDn1o5foLY6EI5I1c/a2fMs=
X-Gm-Gg: AZFdTZcD5QhmKu+/911KwtBunJxAEqUCP6Q7F5W2VIcSHvkBKEx+RP1AuzFSjjA5/v+
 QjI3ZV/ONj9ztRBqUKQd7yhb3qDW6lubpz1ELKVB0oLP16kjp540zKKXX3NpRxxssrhYaqCSbuS
 2aayJSrG5eKDZbix0+1qdoqik/6EGkdmQxgKsZwLor2en5/okoBqkPeNfrfIAXh0tN/aC/6LsC+
 bapLzp47SN4d+1GJQzuoQDL//KFMaRCxMzjDHvCu1M4tvvsyxjlskH4lQAV3q0bh+xKZx8heDYW
 7YdSaKARQFs+KwNiBa5EiIOOitJ90bl+fo9+Ld94rrPbHJPFdmRrroRJo492bSVoX76BgHVdNZJ
 fTYKyqL2R6pQiLTvE8+2GGN+96dk+TXlSUbQ=
X-Received: by 2002:a05:6820:1501:b0:70c:f411:4099 with SMTP id
 006d021491bc7-71b3942ea4fmr26749507eaf.15.1796039035446; Mon, 30 Nov 2026
 03:43:55 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 30 Nov 2026 03:43:54 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Blake Jiang <blake970612@gmail.com>
Date: Mon, 30 Nov 2026 03:43:54 -0800
X-Gm-Features: Aa3M54qk8rAUUXnJigsvBPjymi6LD-OGrmtsx9W7UeOyZ9gZy7mV5co_0RPSnDU
Message-ID: <CALA4Nctrr7F_W-50jYnKW_Up9k7OcM086_y65V4sTXzgpdvZoQ@mail.gmail.com>
Subject: Possible out-of-packet buffer reads: dns_handler,
 dhcp_packet_process_options, 
 and tftp_handler read past received UDP payload length
To: u-boot@lists.denx.de
Content-Type: multipart/alternative; boundary="000000000000b5e96d06617cec35"
X-Virus-Scanned: clamav-milter 0.103.8 at phobos.denx.de
X-Virus-Status: Clean
X-Mailman-Approved-At: Mon, 30 Nov 2026 13:39:28 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=0.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000b5e96d06617cec35
Content-Type: text/plain; charset="UTF-8"

Possible out-of-packet buffer reads: dns_handler,
dhcp_packet_process_options, and tftp_handler read past received UDP
payload length Description

In net/dns.c, net/bootp.c, and net/tftp.c (commit
40bafcab3bea0511eb3925da2f0fdc1df9758e3d, also in v2027.01-rc3), three
network handlers read past the end of the received UDP payload inside the
static receive packet buffer:

   1.

   *dns_handler (net/dns.c:188-193):* Checks &p[12] < e (>= 13 bytes left,
   i.e. 12-byte RR header + 1 byte of rdata), advances p += 12, and
   executes memcpy(&ip_addr, p, 4) BEFORE checking if (p + dlen <= e) (and
   without checking dlen == 4 for DNS_A_RECORD), reading up to 3 bytes past
   e:

   // dns_handler, net/dns.c:188-194
   if (found && &p[12] < e) {
   	dlen = get_unaligned_be16(p+10);
   	p += 12;
   	memcpy(&ip_addr, p, 4);
   	if (p + dlen <= e) {

   2.

   *dhcp_packet_process_options (net/bootp.c:971-985):* Computes uchar *end
   = popt + BOOTP_HDR_SIZE; instead of bounding end by the actual received
   UDP payload len passed to bootp_handler, reading stale RX buffer bytes
   when a short BOOTP/DHCP packet omits 0xFF (END).
   3.

   *tftp_handler TFTP_OACK "windowsize" (net/tftp.c:528-529, 545, 576-578):*
   Line :528 (if (!len || pkt[len - 1] != '\0') return;) and loop guard for
   (i = 0; i + 8 < len; i++) (:545) keep 7-byte option names in bounds, but
   "windowsize" is 10 characters (11 bytes including '\0'). When a TFTP_OACK
   packet ends with "windowsize\0" at i == len - 11, i + 8 == len - 3 < len
   enters the loop, strcasecmp((char *)pkt + i, "windowsize") == 0 matches
   using the trailing pkt[len - 1] NUL, and dectoul((char *)pkt + i + 11,
   NULL) (:578) reads pkt + len past the received packet.

Reproduction

Found by static analysis and confirmed by reading the code; not measured at
runtime.
Suggested fix

   1. In net/dns.c:188-194, check dlen == 4 && p + 12 + dlen <= e before
   calling memcpy(&ip_addr, p + 12, 4).
   2. In net/bootp.c:971-985, pass the received packet len into
   dhcp_packet_process_options and set end = (uchar *)bp + len.
   3. In net/tftp.c:576-578, guard if (i + 11 < len && strcasecmp((char
   *)pkt + i, "windowsize") == 0) before calling dectoul((char *)pkt + i +
   11, NULL).

If you could credit me as a reporter for my contributions to security
advisory I will be thankful.

--000000000000b5e96d06617cec35
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<h1>Possible out-of-packet buffer reads: dns_handler, dhcp_packet_process_o=
ptions, and tftp_handler read past received UDP payload length</h1>

<h3>Description</h3>

<p>In <code>net/dns.c</code>, <code>net/bootp.c</code>, and <code>net/tftp.=
c</code> (commit <code>40bafcab3bea0511eb3925da2f0fdc1df9758e3d</code>, als=
o in <code>v2027.01-rc3</code>), three network handlers read past the end o=
f the received UDP payload inside the static receive packet buffer:</p>

<ol>
<li><p><strong><code>dns_handler</code> (<code>net/dns.c:188-193</code>):</=
strong>
Checks <code>&amp;p[12] &lt; e</code> (<code>&gt;=3D 13</code> bytes left, =
i.e. 12-byte RR header + 1 byte of rdata), advances <code>p +=3D 12</code>,=
 and executes <code>memcpy(&amp;ip_addr, p, 4)</code> BEFORE checking <code=
>if (p + dlen &lt;=3D e)</code> (and without checking <code>dlen =3D=3D 4</=
code> for <code>DNS_A_RECORD</code>), reading up to 3 bytes past <code>e</c=
ode>:</p>

<pre><code class=3D"language-c">// dns_handler, net/dns.c:188-194
if (found &amp;&amp; &amp;p[12] &lt; e) {
	dlen =3D get_unaligned_be16(p+10);
	p +=3D 12;
	memcpy(&amp;ip_addr, p, 4);
	if (p + dlen &lt;=3D e) {
</code></pre></li>

<li><p><strong><code>dhcp_packet_process_options</code> (<code>net/bootp.c:=
971-985</code>):</strong>
Computes <code>uchar *end =3D popt + BOOTP_HDR_SIZE;</code> instead of boun=
ding <code>end</code> by the actual received UDP payload <code>len</code> p=
assed to <code>bootp_handler</code>, reading stale RX buffer bytes when a s=
hort BOOTP/DHCP packet omits <code>0xFF</code> (<code>END</code>).</p></li>

<li><p><strong><code>tftp_handler</code> <code>TFTP_OACK</code> <code>&quot=
;windowsize&quot;</code> (<code>net/tftp.c:528-529, 545, 576-578</code>):</=
strong>
Line <code>:528</code> (<code>if (!len || pkt[len - 1] !=3D &#39;\0&#39;) r=
eturn;</code>) and loop guard <code>for (i =3D 0; i + 8 &lt; len; i++)</cod=
e> (<code>:545</code>) keep 7-byte option names in bounds, but <code>&quot;=
windowsize&quot;</code> is 10 characters (<code>11</code> bytes including <=
code>&#39;\0&#39;</code>). When a <code>TFTP_OACK</code> packet ends with <=
code>&quot;windowsize\0&quot;</code> at <code>i =3D=3D len - 11</code>, <co=
de>i + 8 =3D=3D len - 3 &lt; len</code> enters the loop, <code>strcasecmp((=
char *)pkt + i, &quot;windowsize&quot;) =3D=3D 0</code> matches using the t=
railing <code>pkt[len - 1]</code> NUL, and <code>dectoul((char *)pkt + i + =
11, NULL)</code> (<code>:578</code>) reads <code>pkt + len</code> past the =
received packet.</p></li>
</ol>

<h3>Reproduction</h3>

<p>Found by static analysis and confirmed by reading the code; not measured=
 at runtime.</p>

<h3>Suggested fix</h3>

<ol>
<li>In <code>net/dns.c:188-194</code>, check <code>dlen =3D=3D 4 &amp;&amp;=
 p + 12 + dlen &lt;=3D e</code> before calling <code>memcpy(&amp;ip_addr, p=
 + 12, 4)</code>.</li>
<li>In <code>net/bootp.c:971-985</code>, pass the received packet <code>len=
</code> into <code>dhcp_packet_process_options</code> and set <code>end =3D=
 (uchar *)bp + len</code>.</li>
<li>In <code>net/tftp.c:576-578</code>, guard <code>if (i + 11 &lt; len &am=
p;&amp; strcasecmp((char *)pkt + i, &quot;windowsize&quot;) =3D=3D 0)</code=
> before calling <code>dectoul((char *)pkt + i + 11, NULL)</code>.</li>
</ol>

<p>If you could credit me as a reporter for my contributions to security ad=
visory I will be thankful.</p>

--000000000000b5e96d06617cec35--
