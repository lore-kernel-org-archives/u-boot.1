Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 665AA606A6A0
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 16:53:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=yOGCpIHl;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Si5j+fCY
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 40D2960B59;
	Fri, 11 Dec 2026 16:53:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nWUVqAxFmDRy; Fri, 11 Dec 2026 16:53:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 76F0860B4E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797008038;
	b=OkRvMYx5oMf6LwEkOZUEnGWhLZPB9bG53MgdS+sVGPFPvadBo5gk+YLXi+9fmadtmdxn
	 QPrHBNkcGeY3SE837j/QwrfXtv4ipie7c64ESeJT/U3KX3nL4D1j7AvICYAaQzXEN96vj
	 HWZgKFBMoo+0J5tOg8qZk5+H8knSY12MB4LbJT7RK+u6w0PEaZyAAWsaHmb0O0XpNXxzw
	 UjLnAA+pwonPQWkElrMhLpyWbH/ci4C0WEjP/uTYUIlIEuIF0BAo4+6ulKw4o6hYmsme8
	 OcrfuSJJTXGaGppTWI0W1YJCbrIXF1DYF5SlyhKPIxZItK9wZ1stbla+9bKaiQ4XJLw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797008038;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=GtOnP4dvkBzt5t7mrkhntF+eLYx77SEb/JZu1CI9H4M=;
	b=rQ8EFkpJK20h7ZyZqI7zhRZpx+Gef+DFjjuFyc7b1Q25Sa6BsdqEBl9zZShfReVy2+BP
	 tpoovIruowD6vl7Cxh2RpgPsULoy0XcNN6OKuxf2HhPcrJk0oj3MWKUFzw8QUGLKw0cuJ
	 oZiTOBqimFTNq2Ix/BsJFS84OKoE02hAqykImEDPkjjpZtNjCT3F1WX7NtVZxRdm5FupT
	 V+o0DgeWsgT7qhAowxtaXaFkUG8OxZxs5D2wj5rIU8Lh6yHCGrAigo7+sxAchKbBXt2Jh
	 FB3oQ0xzfJmGkf103Fe1TfwKVoXJONsZvESaXpPCq9X2afvWfh+sEXVFQ1a60Je25fg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Si5j+fCY;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797008038;
	bh=GtOnP4dvkBzt5t7mrkhntF+eLYx77SEb/JZu1CI9H4M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=yOGCpIHlY19eMZEdWIou+zo7ZB4kvY0OCcMUbo6DzmNfE1qFl24QTOu+BcS0Di8CS
	 bcG8AD5kYnUCRXywJVmxQqvaQn7bGatj2uQ0erSChOBZ3/S9b+DMoaqrR6l3AWdvQ2
	 KduIrkBldltUv5jUwHdEOlSQlRQJwUBZ046fJXCSUDIxxUcZFlkBfOB2m0XbYbZjt6
	 2W/FrfOSuq4bBMal8IJMPdDQuGO9XPsy94bqFOQFqZLDpx6RZjZLtoSMuHW8pXoyuK
	 1flcBbA5oq+a0TcdDeGBhJ8+Q2dO8XhzucERSeznjzKD9j/ApZ6u7nEq4fA7Vmera8
	 Lf8k5q2CGutHw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 76F0860B4E;
	Fri, 11 Dec 2026 16:53:58 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 8A5A4111
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 16:53:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 6F1A760B22
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 16:53:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id m0CVi7-rQRCj for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 16:53:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8C57E605F3
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c34"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c34; helo=mail-oo1-xc34.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=Si5j+fCY
Received: from mail-oo1-xc34.google.com (mail-oo1-xc34.google.com
 [IPv6:2607:f8b0:4864:20::c34])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 8C57E605F3
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 16:53:52 +0000 (UTC)
Received: by mail-oo1-xc34.google.com with SMTP id
 006d021491bc7-71b7b706946so442140eaf.3
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 08:53:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797008031; x=1797612831;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GtOnP4dvkBzt5t7mrkhntF+eLYx77SEb/JZu1CI9H4M=;
 b=Si5j+fCYoVKrTBAMv0h20kA24hrAJim4tk/NrJ1W4PGXTSgg4VkBULhCvv51gsj7hV
 NkHt7oNc1Anv+czUiU6xC6oolko4VIYYy5+sDe9xCZAG0/cvz35ss0fhDGOd4Or/IEsj
 ltToKs4gUZQx7rRt+mi8FEHW8+zH5QI5+/vwd0sJntPEUJ5vCX5tldvL52cvZjYQ7zA0
 my4ghn2ba7+fQkdYFb/UebZOEax+J8tdVe2XyiQVvQChXJHj/7Y+zLznYwGHPFqBtqBv
 I52vuz6rB1n7XkOBFiGQ8XP4pAWi0sifeae6D2AA/vpY96jCBDjLiGfU4vZasQ23zy6u
 537g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797008031; x=1797612831;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=GtOnP4dvkBzt5t7mrkhntF+eLYx77SEb/JZu1CI9H4M=;
 b=PdCzU4k3GAeqjYPooOtwcYW2uPYAw9rCi7SquMxbnUU5ioxR/n/WJXzXKWlQZsbStv
 SFZZLCl2PH13Tg/WE5QAjj9Xnyusp6GFiEULeJ9wADKquAxm0Z6XkOdwE+WPQzftr/F6
 EIJUDJ/z5UHRiwasnRgXxMgXm0MO0wXavbl9180Gy03jeeUJTf4RYhhPwhwWIM+CiXw/
 ziOWP4Eqivo7MwvadCFChu6nvcIgdcEMaQvw+H+Msq5AuPJm5dMUkmpPrxzUxfVGysBO
 i7lQ0eUfAI90opczwq8632ho77eW7Ru+9k7vnwTzWjkcFCh1wtfueRve9kQlYtpEgBLG
 az8A==
X-Gm-Message-State: APuU4Z/ZgwE2x8EfOUmrZVGiMTuMqnqbNwRRNUpmGjkhoq33aE7kIOAZ
 mdbYaUQkx+AFbAv3d60qCFABZup8JGy3skZjpWSNuABqW340+b/OQETIVTF5onp/Wf0=
X-Gm-Gg: AZFdTZec1pEJgMk50ZBk7Qh/mTTM448mdDN4z235dxd7eI9GHCheEchdDzpC5NK2b6I
 9JYvWKNViSu9qFVt3S73vqESU2bCdsHvzJGxU2Fg5Dcc7pKwDYifO3RS8pDZIDEPLQvEYCMui/C
 jNfdHMweT6WjmaniULk0UV2mWNoMulVYnT+xRFmL54lYuZrGljC/5voHSTKYded0HL6M+mKuTn6
 1tfvHzQMbVydQuf57c5oEROymyuglNr9jAebEul/PDkAG/ALuY4xUqXNzYrBLvvQtRbr6jI/PYK
 3d114uEWUH6aZR4x+AbcuLE9Lr7HnLY7Sv2OrG0cQAZjzFwgQsEzk/zSXt1JC56YMI2gAR0reDe
 7CIIp2YxAClgWsJQwGa6NKlzAEDSQWr/a5n/IAQXrO9e0wM38g1Z6YlOdhgssRhpswLpQD5YyBX
 20iEvVqwiB7wdkz3PYCMASIgTvxs1UAXbPL8g0k9CkgNVfIEsUtWQykt0gB0NnK0FNiRs8KKLHB
 zh7jfG7ElBquiROv3BQhNcdyYn9fUz17itjuFD5/djmMxLQvuU/vl67K2jYdlx/oQmL4UDsKVE6
 kRlKP0B3f111uQBz18KxXjvVOz5Q5KEtB+SA6TRPpMMyzjEf60iJMG8=
X-Received: by 2002:a05:6820:1355:b0:6f6:96f1:1b5 with SMTP id
 006d021491bc7-71c4ceffe4fmr2148908eaf.18.1797008031213; 
 Fri, 11 Dec 2026 08:53:51 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:508b:5afc:8cc2:e618])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71c507bcca3sm2137715eaf.9.2026.12.11.08.53.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 08:53:50 -0800 (PST)
From: David Lechner <dlechner@baylibre.com>
Date: Fri, 11 Dec 2026 10:51:53 -0600
Subject: [PATCH 3/8] arm: mediatek: mt7988: probe DRAM without a memory
 node
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-mt7988-bpi-r4-v1-3-92c9dd8019d9@baylibre.com>
References: <20261211-mt7988-bpi-r4-v1-0-92c9dd8019d9@baylibre.com>
In-Reply-To: <20261211-mt7988-bpi-r4-v1-0-92c9dd8019d9@baylibre.com>
To: Ryder Lee <ryder.lee@mediatek.com>, Weijie Gao <weijie.gao@mediatek.com>, 
 Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Igor Belwon <igor.belwon@mentallysanemainliners.org>, 
 Julien Stephan <jstephan@baylibre.com>, 
 GSS_MTK_Uboot_upstream <GSS_MTK_Uboot_upstream@mediatek.com>, 
 Peng Fan <peng.fan@nxp.com>, Jaehoon Chung <jh80.chung@samsung.com>, 
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>, 
 Tom Rini <trini@konsulko.com>, Stefan Roese <stefan.roese@mailbox.org>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Sam Shih <sam.shih@mediatek.com>
Cc: u-boot@lists.u-boot-project.org, David Lechner <dlechner@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1042; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=MqB57VENfwj3dtsZkJR4nrkqw5VTmVb9o7lzPQpVVDg=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrHCp+ClnAgjQUcEOrocu/85vO063kN13InprUg
 nZc+sER09GJAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxwqfhYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/AOWIH/Ru24xjlEVfAh8fLbCkX5uV1ftbzUJ9TVgEry+g
 4fFpZwAHXhVsPeh1wc4B+m2nkfUIre/cPMbYwq9/aqYehMvL37ZHaGUZMdCyMg9m3gmrGYfEMIW
 Mm4wzF2vVGd3oD+2DaQrG0MJp0xm5xvjQQhRqdFu4iFFw1clDdE00L0u/F3ceTsbbGVkjIHy8q7
 yGG+3JZmBXmoQmnHc4KmO8YQdTjZBZv/lPL8JHOn9saFa+1DGCB+Rx6A3QYXAzksNc+QEEBh1r3
 97AW7ioxB6o8OM7dBNEsqvS2f4ywjjlWg/4vzfsRUgSqcWfRgTm2HmcrUP5/dhgm/N/czobp4Su
 ULAs=
X-Developer-Key: i=dlechner@baylibre.com; a=openpgp;
 fpr=8A73D82A6A1F509907F373881F8AF88C82F77C03
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fall back to the default DRAM base address and probe the size when the
devicetree has no /memory node.

The upstream Banana Pi BPI-R4 devicetree has no memory node, since the
board comes with different amounts of DRAM, so dram_init() failed with
it. The size is probed in either case, so only the base address needs
a fallback.

Signed-off-by: David Lechner <dlechner@baylibre.com>
---
 arch/arm/mach-mediatek/mt7988/init.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/arm/mach-mediatek/mt7988/init.c b/arch/arm/mach-mediatek/mt7988/init.c
index 5b37a91cd72..1db4767121c 100644
--- a/arch/arm/mach-mediatek/mt7988/init.c
+++ b/arch/arm/mach-mediatek/mt7988/init.c
@@ -19,8 +19,9 @@ int dram_init(void)
 	int ret;
 
 	ret = fdtdec_setup_mem_size_base();
+	/* Some boards have no memory node, so fall back to the default base. */
 	if (ret)
-		return ret;
+		gd->ram_base = CONFIG_MTK_MEM_MAP_DDR_BASE_PHY;
 
 	gd->ram_size = get_ram_size((void *)gd->ram_base, SZ_8G);
 

-- 
2.53.0

