Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 098A3606A31A
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 14:26:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=bnVIloJO;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=M30Af+oi
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BBD3A810CC;
	Tue,  1 Dec 2026 14:26:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VJQeRedhh49Z; Tue,  1 Dec 2026 14:26:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C7FB181106
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796135212;
	b=TUoXb9Gif0y9lByZspNL2xGd71ppc+WJ1Mt4+KCGYV9XrSwKaudu1767Yxn/craKxFzx
	 hSh2VCWjWImE3nMhNwRqzIvRY2FSP2/6WvRzOx6BtV8HMm5IX3tj9v54VS95KIbbqYDOZ
	 OUzDzHJBorvXfbZ7JIxkQDPl5xSLW3F5/4+zaTDOOysqxFID9wHaVD/PLgfejOLTcRn5p
	 DZ9LmBaptE0Z/+aRfVQ6ioP1K8qeQoSiSCsBhmR/Xzvrn3kzTycao8ZbBso/PsW2DW8Xg
	 hWmCSY6wx6b+nXUsDIBjGoQMu+QLEvITwmzpSDXGnBYjk+3TR/9I0CYNr251fT1p4EA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796135212;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=HlDfn4u+Yn4N3tPcW4UBNRWaiOkhMlwOMxGLdk5ZnK0=;
	b=DgUa2rN+tgKT6TBu0OuQRGQVO8TAqINDWXnAjGHKOhZA0ElJD4cz7EJON/PMsTHidZIB
	 ww7rdB0c1q8JdYCCw/TxbOABtmJBPQa0ziv37D4L0FqD8XV2brD8vMGecWHHcxiB1f1LA
	 y9fYCjm26UN8I2CUgUv90bZuILvmRsz2MkqlwluLtNJ8RaKhf8FqLRGBI5EXrLlT8i5dm
	 /esN15g6z7NQy5vJJY+zYCUqbgWdPqwOpv7d6XmCt/yWwzq3ayUcCMawRFJzVMkb0nNCd
	 AKlM43pL3ZAKDtWyQmx6SnnH9sVaJusTFB6bpE7OnuN14Un3r1UZgND8iaE7ehjOrPA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=M30Af+oi;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796135212;
	bh=HlDfn4u+Yn4N3tPcW4UBNRWaiOkhMlwOMxGLdk5ZnK0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=bnVIloJOmYEtcEPP5OIGPgq9hNLayrOUFYdfgBlyVlFJ1zZT5Jo6Dt6ANlH0JTXSa
	 n3bLyZ1ry2L4AqgzVuPd7IUEVVuTfUI9jYYsKWlLwNFFVUe79CcN4E3iuXkpPoLSGO
	 ElN2TzbAxBGxvwZ2e5iFw5urS4yj6i8B/6zMXRwqhCoHRz2KOtwPIT/l1GBXdp8hjZ
	 8HDC7EAh+Di2tVT9J/eU7XyVjw7qcM3iey2SJoS+K6QQO44X7Pe9SseiMTLtHUU8mV
	 lJKJ4SiCuv0/yYWo71VdhIR8Tr7lCYsQqmwC/EqTwB+PfDS/laKuD0tRAM5LipY9Wr
	 iXfMvPsm8OdyQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C7FB181106;
	Tue,  1 Dec 2026 14:26:51 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0DD9D373
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 14:26:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id EEB33810FD
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 14:26:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Vt-zEEFGICjo for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 14:26:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E68D9810ED
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::a2c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::a2c; helo=mail-vk1-xa2c.google.com;
 envelope-from=hfranco@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=M30Af+oi
Received: from mail-vk1-xa2c.google.com (mail-vk1-xa2c.google.com
 [IPv6:2607:f8b0:4864:20::a2c])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E68D9810ED
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 14:26:46 +0000 (UTC)
Received: by mail-vk1-xa2c.google.com with SMTP id
 71dfb90a1353d-5ee1e4e3abcso4232695e0c.1
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 06:26:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796135206; x=1796740006;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HlDfn4u+Yn4N3tPcW4UBNRWaiOkhMlwOMxGLdk5ZnK0=;
 b=M30Af+oiMBwmvUKtvPNBOc1K3ju/Au7Gp5aJ0C92J72OOFmWBl841SP1HK7MLLocMg
 POmVYeyFgrpHgurg9qXWVv75QbR+oOvd6vAMS1n3gUI1Bzdkm7SfLU1zPc0naFfI9dNE
 uLPPhyTzSNYJRhcwcbmuhtSyLRQAF7h7NRoIrHBe6Fr2iCQQ5SW0b6ECrJMd8Iy5XCW0
 F4G6sggCyO7BKI4rPfeHUr3LfX2mKyusWOKndYh9yNaA4L+0d87fbuQ8qCRrfHQ2b+S4
 9pXlLtzzCDK7BALmLjgf8cYIl9KuqOEmKY+RHiWwkVUXtsllTBuFLasX/+E00r5qg/2S
 WfPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796135206; x=1796740006;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=HlDfn4u+Yn4N3tPcW4UBNRWaiOkhMlwOMxGLdk5ZnK0=;
 b=1e/R5+o8r6B+fMQocDjgFea6TOiCrRo34p8PkFpKazYQLph7WK73Wsz4gSAAAHPjRS
 U+nOQhUW1XuzKm9dVgyjG5ExpTOG3Djwba+fwq60cN/2aqQiMCgPK1Jrb1I3Tfzs+9ji
 31ASLimRAP/pnr7eWJEpf8tNitMyunElMDSBCpWZgFDORzUsWb+ksKgcYXw/bvakYEkN
 tsPxt9D7MeFcv+FiTjox+f+TZzkVdXO7eEdasqn2l0pqs48yKmrBeaFYG18SWgshpYy9
 R4tIzWnLV/ysbEz+MmXUljSpChr8FBpw5pODX8Mg9EJALU07wmmAtrVQa+ljZ1jPgQ3v
 fPNg==
X-Gm-Message-State: APuU4Z/d6gn1zhrNvm8hmKTeKFIIZhfB1v4SmPpsz0EdldmJKlbozR0k
 gl+51qldYcRg/utXP5wZrRiaIcQl0YAH1Pni9seTDYQe8GvvYKUgBXkjZCisFIyni30=
X-Gm-Gg: AZFdTZeiijkX9hlrqoP1yBHAhNaXVvBQJhATai1M2FHrHmaKJO60L6y6PRRfl2cc70S
 4Medh8kPBz/UvervfBIgTxrBJerFArsSCs8HhDa4I9pvJCP1lzWkQkUSGOKgh4Nfq6xM5oO0vb4
 p3MFrCrAHZ7TLnNtIYaexGgodgNPS7eqLoxYFM8ZSetotl0u4k43r67JE5zxL4CagpSQgMEJihN
 oD3aJA5z8KgsEht4Kxk5ZMSdFL52tqDqLNrMwJbVdYi7yNa/1NwcoWx0pGtUNA0CQ9zA1Zb/xlo
 b78QnGbly2g9i2KxaZXU0K+j/h70VUxodXB7tIiXXpaGb6rBPaQhVpjZrBD8vrJVTepUKlQEh1T
 BuW3/FQwVQmx5GTdJBr4Otp/LDXmKVyD2VW5P0qDWLlbQ15XI97yNxS3G7pEZsInyE31y0apqr2
 7wC/kc6MIP3V73Hh/3DQg60BVp5J1A7j2iUqyevglBz3WsLWHXG/H0j5Pi/D/nX4q/Wx4CGalWX
 e2PUHMM0+XEBptiakbF7EP9dkRV6tvBI5wgqA/t1gELsmqYjYmrRAKkccZ3+aHQA37aWgS4421i
 xSMltJWJMajH+o8IHo78VAW4nyrvBBeeQZ5tQ9GEiEUbAzcGlaeOTgpnerNt0/BvWjSecblPNgX
 dztBW4mme7g==
X-Received: by 2002:a05:6122:1784:b0:5dc:d0cb:7d74 with SMTP id
 71dfb90a1353d-5ee8adf3de4mr23837487e0c.2.1796135205706; 
 Tue, 01 Dec 2026 06:26:45 -0800 (PST)
Received: from [127.0.1.1] ([2804:14c:4c5:8bf0:2981:b589:f3d:704d])
 by smtp.gmail.com with ESMTPSA id
 71dfb90a1353d-5ee91a4e0cfsm36130359e0c.13.2026.12.01.06.26.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 06:26:45 -0800 (PST)
From: Hiago De Franco <hfranco@baylibre.com>
Date: Tue, 01 Dec 2026 11:25:48 -0300
Subject: [PATCH v2 8/9] doc: board: sophgo: milkv_duo: update documentation
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-milkv-duo-spl-v2-8-23f9131f7b73@baylibre.com>
References: <20261201-milkv-duo-spl-v2-0-23f9131f7b73@baylibre.com>
In-Reply-To: <20261201-milkv-duo-spl-v2-0-23f9131f7b73@baylibre.com>
To: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>
Cc: Tom Rini <trini@konsulko.com>, Leo Liang <leo.liang@sifive.com>, 
 Tim Ouyang <tim609@andestech.com>, 
 Kongyang Liu <seashell11234455@gmail.com>, Simon Glass <sjg@chromium.org>, 
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, 
 Lukasz Majewski <lukma@nabladev.com>, Zhuxu Ran <zhuxu_ran@zohomail.com>, 
 Andrei Lalaev <andrey.lalaev@gmail.com>, 
 =?utf-8?q?Jo=C3=A3o_Paulo_Gon=C3=A7alves?= <jpaulo.silvagoncalves@gmail.com>
X-Mailer: b4 0.14.2
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

List the drivers already supported in mainline, fix the grammar of the
sentence introducing them and add a blank line before the list to fix
its indentation on https://docs.u-boot-project.org.

Signed-off-by: Hiago De Franco <hfranco@baylibre.com>
---
 doc/board/sophgo/milkv_duo.rst | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/doc/board/sophgo/milkv_duo.rst b/doc/board/sophgo/milkv_duo.rst
index cb2ed1ad9879faf0bd80185be912cfc8ecb02de4..d99a945a61f8bd89666dc4a6ed2eb6c12522d7cb 100644
--- a/doc/board/sophgo/milkv_duo.rst
+++ b/doc/board/sophgo/milkv_duo.rst
@@ -9,8 +9,11 @@ The CV1800B is a high-performance, low-power 1+1 64-bit RISC-V SoC from Sophgo.
 
 Mainline support
 ----------------
-The support for following drivers are already enabled:
+Support for the following drivers is already enabled:
+
 1. ns16550 UART Driver.
+2. Synopsys DesignWare MSHC Driver.
+3. Synopsys DesignWare Ethernet Controller.
 
 Building
 ~~~~~~~~

-- 
2.47.3

