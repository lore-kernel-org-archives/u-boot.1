Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9786606A31D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 16:36:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=qQdUosch;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=XIU3ckL+
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 11BDD8110A;
	Wed,  9 Dec 2026 16:36:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qUGltNORXTCV; Wed,  9 Dec 2026 16:36:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4C347810DF
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796834179;
	b=d8tHwKNlvFiUn0ZhVpcQM295IXPKfhBO2LaNQnUZ2pRqXRuGFMc5b1CyFG5Je0rjp6y9
	 Dg0cWYrh+uoZg8DbyFOVQNa7hG0WqGtvTmsoiplxr1OrfYfEpXnu06aw6tlcrzp33h/M6
	 n3wWi/PP7pmsy/XVAx8nCl08fqIWraGYDDgPMDJOl700oq7xQJu2HzydlSAqDPwAnOjYb
	 oIk3jtvgRtZZ8JTj25FpOPz+6c3Qvrug3Gus/sd2qNQCVn7ESZBtRGnYE0qgkvM0qD6Oo
	 xb9Yn2c2fm7HwzwJ/vUYYqiQbD/3q/rgPaalJvopKZQ/k2/WavEWse0+3xwUip6PtLA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796834179;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=is2G0Dix+/Rjl5L+Cd0DduGpeXUpcpSBnfCttoXqHho=;
	b=cRTTDIQg+xeFtp6xhsK/SJkCs2rmRqXE8v3nwc7vzzzNQNFAJUN0inYcFOzgh2jErx+c
	 LOlWw3kKYJzze38PQWt1zRXK8cEQLAgkkejC1ts7K5qYI/pnq0C7YL9pCMxPYepskRdfq
	 QIzZt8DZP8DY/qcXmW7MqL3wtfpu04DEe/5cm4H7NSwoLmltcnFK7qjAqdJQmze8qc9JF
	 YhpyIljm8Pc4Wse6NNTbbY/Lm3zI0YApkNSBRuz52wtimI8nlM1r7KbRxuW/5IQJc+nut
	 US57yt2lonAFZqGER1Drf7ISG61VLrY9Qqi/orTz9KCMYq0kTWmb4T5sb1wMj4m3YFg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796834179;
	bh=is2G0Dix+/Rjl5L+Cd0DduGpeXUpcpSBnfCttoXqHho=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qQdUoschhwku5t+uvUAQ3Cbwxwa7A9dRHc+9BYpidcktSUhTnF8NeBwNlyMyCWg2K
	 LYwLrzuBBspczC+Rjfbk9Zw33UArIkByEHv+c1cZhA5gujqVFpAM6iZatLPwqOTfqm
	 fqwJLasWHGA5RIF5aI9JG7feYV7WMCQuUWv6e6XnPqR0y34MZ/Nc6mjBv1Tj4JAVII
	 C6ijISnqlTXQhG1dtcOKtfMoukt+3U/p3Jwim2jLrXrS2ORN3QY6KQPnzmXMA7xQ0R
	 4wz/WFZZ4fpdJdH+naP9/TghwGbMrPRQdCrQ15k/tuOQdrhyWRa/fvtS+KlV7pbhtW
	 MLPsjQWf23mrQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4C347810DF;
	Wed,  9 Dec 2026 16:36:19 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 31B8A2FF
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:36:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 22ECA60A6A
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:36:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id POd1AyHSfrkG for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 16:36:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 62A7460A50
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1136"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1136; helo=mail-yw1-x1136.google.com;
 envelope-from=asrinivasan@tenstorrent.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=oss.tenstorrent.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com
 header.a=rsa-sha256 header.s=google header.b=XIU3ckL+
Received: from mail-yw1-x1136.google.com (mail-yw1-x1136.google.com
 [IPv6:2607:f8b0:4864:20::1136])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 62A7460A50
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 16:36:13 +0000 (UTC)
Received: by mail-yw1-x1136.google.com with SMTP id
 00721157ae682-8b4e04eda5aso9307607b3.1
 for <u-boot@lists.u-boot-project.org>; Wed, 09 Dec 2026 08:36:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1796834173; x=1797438973;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=is2G0Dix+/Rjl5L+Cd0DduGpeXUpcpSBnfCttoXqHho=;
 b=XIU3ckL+k/fd1KuZbX7mUwnQoL02eRqMBxyMBgfuataP6ISgV35hMRE9xKMfR1s7hq
 Php+sCjYNCWLfNoRfkdyy2AHryk371seZL1rGgw6D9m/d5AG0yDHB6Hw36tk5DmJY0+I
 98Iwb4jcm66MojdHztGo9TJ2h+cW3QY/HcCyHOYsTTPyxTLeuc3y78p8dtlIXX90R0AZ
 w/JHIRCOumeQU5jrTsQROCD8w0WxHKBBonqppdfwPy/1qRQp5CUv66+zwl4mFlIOfBio
 Posy+anT6jTXmLpBwx1Bi/ZwMLRjeV4zvTWUxr40aTnMay3pzGJj/E22SyzWFg3D52eg
 nfYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796834173; x=1797438973;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=is2G0Dix+/Rjl5L+Cd0DduGpeXUpcpSBnfCttoXqHho=;
 b=ZCWxEDabLXfo/PI0d+ND2HzFCParhswRf+mVxU7ktHyz2VDtniGBiY1fwSiY8YVeLS
 gIX8szYgYCY5ZcsFlaj5wTflFYCc+r7BdA1uO6a32+9fUcnGdNwhB7XysmOU4uRNXYJr
 WPgATyLsUV2bgCfJs4CCfS9js2LKQ/1O4mJybolrPJiEOe8bUDMHf5ALNqGXHMa1zEdH
 KYuchr1hR1443pFv6dYpULqbMKPgGTn6npE0dwIBtxlSIifKuDPvZzp1tjkz9qpvXYvw
 cXT7EI8fUyIsNIavOPnrrSK8iBOOZSOxoB2MHK8UVMJ3aO8XM7rEAE0Dp0+zZstDgdTb
 J19Q==
X-Forwarded-Encrypted: i=1;
 AL+hErEsRwX6I49+AYYpAWwilS3x4w6q29GWJlguKZyH6nmRzNS3ZVgfGSKvW1T86dWSgp/uZAnytys=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+c0gzn8BaCmPWW4j1phTG/wGZUwIv3XEIIN4oi8yBJ9+M47LKc
 1nIkYQUUsa5iLB56yvGuznKWpiqU0hV/Kjx3dKk037lOL3jUpi0Lnfed2jLgcVgd16Bf36yXtzY
 TlbOD1L0=
X-Gm-Gg: AZFdTZeYFaGliM+4423oL4XaDU15Z8WHw2MsUpWlM44wi+6DWGnMJfnkIcZfbkrxX51
 TbLmPk7JR1yhlcKLNazpIFBY37Uz5kzTk48JzOXT0mvtn9BvUFwVloBbpcATHcVScqG5fzipDNa
 /TGuwILDofWnitGRflXKNQ1W3oE9ZFOSGHZsEd97643sDQchNjxaK0SLNJ3FNq7aKoGf4v86xK7
 p+R3KgjToqit6F5805L5WgoYwqdBkJSJDNU8QPuJPZjFP10UAO+0cbZzTexZspBAIi95+LJz2lr
 ML1418kx5kOAFB2bPOybcn7MLsOlpHBID+1zP2VVwKo3sJ2qGavmj/2eSHznp3bfcpvpxewLpgq
 t7bOQJn7aSsQZDpTsDcsws5S9Z6TzmH3qqjlij5QsMPqDKqQ0ZU8Dg6rJ0JChUsrN8DCBJgnQ1G
 Qnu354J4KHs4itBELYNqDU2BHYELN1csuLvtv9gnLkc+Z5IhTNcltAKdp/jJLTuS3ThrVHGaLoS
 AbieULp8FZFwVCht0SYVV0JKo9ZPNStrBS3uJSpIxfA4nKRUhaOWAjtZJU63sPEJicK+0qL1EEn
 3vBV16HU835EDeP6lxCAga/jZPmU6+xEJkSjIxSYA32sMFgnk2OuND5FOB2rLfX90bKkkXXeKGJ
 Zqw0=
X-Received: by 2002:a53:d056:0:20b0:67d:eac4:653d with SMTP id
 956f58d0204a3-6802db3803cmr1188772d50.58.1796834173058; 
 Wed, 09 Dec 2026 08:36:13 -0800 (PST)
Received: from [10.200.24.109] ([12.55.13.134])
 by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-6802caf3b59sm1535802d50.14.2026.12.09.08.36.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 08:36:12 -0800 (PST)
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Wed, 09 Dec 2026 10:35:57 -0600
Subject: [PATCH v5 2/2] riscv: spacemit: Enable AIA FDT fixups for k3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-mimsic_maplic_fixup-v5-2-5d363ddeb328@oss.tenstorrent.com>
References: <20261209-mimsic_maplic_fixup-v5-0-5d363ddeb328@oss.tenstorrent.com>
In-Reply-To: <20261209-mimsic_maplic_fixup-v5-0-5d363ddeb328@oss.tenstorrent.com>
To: Yao Zi <me@ziyao.cc>, u-boot@lists.u-boot-project.org
Cc: Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>, 
 Tom Rini <trini@konsulko.com>, E Shattow <e@freeshell.de>, 
 Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
 Guodong Xu <guodong@riscstar.com>, Raymond Mao <raymond.mao@riscstar.com>, 
 Hiago De Franco <hfranco@baylibre.com>, Yixun Lan <dlan@kernel.org>, 
 Michal Simek <michal.simek@amd.com>, 
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
X-Mailer: b4 0.15.1
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable the RISCV_AIA_FDT_FIXUP symbol for spacemit k3 so that S-Mode
U-Boot marks the M-IMSIC and M-APLIC nodes as reserved in the DT before
passing it to the next stage.

Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
---
 arch/riscv/cpu/k3/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/riscv/cpu/k3/Kconfig b/arch/riscv/cpu/k3/Kconfig
index 5474ac11243..3b95f63ce99 100644
--- a/arch/riscv/cpu/k3/Kconfig
+++ b/arch/riscv/cpu/k3/Kconfig
@@ -14,5 +14,6 @@ config SPACEMIT_K3
 	imply RISCV_TIMER if RISCV_SMODE
 	imply CMD_CPU
 	imply OF_UPSTREAM
+	imply RISCV_AIA_FDT_FIXUP
 
 endif

-- 
2.43.0

