Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9551D606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 09:51:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=bfWin8o7;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=oFlAUGpY
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6D45A81339;
	Fri, 18 Dec 2026 09:51:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id R9UbziUvTvL3; Fri, 18 Dec 2026 09:51:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C686581EA5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797587487;
	b=jS6h1e5B0xflgGNX0GnpkUixYYjsWisEkL1P6Bfw4HccljADpgFccRpk//zQOSd31tIp
	 +iTzDT/rjDGdCwAZbFND5JCnfY2E8jYxnAsLhGYmSpcl9Gxke6izwzvXOE8vjZIMf/iHT
	 2Suu1h5ppSwdUsB69ZubIPgu/pkHIUsDcGHKcA9gPDnqwnlOitHG0G7xLzKK+5hUZPibr
	 rV+P1j7/FW9rORFmsukdDcEqkqL7pHGAaNTF9L53pCyEyxmGWWHMhom9INLu1K7wB236D
	 71Zj8TpI6U0SLAGA3tFWZ2O9TfEAUxH6a0fUJPlvVD811IiGHDi5KyLQ9Ej0gaaDwyw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797587487;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=aQELfehkovfW2qUKFz43KbnHANssTssPBhlVqDtYN3I=;
	b=rFPBxFdPPaGIiMlbNSdpMn+Vp9W6FovzDGPvQfJIoDn3eQ1g4BuZuCwROrU1apu+Ecwx
	 ZIeYmt2r7V5mnW/1NQfr3rQl3iO8TcC3CbIh3KvgQyqLvXTogg/m++WiNl21bW14QVpje
	 L7WVWgyHCPSYwsU5GJm9gPmTpJqLR28MG38448az9JTFbTXwaQVyJzXWLJy4Nyz2ZGQFX
	 BZSydlBIcxC4sQDZQ9QK52PGTk9HXMADNJ/rDTVmGnlrQLhbK3x9v1/MPDkJR2lnCJqvl
	 qL83lBRqlObQiJN4RTT7iZlrMUR7kPTgGFaet8IkpRrZ89M9eyWBCKVfmsgg3VeC89w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=oFlAUGpY;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797587486;
	bh=aQELfehkovfW2qUKFz43KbnHANssTssPBhlVqDtYN3I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=bfWin8o7TFY42Tib2vcje/6HyS9E6yXFrR/gcAgbNhFqjjdAJYW/7DOJ4SYd0UvI0
	 mrWz8dZY+Og38cJ8puwbZhsrRkjYUrUOcl9bGH4Jh0P92rIAl8VR3pgmDQpbd5LFuk
	 rKfc3CAlPEM2l6VC+e55Yf4NuskEAVO1KjnT+YXDZk9gcM9Jrogi566q0rqBYv6OyL
	 mRJlhFKNW9RqLlvtHV0kjUiP9Kg5otZFq76Kmpl6UTGDxu3zaYogsa8OGOqX71Ai5B
	 cMizXicwSnjE5hfG80AmLIdbK5frrhvMGXv0p+haF1qbm4+HztLrNtla763qscWZjn
	 92Hkxadbsx8BA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C686581EA5;
	Fri, 18 Dec 2026 09:51:26 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 786B825C
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:51:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 692E381EA5
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:51:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id x5XVy1xo4gtp for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 09:51:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9380E81339
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::436"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::436; helo=mail-wr1-x436.google.com;
 envelope-from=clegoffic@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=oFlAUGpY
Received: from mail-wr1-x436.google.com (mail-wr1-x436.google.com
 [IPv6:2a00:1450:4864:20::436])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9380E81339
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:51:23 +0000 (UTC)
Received: by mail-wr1-x436.google.com with SMTP id
 ffacd0b85a97d-4ed488691d9so345252f8f.1
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 01:51:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797587482; x=1798192282;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=aQELfehkovfW2qUKFz43KbnHANssTssPBhlVqDtYN3I=;
 b=oFlAUGpY4JVAPEecKOqO7oaDDJiiMvVnH+GkQoe/EFYLCV00Bm33K3sNKS2tfSYbKS
 Si3cnk8j6sqbL1uXJpKffwXSK+zMJ+S95RiGxmtE94M4h8hLO/egpcDbCt0uKJ6lEMTN
 WVwMi5PcxBFXvuObF8tgg8DC9Vs2YXR5JQGkeC/97JG2Syom6v9MthgXJP8Bxf5zk1vz
 FTqaNKPs0gM3hA6xCYWwuFW8+XJxI7M3WS0cGamErEAE5j4mKaTINpl0zOQxM3yjsHYv
 m3GFu6owWTPWMEi/RGm3d49JLCtooBzqptjIy6jKy/SCdJTUnGv2SMFwSQNK6m5xYPJH
 QiVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797587482; x=1798192282;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=aQELfehkovfW2qUKFz43KbnHANssTssPBhlVqDtYN3I=;
 b=q2Q5sM4nSsVjeXLkKy3D593+jRuv5m6MXVbwUclUTZJH7HaRUx3OVJ2IUsVsK76rRQ
 GoYaaHeea+kV4Nh6Cm9/IP8kWpm0rMj7I/DQ9ERXJj+EVk2+i1teOL5UCqRI/bpfd7Xb
 t49HC6RA3480hbwTTEy3yyZ4+nA4dpy6H9j5soNlWV91SsjJ0dpGBAEjobtgbCxDgjLN
 KRzRehTNVhDqmbKpNnDTjRuINr3Qn5O/953VcTTBFDst1MMgwhoYpAJeA+6+kXblWAAI
 nm5YYz/3lrARzQDbxNZ3chzvhNxaJ0017YbstiDuyI54L/dlughTupXbtiES27dEsi+N
 NNRA==
X-Forwarded-Encrypted: i=1;
 AL+hErFtQhA3w3KO2nY3qerlkoUa1cvJ1h/5t0GB092RC1670hGRFCOEFl8Qz6q0lk54vVKbH57wGT8=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEcVONMfMO3z93fb2DUwv3w1+vpBOhjlFxRk0fG6F4EAh+uYsOd
 iLB+U+yprIFNJfm8pG847H1jIEfvstTcQ8phkq5AK0FuGKf8g3v4wYzXTGn73NuoLSc=
X-Gm-Gg: AZFdTZfo+5IvFHIB1XsIEJjqwlfSBYPaR+w+ssUDpW2IssvJcO2PltQocbfQkiD4aAx
 6lOc4qfSh3eohuviSFE3dInXJBAqfhC2O7jdSnGnn5dKxrfJLneHEPicdtZZqQlyxZB9cu0PH4u
 XOk53JQwOBzuKqvUlKD1Uh27Lwt3t88NBK9gx6R2/0CN1Szr3UQoVrnJwYvvmyKy6+xf/ocj6ph
 KhLW1pmbxgwQqA/GLJuf3/JA8mGY0iyycA78bzJQvEM2ENXOiHFu9NHwwIxjfDieS5KGr4iRAcx
 JbcPkYcBOYR3hajr9+l5D29grGtylfbBOSD2az4xkQtHjw++2oThXZT40OOtMyCD+9TdwC5ahvZ
 F/j3I8JlUZJFDaJi16IDhwbrtjD+tPEqDJFOwEuupHA6TSu7tBPaLhB+4MGy73d99sWdXLI4Iif
 X5ZJvS85Glpg3oG8o5w3ri+SNmaJjxPQ9PS8Nm9AD5V6Ni8jqq51UcxK/OdJ28U1MOYFmej5cXD
 Oj3Y5fBa+F+RYoJnE5ncMgw4JK7XpEVp9l8q4+ZTNr4bBps3lwlyc1wA2LEeBGlKmzGCmVon11L
 hMIZPwjakmE3LEd7rAvZdixV96gSn2P8w6mXSUgbZrxc2nuFV9bb79q5VLvV5aCbhO2dsVT0q/r
 dDrZgoh6BwwNHpuk1dqtsAgo=
X-Received: by 2002:a05:6000:25c3:b0:4a7:45a2:ec26 with SMTP id
 ffacd0b85a97d-4ec1e7ff0bdmr7786659f8f.16.1797587481894; 
 Fri, 18 Dec 2026 01:51:21 -0800 (PST)
Received: from localhost (82-67-228-18.subs.proxad.net. [82.67.228.18])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c41d11dsm21564783f8f.44.2026.12.18.01.51.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 01:51:21 -0800 (PST)
From: =?utf-8?q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>
Date: Fri, 18 Dec 2026 10:51:18 +0100
Subject: [PATCH v4 1/2] mtd: rpc: renesas: Clear the PHYCNT HS bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261218-clegoffic-rpc-phycnt-hs-v4-1-e776ff456595@baylibre.com>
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

The hardware manual asks for the PHYCNT HS bit with DMA transfers.
This driver reads with the CPU only, but keeps the HS value it finds.

With HS set, some of these reads never complete and hang U-Boot on R-Car
X5H. Clear HS.

On the R-Car Gen3 boards that also use this driver, Linux has cleared it
since commit 5192481f908e ("memory: renesas-rpc-if: Clear HS bit during
hardware initialization").

Fixes: a405a55ba8da ("mtd: rpc: Add Renesas RPC Hyperflash driver")
Signed-off-by: Clément Le Goffic <clegoffic@baylibre.com>
---
 drivers/mtd/renesas_rpc_hf.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/mtd/renesas_rpc_hf.c b/drivers/mtd/renesas_rpc_hf.c
index c94a25fe6a19..1b6b332cb740 100644
--- a/drivers/mtd/renesas_rpc_hf.c
+++ b/drivers/mtd/renesas_rpc_hf.c
@@ -136,6 +136,7 @@
 #define PRC_PHYCNT_OCTA_SA	BIT(23)
 #define PRC_PHYCNT_EXDS		BIT(21)
 #define RPC_PHYCNT_OCT		BIT(20)
+#define RPC_PHYCNT_HS		BIT(18)
 #define RPC_PHYCNT_WBUF2	BIT(4)
 #define RPC_PHYCNT_WBUF		BIT(2)
 #define RPC_PHYCNT_MEM(v)	(((v) & 0x3) << 0)
@@ -174,7 +175,7 @@ static int rpc_hf_mode(bool man)
 		return ret;
 
 	clrsetbits_le32(rpc_base + RPC_PHYCNT,
-		 RPC_PHYCNT_WBUF | RPC_PHYCNT_WBUF2 |
+		 RPC_PHYCNT_WBUF | RPC_PHYCNT_WBUF2 | RPC_PHYCNT_HS |
 		 RPC_PHYCNT_CAL | RPC_PHYCNT_MEM(3),
 		 RPC_PHYCNT_CAL | RPC_PHYCNT_MEM(3));
 

-- 
2.56.1

