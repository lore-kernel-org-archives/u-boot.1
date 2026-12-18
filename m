Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6851A606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 09:51:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=FPEMj0B9;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=E4gTosFi
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 43EEE40D54;
	Fri, 18 Dec 2026 09:51:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id H3FeKFkDD-61; Fri, 18 Dec 2026 09:51:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8799340FC5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797587489;
	b=P9Klx8SdKI0foT3Iy/Y3Ux+4fnKV0MuPYdtp0yZbP2ZiDgtC6etn62gHttTfBSGbzbx8
	 iHTu7dbjdjZZY6dZS1hWDK69Fw7Gk+qVGPdBeKdnLmR+laxsPnx0QgTSNY++ivwrpWaBU
	 47uebtNjocnb/f/ClIWM8tM0pws1hU/CPaPdO9R860SFVOfnje6ydHNVaqbqzai84xiuj
	 /yfzgRNVY6L/Pyo7Z2QMBNWTpA4BUxl6wLlU/8vU9ZD1qe7fTXMQDfjfqUGbW5FStSi7r
	 fSK9QhvYivLpKrsceiHdVc/CnUJ7wAU2uRiLTgeaQ6WD+ZXaLQXUUfTw3DfVhb+eWbw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797587489;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=SnE+EftWJvAAJDP2mf7xyHcEw4ZpItkf9DSr3Ky+P4o=;
	b=TRLGnxBjge2ukIwTQTFgfFwboyDmkPIHcht3W6GzqzA5vB6hMbQMsRNmKHzWP/1vqqUC
	 mTJfQRIhrpTh/5ccc48FYQYpB4mJgDvNfOA0YOLsbgbzH/XIhQLgSWmnW/o3/jWVhVgv1
	 UZ3LLUgJ3UPQzkzLx1Dg+OZ2dzUPG+hbtCpAbqh1tkXt4lJnZ2F74jpeB/NS7vSHxZUs6
	 1ot2anVZVu/VIG8OoimEnpo9IJ4pdNQ5sZ6kPHd6Hgan8gnIZd8qdOhVS8Xspm7XUIPdp
	 rUbhAJpe0MnRrTwtJoqQDBx0zCADKYrQAd9W1Y4t4V+/BLVpE6lMyUcFq4Qg9OgvmOg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797587489;
	bh=SnE+EftWJvAAJDP2mf7xyHcEw4ZpItkf9DSr3Ky+P4o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FPEMj0B9A8zwGxRaPoHypEvvi54WS7FugEgScJTa3UMvIZQzpN+IEDI4LNWkfKS0k
	 JL1vdhsk7vm3W0o0dmAmrxOXGqhgu9FXx0owdX2cr+xr+QQfVHbg1Escly8TnAgGxw
	 BarSDrflN2W5f0KnyO0EtTgv587W8oTGmbWj647ty5UMjx455pWl3OEya0jR+hskA7
	 545gMDaQaSvs6BBhJY5DJ3VGuvf3qNySp0Yn4u5MNsaJi56b/CM5IIYxeH1BPGhO42
	 jfuuie4doPfPNbWMjTsB5CLzx00ymV8VmHKXjfeWVoYokGo68eF3rrBdqa16Dn50/I
	 Vxx8QWQhi/prg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8799340FC5;
	Fri, 18 Dec 2026 09:51:29 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 72D822B1
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:51:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 64A88606ED
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:51:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zZujMZ07pm43 for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 09:51:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6606F606E9
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::434"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::434; helo=mail-wr1-x434.google.com;
 envelope-from=clegoffic@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=E4gTosFi
Received: from mail-wr1-x434.google.com (mail-wr1-x434.google.com
 [IPv6:2a00:1450:4864:20::434])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 6606F606E9
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:51:25 +0000 (UTC)
Received: by mail-wr1-x434.google.com with SMTP id
 ffacd0b85a97d-49412eb1474so1107239f8f.3
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 01:51:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797587484; x=1798192284;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SnE+EftWJvAAJDP2mf7xyHcEw4ZpItkf9DSr3Ky+P4o=;
 b=E4gTosFipulK5j1ATn0sKf1dIIUEr6iLn4Cpt0tKg+9zvFMOH3bN22+IxFpiNRc9Zu
 Y5UgHETj9mllpS95aJA5qZzFM9GRlMyzUtotxhScP1f+AF9pu9SgmAvX0LLsZmfPJ+4k
 uPT5KGlPnjLk1UKtM98BM2CfdqfsP1H94Yjd0NPae/TMjnSZpHDVzcakUG0bAbDUFudy
 qSx3Nx5CmjWr0B2C1P0Hb+1NneXeNt8u9atWLwOiTnlp13jmSnXx6lRoLb2ejLA6NBc9
 T3FukMFZ8hZv+af0TzwD4mCU7ARVcgWBqqfw/fpjzwOKx545CpKOpGfeXFSzJEonIh1B
 2qXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797587484; x=1798192284;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=SnE+EftWJvAAJDP2mf7xyHcEw4ZpItkf9DSr3Ky+P4o=;
 b=MGyXJLSxoH45DPGLJwr0WkiNYCuWfoAjFEOzvYA11fWl0Yf42tNB1ngPntiCrpE/e1
 wm7qR2vP/Mm8+4OAmVtP20ciSlDyupvbHLOaPSUtX0K3bttTSOujHimp7dTNdzeOkpYm
 dGN2yTKH/rEXQBW6k6rOvjKatR/b+yuioo08uqqXkpOJdhI2TvWEJnTtA8G+I5LHYpFb
 8it34p9/iWPhW9ofFnWeamEUqMPc+gNdzx+R4MoVVwYTW5dE4eAcrGcwOdig4tkBmu7a
 k6GNNgKb+jdGeZss8ATSXV+UlL+0VgLNukNibzxfhLLV2mrWfx0BkLf0He0xJaw/It8A
 XB1Q==
X-Forwarded-Encrypted: i=1;
 AL+hErEVnvC/oUWsLsVxe/4/LijG8oT9nh7EGDpeO4q3FJ+v1d4inm+4A04+IuwAxM7NoCEYfKEFGlE=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEbvB+bNyLg7VZgSh/25QI970Oy062L/vnuiLxORAGTicuwReLw
 0IE9sqbSdRbg3+TqARLWSnFO0TiU0x7LjXKUA4nRLJlnK+yAKUeziNkB62Y1DZFZ+WE=
X-Gm-Gg: AZFdTZct6mUcIIwAXt7POgKCCielroNXKl1STT6CVrtCWlEzH3FFC8T2NXzSt0g5OoJ
 AQj8HrARGr109+mWWVYW76Teool92aTNDdNlVSFqfnFjR46RPStNamJHcBDSdT4D5L1x4kNOiAq
 lxoW0SE8d8P/Sse3pfAHr7Cj4AjuYDcweyOw0Pin4bzopWxhtyIO+nHRihk1i4gtB7fhzcuiwpu
 1P5XNr/cX5FhlaycgXhT3rJ1Y3UN9ngWj9SOAS1QrLt3rrCfEi0gbwouiaTBEICVRXfm39+ag3q
 N/KLwjQGtgPtOJ2jP+IWErElk7uJ2tEtKRlDVuo+Nsac7UQrEbuC6Fbl7Q8tgx8VNf5br+cA689
 OvwZD7ddyAHZvVBsujFFYSKWi7VIp5+vHzeAVnLi54bKwNDJdN4aOIORNo+NrROztkqIs6j7HQz
 urwRJBfBDhyWeGsBX5pet4+dSxTpD1ZSbkpQDsRb/OApDvNJJnQF5l0p+c8Bitm84DhmO7UHng1
 76nzPkdA54pC3dvmh+vuR2XFOD6XpRmzPMaWnKTaen8JAWlhp8FWBJ1CJI02udc1G4w3HhFWSQY
 ROi9A1g8s9gvTzlPpNVgjLgDp/G8mWnOvlJP8EGn75jJeJWwiD1y3qb8Vz4+6oBLUd8KyVCXAsC
 p2A==
X-Received: by 2002:a05:6000:480f:b0:4c9:845e:7722 with SMTP id
 ffacd0b85a97d-4ed6d5c6845mr2720845f8f.3.1797587483888; 
 Fri, 18 Dec 2026 01:51:23 -0800 (PST)
Received: from localhost (82-67-228-18.subs.proxad.net. [82.67.228.18])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c3280b0sm20361188f8f.39.2026.12.18.01.51.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 01:51:23 -0800 (PST)
From: =?utf-8?q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>
Date: Fri, 18 Dec 2026 10:51:19 +0100
Subject: [PATCH v4 2/2] board: renesas: gen5-cm33: Do not set the PHYCNT HS bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261218-clegoffic-rpc-phycnt-hs-v4-2-e776ff456595@baylibre.com>
References: <20261218-clegoffic-rpc-phycnt-hs-v4-0-e776ff456595@baylibre.com>
In-Reply-To: <20261218-clegoffic-rpc-phycnt-hs-v4-0-e776ff456595@baylibre.com>
To: Marek Vasut <marek.vasut+renesas@mailbox.org>, 
 u-boot@lists.u-boot-project.org
Cc: Nobuhiro Iwamatsu <iwamatsu@nigauri.org>, Tom Rini <trini@konsulko.com>, 
 =?utf-8?q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>, 
 Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
X-Mailer: b4 0.17-dev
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

rpc_safe_setup() and rpc_boot_setup() set the PHYCNT HS bit, which the
hardware manual asks for with DMA transfers.
U-Boot reads the HyperFlash with the CPU only.

With HS set, some of these reads never complete and hang U-Boot.

The RPC driver clears HS from its first flash access, but env_get()
reads the saved environment straight from the HyperFlash before that,
for example for "baudrate" in board_init_f().

Clear HS in both setups.

Fixes: 9d47a5a4d560 ("arm: renesas: Add Renesas R-Car R8A78000 X5H Cortex-M33 RSIP port")
Signed-off-by: Clément Le Goffic <clegoffic@baylibre.com>
---
 board/renesas/common/gen5-cm33.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/board/renesas/common/gen5-cm33.c b/board/renesas/common/gen5-cm33.c
index f532daa16d5d..38ad2c745f2d 100644
--- a/board/renesas/common/gen5-cm33.c
+++ b/board/renesas/common/gen5-cm33.c
@@ -1014,7 +1014,7 @@ static void rpc_safe_setup(void)
 	writel(RPC_DRDMCR_DMCYC_15_CYCLE, RPC_DRDMCR);
 	writel(RPC_DRDRENR_HYPE_HYPERFLASH | RPC_DRDRENR_ADDRE | RPC_DRDRENR_DRDRE,
 	       RPC_DRDRENR);
-	writel(0x08078263, RPC_PHYCNT);
+	writel(0x08038263, RPC_PHYCNT);
 	writel(0x21511144, RPC_PHYOFFSET1);
 	writel(0x07070002, RPC_PHYINT);
 	writel(0x00000155, RPC_SEC_CONF);
@@ -1032,7 +1032,7 @@ static void rpc_boot_setup(void)
 			RPC_PHYCNT_STRTIM_BIT27BIT17_15_MASK | RPC_PHYCNT_HS |
 			RPC_PHYCNT_PHYMEM_MASK,
 			RPC_PHYCNT_STRTIM_BIT27BIT17_15_MASK |
-			RPC_PHYCNT_HS | RPC_PHYCNT_PHYMEM_HYPERFLASH);
+			RPC_PHYCNT_PHYMEM_HYPERFLASH);
 
 	clrsetbits_le32(RPC_CMNCR,
 			RPC_CMNCR_MD |

-- 
2.56.1

