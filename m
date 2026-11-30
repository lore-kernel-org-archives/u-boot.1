Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88A54606A330
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 13:39:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=HnEpPpAT;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hJRAWlgU
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 70AB560721;
	Mon, 30 Nov 2026 13:39:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XPX-VG__gux3; Mon, 30 Nov 2026 13:39:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2B32F60754
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796045971;
	b=QvBTvl0gcqEivuzRJqODLcm9CScWgBCFtnooBPzQ6oJqp/Cj1kNxmgFLcGDHyt15G98P
	 Iz0Vv6WFJttW+qr7MgnnjvxHt902XuPIb4h8Lh0S0EgHKGF1cS0A8gvVHfcGf7WxI4g8O
	 dZvsuN/xIJ/11UEQIMZkuJ8ttkQvyRrjOT8OnRvMm/rny5RN4u698inQHxcSlTIGKOOB3
	 nGhNFD7Iw/HXHnMhr6IpeCcU6Os9JkhGjg2Y7Cbqe2/fYuBKPYTPNEBT3v2X8m9ntrZR5
	 +XOW4yJUXw+XP5iQqaza9sCCNlpazvruQdxQn39/M3PyBzx44d59ArddoZYMO6oE+CQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796045971;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type:X-Virus-Scanned:
	 X-Virus-Status:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=7qgbxokmhpOfFUA7/y/s2hZk6Lf+IkCLvRjT+B97lRQ=;
	b=c4wwibxy13KwvOmqgbaHAHYTeYmsyLY07mmVnqhtgjSj0DTCc58ihxrJCTGXZeTJwsAF
	 AUmbzuk8cyI590LqFZimlttG4fu7vMxJVAih0iEnn/d1QBTTnKtvCwLRr0PQ5+wUin1uB
	 2mBNBlXuNe834YfDiMhYoob06yu7InY2NBiu3nV5Cgglbhy3qPBFvN7izDJrScAbRqUHs
	 KnBFNY/IqDrRQEnkQXIYFXY7isDnJddpczl4p/aJ1EcXHsenOGMvpEwdL7PA273m32oLl
	 cBWBCz8HYmjsmEMP2P92o5x8DRGO+bo13XEXkOkRGdw6TSBVg8NyztZYi5CvkeU1ADQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	spf=fail smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hJRAWlgU;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796045971;
	bh=7qgbxokmhpOfFUA7/y/s2hZk6Lf+IkCLvRjT+B97lRQ=;
	h=From:Date:Subject:To:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=HnEpPpAThHEiEcDAFn7DMg3ZkIDVpUt3XK9w1ojXvLFqPyZ5RtA2QpAQgIh431EI2
	 tcs0lisAgQKtcQ0lf38O3jOpx5jf8oxCzfEG64eHm5ixxM3/y2W5KJxuZKMBgE5HJl
	 zSKgXz4YoI7FX1y1kjLN4ktZzfm2TWE8NLWI+HDgvfwA9XTdpOGLl5IFwTuqM3tTKX
	 jac2sq+OfeXmc17LVmVk7BV2keAvaNEu7YTDBJOB/tpzKbD29Jq1hOG6TYLfD0ehUR
	 mEMQyS3uiqC6SUwvS6zyghp4hylQN1BUjge/jHkl+iC7RcWOD8g+E4sI/9i5twarzg
	 ZpEVt/4NLl0lg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2B32F60754;
	Mon, 30 Nov 2026 13:39:31 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 07C39373
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 11:44:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id DADDA60603
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 11:43:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GQGpxFdapK-a for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 11:43:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 55803605EF
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:238:438b:c500:173d:9f52:ddab:ee01"
X-Comment: SPF check N/A for local connections -
 client-ip=2a01:238:438b:c500:173d:9f52:ddab:ee01; helo=phobos.denx.de;
 envelope-from=blake970612@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; spf=fail smtp.mailfrom=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=hJRAWlgU
Received: from phobos.denx.de (phobos.denx.de
 [IPv6:2a01:238:438b:c500:173d:9f52:ddab:ee01])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 55803605EF
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 11:43:57 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id 39513847DF; Mon, 30 Nov 2026 12:43:56 +0100 (CET)
Received: from mail-oo1-xc2e.google.com (mail-oo1-xc2e.google.com
 [IPv6:2607:f8b0:4864:20::c2e])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id 095DE83FEE
 for <u-boot@lists.denx.de>; Mon, 30 Nov 2026 12:43:49 +0100 (CET)
Authentication-Results: phobos.denx.de;
 dmarc=fail (p=none dis=none) header.from=gmail.com
Authentication-Results: phobos.denx.de;
 spf=pass smtp.mailfrom=blake970612@gmail.com
Received: by mail-oo1-xc2e.google.com with SMTP id
 006d021491bc7-71b7b706946so2245047eaf.3
 for <u-boot@lists.denx.de>; Mon, 30 Nov 2026 03:43:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796039027; x=1796643827; darn=lists.denx.de;
 h=content-type:to:subject:message-id:date:from:mime-version:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=7qgbxokmhpOfFUA7/y/s2hZk6Lf+IkCLvRjT+B97lRQ=;
 b=hJRAWlgUoLFiRTIPi8ZMXLWojmbt0Ii7ttX6SwWkzJA1nkKOSu4d0siuomKynKolLz
 mz3heYK+w6piXJ72KHZTMOPcqYQKBtZHmJ9+3H3bqtVFeBJRs1AcUR/DbTkBVWGqjt1i
 nvZPOGc63LljOVUK+mLbc9xo6ljpR7UYSxlIyxNm+GOLEMD5HltuTYv5CtQbEG3cJlGz
 aKyXfr1KIMfk28bxNfWBbQuTdz6C3n71JrwPhNRETt+PN2DByEvHrzqJzKUET9mxZ9cy
 8nhFWeXOokRjnoSKgtSJwzmzAVasWaHJNrbjkPFjoiYkqJWl1cLnKMz6xXdTD9hPYato
 H+mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796039027; x=1796643827;
 h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7qgbxokmhpOfFUA7/y/s2hZk6Lf+IkCLvRjT+B97lRQ=;
 b=URp0tfhq4Tx509xpx5+enodlRKOkOkV9OXZL2EhMqDGWSTqawuFYqsU1DO+t5vSLLC
 ndsWWz6QbN8L2nDDajANXd5il2M+5Esj8K5zNPxPky/DEZNTQ2uKh+iouYYYYjzAjFX+
 k4Xx5PFca4Pq5R3GcNUYHc8H9JirX4I6OLBFeS1g19Ce8Lne6D0mrJy1D3uEktb89WqF
 FgQ1h2hymsnuIEIqABuBrHS5WoVjlgrgTsUQwG0Q2w1XM4Tv5UOk5YHP7G0xfDqxdXd6
 ugTN5KNSTJMH+CEd0Rld3W+ab/veZJeCo8xoW5xH8FSlICJ+PQoxdwFAUoDxaALbrnvR
 zMHg==
X-Gm-Message-State: APuU4Z+h48Hay/Ebd7pcm3VD8H/T9mQot9RZvKPZhSYJhQKCP615FYPe
 yjIbYyq5fqOAxopxqmwvEITsfjl1yzx5AtQwcCcvUkS/SntPUYb/yd0uoLs6h6U0r6nMC+Agcj8
 s0RTu95IntAHc/0OsW63opLmdycm3StsQygD75rU=
X-Gm-Gg: AZFdTZdNaTuSag/7xybMwcrWvONlSkkUzRiu8qb2LHDBl/lwLpM8SBsVrvlqzU1ft+g
 XauMKd5n3NV/3GnVahLMEJ/TWEfAdPopL/yBEVro9DEAY/8KW+2ck5D7IcIOYycjJeVrN0MbCFw
 k2jQa3AMt0prC11sLsBRmE3he6fql+rLKi6/dyUXQyLwPbSJlK5MBlF+QRjzROZ7GozIeY/XS+S
 xWs1Jz6FxHAI+3mf9ZBVaaRuvMw7ticKGUbBZPFdH+mnxEF8pIG0gdehncyn6+rwBnmkwt2eoPb
 ITV/V8b8RTv+bKIVvYgNGYtXtPfipYqkfaFQKRagEGeyEo3Akbm4Rssn8NW2bcn7Qj05KtIxt4Y
 frjZYkphfhovzDxIM0Ib0zHHwU24arsL0pUI=
X-Received: by 2002:a05:6820:a743:20b0:71a:e96b:d510 with SMTP id
 006d021491bc7-71b39437af8mr17404887eaf.23.1796039027377; Mon, 30 Nov 2026
 03:43:47 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 30 Nov 2026 03:43:46 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Blake Jiang <blake970612@gmail.com>
Date: Mon, 30 Nov 2026 03:43:46 -0800
X-Gm-Features: Aa3M54pYgO6-T8DbADUjS_GVk_pCPhoR-VveduNSxcl7A7j8_baGkAfBailrdKs
Message-ID: <CALA4Ncvc83hceqpdOknKXT5y1aTt2Uq5fjCbnCaQ7tVDOj-7+A@mail.gmail.com>
Subject: Possible infinite loop and out-of-bounds read: dhcp6_parse_ia_options
 omits 4-byte option header advance and IAADDR length check
To: u-boot@lists.denx.de
Content-Type: multipart/alternative; boundary="0000000000003ac82706617cec0c"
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
	MAILING_LIST_MULTI,SPF_FAIL,SPF_HELO_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000003ac82706617cec0c
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Possible infinite loop and out-of-bounds read: dhcp6_parse_ia_options omits
4-byte option header advance and IAADDR length check Description

In net/dhcpv6.c (commit 40bafcab3bea0511eb3925da2f0fdc1df9758e3d, also in
v2027.01-rc3), dhcp6_parse_ia_options initializes ia_option_hdr once
outside the while loop (:270), never updates ia_option_hdr inside the loop =
(
:276 repeatedly switches on the first sub-option=E2=80=99s option_id), adva=
nces
ia_option_ptr by ntohs(...->option_len) without adding sizeof(struct
dhcp6_option_hdr) (4 bytes, :293), uses sizeof(struct dhcp6_hdr)
instead of sizeof(struct
dhcp6_option_hdr) (:280, 285), and reads 16 bytes for DHCP6_OPTION_IAADDR
without checking sub-option length:

// dhcp6_parse_ia_options, net/dhcpv6.c:266-295
static void dhcp6_parse_ia_options(struct dhcp6_option_hdr *ia_ptr,
uchar *ia_option_ptr)
{
	struct dhcp6_option_hdr *ia_option_hdr;

	ia_option_hdr =3D (struct dhcp6_option_hdr *)ia_option_ptr;

	while (ia_option_ptr < ((uchar *)ia_ptr + ntohs(ia_ptr->option_len))) {
		switch (ntohs(ia_option_hdr->option_id)) {
		case DHCP6_OPTION_IAADDR:
			sm_params.rx_status.ia_addr_found =3D true;
			net_copy_ip6(&sm_params.rx_status.ia_addr_ipv6,
				     (ia_option_ptr + sizeof(struct dhcp6_hdr)));
			debug("DHCP6_OPTION_IAADDR FOUND\n");
			break;
...
		}

		ia_option_ptr +=3D ntohs(((struct dhcp6_option_hdr
*)ia_option_ptr)->option_len);
	}
}

When a DHCPv6 Advertise or Reply packet contains an IA_NA or IA_TA option
encapsulating any sub-option with option_len =3D=3D 0, ia_option_ptr +=3D 0=
 never
advances and dhcp6_parse_ia_options spins forever during network boot.

By contrast, the outer option loop in dhcp6_parse_options
(net/dhcpv6.c:319-326,
368) advances by sizeof(struct dhcp6_option_hdr) + option_len (note :320
also writes sizeof(struct dhcp6_hdr) where struct dhcp6_option_hdr is 4
bytes) and checks option_ptr + option_len > rx_pkt + len.
Reproduction

Environment: macOS 27.2.0 (arm64), Apple clang 21.0.0 (clang-2100.3.34.2).

Built a standalone harness lifting dhcp6_parse_ia_options (
net/dhcpv6.c:266-295) and passed an IA_NA option containing a 4-byte
sub-option with option_len =3D 0:

clang -O0 -g standalone.c -o repro && ./repro

The process hung indefinitely (> 2.0s timeout) because ia_option_ptr +=3D 0
never progressed. Updating ia_option_hdr on each iteration and
advancing by sizeof(struct
dhcp6_option_hdr) + sub_len with bounds checks completed immediately (0.00s
).
Suggested fix

Compute uchar *ia_end =3D (uchar *)ia_ptr + sizeof(struct dhcp6_option_hdr)=
 +
ntohs(ia_ptr->option_len); (already bounded against rx_pkt + len by
caller), update ia_option_hdr =3D (struct dhcp6_option_hdr *)ia_option_ptr;
inside the loop, check remaining bytes before reading header and IAADDR /
STATUS_CODE payloads, and advance ia_option_ptr by sizeof(struct
dhcp6_option_hdr) + sub_len in net/dhcpv6.c:266-295:

static void dhcp6_parse_ia_options(struct dhcp6_option_hdr *ia_ptr,
uchar *ia_option_ptr)
{
	uchar *ia_end =3D (uchar *)ia_ptr + sizeof(struct dhcp6_option_hdr) +
ntohs(ia_ptr->option_len);

	while (ia_end - ia_option_ptr >=3D (ptrdiff_t)sizeof(struct dhcp6_option_h=
dr)) {
		struct dhcp6_option_hdr *ia_option_hdr =3D (struct dhcp6_option_hdr
*)ia_option_ptr;
		u16 sub_len =3D ntohs(ia_option_hdr->option_len);
		uchar *sub_data =3D ia_option_ptr + sizeof(struct dhcp6_option_hdr);

		if (ia_end - sub_data < sub_len)
			break;

		switch (ntohs(ia_option_hdr->option_id)) {
		case DHCP6_OPTION_IAADDR:
			if (sub_len >=3D sizeof(struct in6_addr)) {
				sm_params.rx_status.ia_addr_found =3D true;
				net_copy_ip6(&sm_params.rx_status.ia_addr_ipv6, sub_data);
			}
			break;
		case DHCP6_OPTION_STATUS_CODE:
			if (sub_len >=3D sizeof(u16))
				sm_params.rx_status.ia_status_code =3D ntohs(*((u16 *)sub_data));
			break;
		default:
			break;
		}

		ia_option_ptr =3D sub_data + sub_len;
	}
}

If you could credit me as a reporter for my contributions to security
advisory I will be thankful.

--0000000000003ac82706617cec0c
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<h1>Possible infinite loop and out-of-bounds read: dhcp6_parse_ia_options o=
mits 4-byte option header advance and IAADDR length check</h1>

<h3>Description</h3>

<p>In <code>net/dhcpv6.c</code> (commit <code>40bafcab3bea0511eb3925da2f0fd=
c1df9758e3d</code>, also in <code>v2027.01-rc3</code>), <code>dhcp6_parse_i=
a_options</code> initializes <code>ia_option_hdr</code> once outside the <c=
ode>while</code> loop (<code>:270</code>), never updates <code>ia_option_hd=
r</code> inside the loop (<code>:276</code> repeatedly switches on the firs=
t sub-option=E2=80=99s <code>option_id</code>), advances <code>ia_option_pt=
r</code> by <code>ntohs(...-&gt;option_len)</code> without adding <code>siz=
eof(struct dhcp6_option_hdr)</code> (<code>4</code> bytes, <code>:293</code=
>), uses <code>sizeof(struct dhcp6_hdr)</code> instead of <code>sizeof(stru=
ct dhcp6_option_hdr)</code> (<code>:280, 285</code>), and reads 16 bytes fo=
r <code>DHCP6_OPTION_IAADDR</code> without checking sub-option length:</p>

<pre><code class=3D"language-c">// dhcp6_parse_ia_options, net/dhcpv6.c:266=
-295
static void dhcp6_parse_ia_options(struct dhcp6_option_hdr *ia_ptr, uchar *=
ia_option_ptr)
{
	struct dhcp6_option_hdr *ia_option_hdr;

	ia_option_hdr =3D (struct dhcp6_option_hdr *)ia_option_ptr;

	while (ia_option_ptr &lt; ((uchar *)ia_ptr + ntohs(ia_ptr-&gt;option_len))=
) {
		switch (ntohs(ia_option_hdr-&gt;option_id)) {
		case DHCP6_OPTION_IAADDR:
			sm_params.rx_status.ia_addr_found =3D true;
			net_copy_ip6(&amp;sm_params.rx_status.ia_addr_ipv6,
				     (ia_option_ptr + sizeof(struct dhcp6_hdr)));
			debug(&quot;DHCP6_OPTION_IAADDR FOUND\n&quot;);
			break;
...
		}

		ia_option_ptr +=3D ntohs(((struct dhcp6_option_hdr *)ia_option_ptr)-&gt;o=
ption_len);
	}
}
</code></pre>

<p>When a DHCPv6 Advertise or Reply packet contains an <code>IA_NA</code> o=
r <code>IA_TA</code> option encapsulating any sub-option with <code>option_=
len =3D=3D 0</code>, <code>ia_option_ptr +=3D 0</code> never advances and <=
code>dhcp6_parse_ia_options</code> spins forever during network boot.</p>

<p>By contrast, the outer option loop in <code>dhcp6_parse_options</code> (=
<code>net/dhcpv6.c:319-326, 368</code>) advances by <code>sizeof(struct dhc=
p6_option_hdr) + option_len</code> (note <code>:320</code> also writes <cod=
e>sizeof(struct dhcp6_hdr)</code> where <code>struct dhcp6_option_hdr</code=
> is 4 bytes) and checks <code>option_ptr + option_len &gt; rx_pkt + len</c=
ode>.</p>

<h3>Reproduction</h3>

<p>Environment: macOS 27.2.0 (<code>arm64</code>), Apple clang 21.0.0 (<cod=
e>clang-2100.3.34.2</code>).</p>

<p>Built a standalone harness lifting <code>dhcp6_parse_ia_options</code> (=
<code>net/dhcpv6.c:266-295</code>) and passed an <code>IA_NA</code> option =
containing a 4-byte sub-option with <code>option_len =3D 0</code>:</p>

<pre><code class=3D"language-sh">clang -O0 -g standalone.c -o repro &amp;&a=
mp; ./repro
</code></pre>

<p>The process hung indefinitely (<code>&gt; 2.0s</code> timeout) because <=
code>ia_option_ptr +=3D 0</code> never progressed. Updating <code>ia_option=
_hdr</code> on each iteration and advancing by <code>sizeof(struct dhcp6_op=
tion_hdr) + sub_len</code> with bounds checks completed immediately (<code>=
0.00s</code>).</p>

<h3>Suggested fix</h3>

<p>Compute <code>uchar *ia_end =3D (uchar *)ia_ptr + sizeof(struct dhcp6_op=
tion_hdr) + ntohs(ia_ptr-&gt;option_len);</code> (already bounded against <=
code>rx_pkt + len</code> by caller), update <code>ia_option_hdr =3D (struct=
 dhcp6_option_hdr *)ia_option_ptr;</code> inside the loop, check remaining =
bytes before reading header and <code>IAADDR</code> / <code>STATUS_CODE</co=
de> payloads, and advance <code>ia_option_ptr</code> by <code>sizeof(struct=
 dhcp6_option_hdr) + sub_len</code> in <code>net/dhcpv6.c:266-295</code>:</=
p>

<pre><code class=3D"language-c">static void dhcp6_parse_ia_options(struct d=
hcp6_option_hdr *ia_ptr, uchar *ia_option_ptr)
{
	uchar *ia_end =3D (uchar *)ia_ptr + sizeof(struct dhcp6_option_hdr) + ntoh=
s(ia_ptr-&gt;option_len);

	while (ia_end - ia_option_ptr &gt;=3D (ptrdiff_t)sizeof(struct dhcp6_optio=
n_hdr)) {
		struct dhcp6_option_hdr *ia_option_hdr =3D (struct dhcp6_option_hdr *)ia_=
option_ptr;
		u16 sub_len =3D ntohs(ia_option_hdr-&gt;option_len);
		uchar *sub_data =3D ia_option_ptr + sizeof(struct dhcp6_option_hdr);

		if (ia_end - sub_data &lt; sub_len)
			break;

		switch (ntohs(ia_option_hdr-&gt;option_id)) {
		case DHCP6_OPTION_IAADDR:
			if (sub_len &gt;=3D sizeof(struct in6_addr)) {
				sm_params.rx_status.ia_addr_found =3D true;
				net_copy_ip6(&amp;sm_params.rx_status.ia_addr_ipv6, sub_data);
			}
			break;
		case DHCP6_OPTION_STATUS_CODE:
			if (sub_len &gt;=3D sizeof(u16))
				sm_params.rx_status.ia_status_code =3D ntohs(*((u16 *)sub_data));
			break;
		default:
			break;
		}

		ia_option_ptr =3D sub_data + sub_len;
	}
}
</code></pre>

<p>If you could credit me as a reporter for my contributions to security ad=
visory I will be thankful.</p>

--0000000000003ac82706617cec0c--
