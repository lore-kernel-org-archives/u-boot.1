Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1458606A322
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 16:56:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=pRJKx01u;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=S1DzlnFR
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6B658408F0;
	Mon,  7 Dec 2026 16:56:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id H6-G98TdbHWr; Mon,  7 Dec 2026 16:55:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org F0B94408AB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796662553;
	b=TjkrdjV6z95qiNmaRfX/g+X4sJsnhD9wqsY4Oddnn383fYToR/y3Em+zGN+D3cUCvcLN
	 5t0r9Zv6pURp/SlZaO3F5oYWOvcT77tdrSnyQbbOxJ6Xjql/0nVGszoEVpwIT68g6xObG
	 hqx2R63yj5SfHGJgreTNBObyAkPxPdMnI3X4U2qMoQmwral43sJgC1X6eQoDuxEwr+YdI
	 zyMs2YBBVAXF3ahzkSX9jwgtocfVsHJtuTz8zwswjMwj9bOLIwd24/aVhN5/gsDQEVkjl
	 WcF8suJk6QTx2kmka+hiM+Ido0gcWA5m4BSFHf/czWq3g8sFnQn2sen5LBMkZHRlGZQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796662553;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=gQvHJG//p2n/R6jCoEOTdx7IVV8MCPiepPvYPEPDPEo=;
	b=jjXuAuAIg9jMaGAq2ObW62ENjESIwyx1py1+zirUzCp36rw3jb2n3wepcVBuilg0uFA5
	 fg3Qxp9f7gr5mWFmn8zoeI3VG+aUSYS/PC4Xqbj4MpOyNzYvnjm0HyQotaboMSJHlTNtP
	 Prs+ZYI7LQrmbd850ni9uUDL9zTi9OEVQ2G5sA1/Hff1odhjooRKInyTLGHdzf8HHEMmM
	 fcB0I+D0qTpQiAgFZPU3A2jOGTcxWAeLYBndpyYzG3MsRA1LiTk5R1sbtdt4ujOc5S4/+
	 yaitWabdIgpB8AnP6SkA7AyL5b5lrTufSDumEJ7Kw8BkJTm9EfWXb3ml2gGMbn5jPhA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=S1DzlnFR;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796662553;
	bh=gQvHJG//p2n/R6jCoEOTdx7IVV8MCPiepPvYPEPDPEo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pRJKx01u0aW0Ebwc/s20vOwftGGxkusQ+vB043XKw+bI1TB5LOvN0st3CpEtWAL86
	 4hNITulMMD8DE+9k2H9eFOxqIcJCTMjlEFQlVDvAiVvGnLEFhYYZhsYO4iz3y3pQvO
	 59K8CSUi/EqAmjN8Mzkx05UoR646bzj7JrM4ce19J2CfCcl67mgEtykkml+JvugmYv
	 7X92wmDqtxEtKNnnq2g4THhVwIlszlxjYtW7VoOSNwtEQTkkIKtq93iLWRWGA8f/Bg
	 PHQ3wYmMjc9cAyxHsyxdxs230ZMz3944wepnVaMVKhM57zl5Vdjz2oTTDP4FxLh8YB
	 H3/TEKIbGz48A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id F0B94408AB;
	Mon,  7 Dec 2026 16:55:52 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 2E6C2158
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:55:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 1EA86408A8
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:55:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QVNvTwa3pvjU for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 16:55:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DF52540718
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42b; helo=mail-wr1-x42b.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=S1DzlnFR
Received: from mail-wr1-x42b.google.com (mail-wr1-x42b.google.com
 [IPv6:2a00:1450:4864:20::42b])
 by smtp4.osuosl.org (Postfix) with ESMTPS id DF52540718
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:55:45 +0000 (UTC)
Received: by mail-wr1-x42b.google.com with SMTP id
 ffacd0b85a97d-4a68190a2a7so2698028f8f.1
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 08:55:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796662544; x=1797267344;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gQvHJG//p2n/R6jCoEOTdx7IVV8MCPiepPvYPEPDPEo=;
 b=S1DzlnFR1SWx0GLjRIH7MYrWc9IUeGqKgkrlvS5g+rHuBwg8mYLjt0tQ9RH8knc3en
 ssxJmeOUvQoeVQt6JNbIEC20t7V8uhQr8vu+3if7xqZMz8jaZQVA9G5XTgVthgBP99tz
 8Wk2ITVF8lDdy2+n+EVvjn14xGJm8O88xcrcQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796662544; x=1797267344;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=gQvHJG//p2n/R6jCoEOTdx7IVV8MCPiepPvYPEPDPEo=;
 b=SIr/Ty1aLFA1T/hsXojyKxh1JRIDOi63m3+uzAVnNDWJai82nAElehWutuzzrauG4c
 hXCURoeUHeNSZMIRsfX0FAiEMd+uPSBHqv75D8lvcx8CZq/S8UwC6AfwJq1Qqs0/6WxG
 smHxK9CXodIG6clZiNMEzVsk5OkSR//boCFUrxQzLfHsr6gpnZid9djPPXcfbG6Yq1KQ
 fSZCjIh31wnvWdRoKIi/wNRY3w3bJfYbP/1L12rmF4KIn5k9HBkiwjBqvFE4Om+6TYhy
 +cAfRKylTCkZuEf1MM8MIZ8BBWstZ/KdPYo/tzowme2++F8fIB03RbuhlR2Ep1KPfscb
 dMzA==
X-Gm-Message-State: APuU4Z/YP8Fx+GjXHA3rP9HjQpxxoRJtkzRpyEOPJdquv5yHYdK3wU4R
 VEcNOPcWBWwqCqlmLikQZotwkvLqLWVjxO804mSkrf+Ci0d0UCKpi1l42CGATKMmUse6eG+HnxH
 ya1db
X-Gm-Gg: AZFdTZdL/MoHT/QedeTLaCFxhCNtKKJR0xuMLdLJJqh9KlcjHIZjWj6bMw84BfDdO95
 o3R1sjcour+NzXe8iiJXooX1C8aPXNLDQdhK9q6sdNGuQoYTQ83XFmiQtN+bf7dyetQy+nAMUnq
 4b/pIs3HdyQj+x8egvHcuTMjzCb/SSoqNLkN9Bet3RZ1Hs3dFLm34fvPbnYL/xQuo3I8ay0IBYR
 MIEhO+AaRe32QIdn84I1vgsgVIpUtT7xZlGL3WJXYCDs56u+JiIwBDfXCAqYei7wpqm/meqhNjI
 nukKUtV89fRDW50FU+gaBu9oERxVrKarcr3ipumyNTvqcwTrn83VMvPMGrwWoNV8TneDWAe1J2j
 kqpD7R4Ry3w88q5zYSbgaGQ8N1CWWndfSykl/zBR+Y0ULTNxP2CaQZxXazA3AF3IVipjGh8onlz
 2mm8V0Lv94KBw2C8k7miZ2jFvbZ+/pYCKhNHJQiMO0PM/OkePz8HTHXG7l9l8w8+Y36pIybBh72
 Y/q3gSQEuw1s/HF1Iasl7nHmeBhRrAsu/UuZ/BAF2waFE1Z1FRi09CRaeWxe40CoU12cS8oxElO
 xsEAeZx15pvRCPzvzaRByc/wFKQnvEbjeO1cQu+FoAkFf4i1Du3YXc5a8MnKnbR5gtQLBgBzHhz
 eockyCVhDOLRoOkyt9qj4Igumh33igzMO3wwu6dxPHhHdq53D2G6TFqGSaTdykKxif2PllD8rAM
 wXwNeO++wGrVtXIb0otFSO1+5FHwCBv5EO
X-Received: by 2002:a05:600c:348f:b0:4a3:5aea:21e5 with SMTP id
 5b1f17b1804b1-4bbeb84ccc3mr209147645e9.9.1796662543941; 
 Mon, 07 Dec 2026 08:55:43 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06aa8ea5sm3017505e9.0.2026.12.07.08.55.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 08:55:42 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: u-boot@lists.u-boot-project.org
Cc: simon.holesch@bshg.com, linux-amarula@amarulasolutions.com,
 michael@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Fabio Estevam <festevam@gmail.com>,
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>,
 Stefano Babic <sbabic@nabladev.com>, Tom Rini <trini@konsulko.com>
Subject: [PATCH v4 2/4] imx8mn_bsh_smm_s2/pro: support simple frame-buffer
Date: Mon,  7 Dec 2026 17:55:31 +0100
Message-ID: <20261207165536.1403238-3-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207165536.1403238-1-dario.binacchi@amarulasolutions.com>
References: <20261207165536.1403238-1-dario.binacchi@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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

If you want to pass the frame-buffer to the kernel, the video output is
initialized by U-Boot, and kept by the kernel. The commit modifies the
device tree to be passed to the kernel just before launching it, to
prevent the kernel from reinitializing hardware that has already been
configured by the bootloader.

Co-developed-by: Michael Trimarchi <michael@amarulasolutions.com>
Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---

(no changes since v2)

Changes in v2:
- Drop the custom boot-on properties added to the Linux device tree
- Drop the #if guard around smm_s2_setup_simplefb()
- Fix the style of a comment

 board/bsh/imx8mn_smm_s2/imx8mn_smm_s2.c | 72 +++++++++++++++++++++++++
 1 file changed, 72 insertions(+)

diff --git a/board/bsh/imx8mn_smm_s2/imx8mn_smm_s2.c b/board/bsh/imx8mn_smm_s2/imx8mn_smm_s2.c
index c4a85c4aa440..902d5304249a 100644
--- a/board/bsh/imx8mn_smm_s2/imx8mn_smm_s2.c
+++ b/board/bsh/imx8mn_smm_s2/imx8mn_smm_s2.c
@@ -5,6 +5,8 @@
 
 #include <asm/arch/sys_proto.h>
 #include <env.h>
+#include <fdt_simplefb.h>
+#include <fdt_support.h>
 
 int board_late_init(void)
 {
@@ -15,3 +17,73 @@ int board_late_init(void)
 
 	return 0;
 }
+
+static void smm_s2_setup_simplefb(void *blob)
+{
+#define DT_BLK_CTRL_NODE_PATH "/soc@0/bus@32c00000/blk-ctrl@32e28000"
+#define DT_GPC_NODE_PATH "/soc@0/bus@30000000/gpc@303a0000"
+#define DT_LCDIF_NODE_PATH "/soc@0/bus@32c00000/lcdif@32e00000"
+
+	struct dt_addprop {
+		const char *node;
+		const char *prop;
+		const u32 *val;
+		int len;
+	} dt_addprops[] = {
+		{"/regulator-3v3-O2", "regulator-boot-on", NULL, 0},
+		{"/regulator-3v3-O3", "regulator-boot-on", NULL, 0},
+	};
+	const char *dt_delprops[][2] = {
+		{DT_BLK_CTRL_NODE_PATH, "assigned-clock-rates"},
+		/* pgc_dispmix */
+		{DT_GPC_NODE_PATH "/pgc/power-domain@3", "assigned-clock-rates"},
+		{DT_LCDIF_NODE_PATH, "assigned-clock-rates"},
+	};
+	int i, ret, offset;
+
+	ret = fdt_simplefb_enable_and_mem_rsv(blob);
+	if (ret) {
+		printf("Failed to enable framebuffer DTS node\n");
+		return;
+	}
+
+	for (i = 0; i < ARRAY_SIZE(dt_addprops); i++) {
+		const char *node = dt_addprops[i].node;
+		const char *prop = dt_addprops[i].prop;
+		const void *val = dt_addprops[i].val;
+		const int len = dt_addprops[i].len;
+
+		ret = fdt_find_and_setprop(blob, node, prop, val, len, 1);
+		if (ret < 0)
+			printf("Failed to add property %s:%s, err=%s\n", node, prop,
+			       fdt_strerror(ret));
+		else
+			debug("Add property %s:%s\n", node, prop);
+	}
+
+	for (i = 0; i < ARRAY_SIZE(dt_delprops); i++) {
+		const char *node = dt_delprops[i][0];
+		const char *prop = dt_delprops[i][1];
+
+		offset = fdt_path_offset(blob, node);
+		if (offset < 0) {
+			printf("Missing node %s\n", node);
+			continue;
+		}
+
+		ret = fdt_delprop(blob, offset, prop);
+		if (ret < 0)
+			printf("Failed to delete property %s:%s\n", node, prop);
+		else
+			debug("Delete property %s:%s\n", node, prop);
+	}
+}
+
+int ft_board_setup(void *blob, struct bd_info *bd)
+{
+	if (IS_ENABLED(CONFIG_OF_LIBFDT) && IS_ENABLED(CONFIG_FDT_SIMPLEFB) &&
+	    IS_ENABLED(CONFIG_VIDEO))
+		smm_s2_setup_simplefb(blob);
+
+	return 0;
+}
-- 
2.43.0

