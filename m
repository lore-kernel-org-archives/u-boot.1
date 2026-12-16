Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77DCE606A31F
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 08:35:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=rBvKdO+1;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nh6G+8Os
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4823740E94;
	Wed, 16 Dec 2026 08:35:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wyvEQfLfuKuP; Wed, 16 Dec 2026 08:35:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7DAE340EC5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797410120;
	b=YrU76o58BO5uJc9sgh7R4QJDls6r+mpoq73cOzNFFEMhZOfRrAA1ugNkPYwg7UN3vhLL
	 /GBdPTXVkLN5wmtc4kBh0XM713A/GUwRvYAEmPf2gagzk13TPfcKWt/ys0cxxxilnX8EJ
	 pnDs7ymsZezw4D22tWsJKHsyFEds+RhwRWlLFRHNLxEpX1ZFqw82RxhFssUUmLkM45m5t
	 BM+TZ2Jg8elmL/mJj6oso+gspU2zCVCPwr8TG+2JGTM6WtnC1tuyLYiQEMDYiFaEEFvQh
	 4DVrxOfk/K2xlbCEdX3jDxY2gAd12TyESamt2d0ezd5HEXH1XF7dRp2t0H5/T66DbkA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797410120;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=i4oBiLqGrQ+kyiFcWXfUMjmcxmvmaMmfFtbDbzyY818=;
	b=aVlS8LclwDyaiUHq8XYO1lZFo0tgHN7kbmRO02Qbysok0EqD2EFfhJJfYXiwEInPeYLn
	 zw7G7udXb3UOYJ2h9Tn45qtVNzRaPxXWwJ1qnf4yYoyNAV6+O9xXvxR8FlVehuVYlkGkw
	 SxXzKIjgO4oMVMBBBWcLGWz+BnzcKe8e8N6N7HFHSu9m3E4uU3AuvPyEnRCubpem/XwtC
	 mWWy67Rhju5NWylfOiyDqttO8B9T4+nPDDXuffI/76nx6iP+Z6Rfzl7fYhi9URMoA7tFz
	 rTAGc8bRlKH0SGKSOMhOJJ8uOoiKbIvppDiCAPEZjItQXHXQFAAQr1ykeXNkFKJIcFg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797410120;
	bh=i4oBiLqGrQ+kyiFcWXfUMjmcxmvmaMmfFtbDbzyY818=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=rBvKdO+188/eVAhq+tbjQbzfV5WmtAW84LXsXaxSGKtJLxk0hwjMu9rmPStNNjLDh
	 87+eIGgyUzaytLvvM+j0BPrFNs6rr/FjUiYXXgO5bqs8sPVQY6qLyJa9Lkpyla5TKl
	 D+ZAMoLeKwv4gx9oa0fRMBdoLND0RVL0oR+wNPZqml0mJ0GrfwAfdLw37RkwJ+Ue6a
	 tyLKXwqJ4oZE14moml6yEEZMzmU3aUXHKv4iTwxzihPJGtWsIO73nY4SOY+Fqa/J0F
	 O5QsgnOv6ZdwlCR9uGZdUqRQ6ZDmNu62LojPv3unly8rFj7OjzX9Dq7ASy50BwBh9W
	 aIZsg032+HuLg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7DAE340EC5;
	Wed, 16 Dec 2026 08:35:20 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id D9406364
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 08:35:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id C9C62406B8
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 08:35:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EvWSkDijEVzp for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 08:35:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org C841E4009B
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32d; helo=mail-wm1-x32d.google.com;
 envelope-from=pepe.schlehofer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=Nh6G+8Os
Received: from mail-wm1-x32d.google.com (mail-wm1-x32d.google.com
 [IPv6:2a00:1450:4864:20::32d])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C841E4009B
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 08:35:16 +0000 (UTC)
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-4bbd2c5931bso10335255e9.2
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 00:35:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797410114; x=1798014914;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=i4oBiLqGrQ+kyiFcWXfUMjmcxmvmaMmfFtbDbzyY818=;
 b=Nh6G+8OsB/PuuuWsYxA95T6s5WQ1s1QGivyLY4I4VyvmtqBdqKHR5UX/eYQk1CrcwT
 yzB1chQWahhXzvhwN3ILWF6sMm6SpDKf6hKAg93PGiTEv5NAPl1uAOv464GO2JJ4BTM7
 X4OTZ19SyBS2a35mhaU0ZfjvbV9oGjkVTxIPZ8j0tvIejy3H3i9qkRluTicj/REBGlKv
 Qo7iSjbi/XfPseK+8L1MEvZR0kev2e0zzGv8jFGmtTRU381mUcgTlFXQrqWn7m26S4nC
 2l4T8zRMfWcYPYNKkuPaydrZSwlt5ute32mqiyHDrWsZ/LOfVG1tDQuMUJwZiJhpwO1d
 DWng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797410114; x=1798014914;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=i4oBiLqGrQ+kyiFcWXfUMjmcxmvmaMmfFtbDbzyY818=;
 b=pDkqAeMi0OTGezmQy7awzd9kssg6EDzOFPRoRWrD4VkiQqLfibltcStAPS0JsC0GGC
 5KOnPduz4EghaQC5l54RPwbOOX/P23tRCFupFlOurPu+ZL0t9DunwU+35OOEBwD1T9U/
 75GzpLkBHt1pFLbW21llmUBuYey0TFQ2T1Q/cfPmmuw/qaOyX1vS4Mh1wvjGCWqM83gk
 Ij84DHG7MIaDsD5zdew8f/+wPq8kXMGR1teKZCOgGtaHZx5VKOjIXiFWm9/GShChFCMQ
 IkTW9Otkftt1wM/nidv+42fY2MulqUq8YlSTSxYhAjESZS/mjekFP2Xp551Watq/iTwC
 FZEQ==
X-Gm-Message-State: AB4q+uGWoFnuwVgREJqWOOh7Jx8mT9+qY42Wum+NhTiQ/s/MszWVctWQ
 K2qkqez//gdGxLzLZgtUxIeKYzhA+YjDBmQ1OZ8//eLuMt1uEXu2ECpD3GnJmpPzZJs=
X-Gm-Gg: AZFdTZeUDObIeBCjnsAQR2CfQ6UQ063di9MUqD0mZTylQNgDisjnkq0k7DNnr1ltyv5
 iUVo8Lt0D0A7U3EMlJKaLWtYG3ZiGa+hDC9tQvk4CPlOr5ae9bgg/3/X4R3gUulpBCEJOVwx/0K
 5O3s5fipZUqbMZb4vw2z6Ax9zW3E3/+OAfz9fy4cf7/F+soEbRVtgBYRIHswwR/+SPtLIrrn1Fx
 YYpk+gzMS8G6d6I/lSVw6kyccIl75aOgq2gd6bS5LVxuJckxrFN41WFk12jdyPCSlwxVRI7Azbg
 EJPvYiXRqVTkeW4FfnoSVCNpsPN6fVNfKdTtvQB/J/LU7B3NlUMWlJQdfgwOsiizdsZA1VXxgox
 qBGtcAoQUyTY625KwzLx16BbLkwLt3fVuwnjz7Px8dQkCYWiXfHzWHEpHQ4SrvjmfOmbK/G7oZa
 pXfhlSQE6LZ+U2MQRWl+uJbpBemBkhncoVXmTWBZmgHymSbRh7x6qdBTGfoiQllHg/dtwj2AFIA
 QjzpFsGtbHD7vE9GG1OW3kBcvNpu30HW1kOeBTXU2HnG8PTHC4u0/NrRfoXwUMtXFDPgEl7KRI1
 ePYBf87NdKCxQuho13pRDlkVGzranQanXzCl8c+Y3Yw86b1c8non/SKAbcWxQJPqxEe2vMu0Dii
 /DMh9tupu/8+kuP71bQZcOeUGON2VGZPX88l8p2zUzGLWZ9qfDKQ9jB20OJvNIeROfyz/eUoB
X-Received: by 2002:a05:600c:674d:b0:4bb:6814:7391 with SMTP id
 5b1f17b1804b1-4bd92d3d312mr35221005e9.25.1797410114359; 
 Wed, 16 Dec 2026 00:35:14 -0800 (PST)
Received: from localhost.localdomain ([156.202.134.12])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5be5ce08sm4058103f8f.21.2026.12.16.00.35.12
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 16 Dec 2026 00:35:14 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: u-boot@lists.u-boot-project.org, Bradley Morgan <bradley.morgan@linux.dev>
Cc: Tom Rini <trini@konsulko.com>,
 =?UTF-8?q?Marek=20Beh=C3=BAn?= <kabel@kernel.org>,
 =?UTF-8?q?Marek=20Moj=C3=ADk?= <marek.mojik@nic.cz>,
 Peng Fan <peng.fan@nxp.com>, Priyanka Jain <priyanka.jain@nxp.com>,
 Qiang Zhao <qiang.zhao@nxp.com>, Shengzhou Liu <Shengzhou.Liu@nxp.com>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 Mario Six <mario.six@gdsys.cc>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Michael Trimarchi <michael@amarulasolutions.com>,
 Heiko Schocher <hs@nabladev.com>,
 Holger Brunck <holger.brunck@hitachienergy.com>,
 Simon Glass <sjg@chromium.org>
Subject: [PATCH v4 01/13] board: nxp: p1_p2_rdb_pc,
 p1010rdb: Drop unused SPL gd copy
Date: Wed, 16 Dec 2026 10:34:56 +0200
Message-ID: <20261216083508.51959-2-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261216083508.51959-1-pepe.schlehofer@gmail.com>
References: <20261119133310.22732-1-pepe.schlehofer@gmail.com>
 <20261216083508.51959-1-pepe.schlehofer@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The SPL board_init_r() of these boards points its gd parameter, which
shadows the global gd, at CONFIG_VAL(GD_ADDR), clears that area and
stores bd, the full malloc flag and, in the NAND TPLs, the location of
the loaded environment there. The SPL keeps running on the global data
that cpu_init_early_f() set up in the initial RAM, so nothing reads
this copy.

The next patch makes gd LTO safe, and gd can then no longer be the name
of a parameter. Drop the copy and the stores to it instead of moving
the global data to CONFIG_VAL(GD_ADDR): on the P1/P2 RDB SD card SPLs
that address is 4 KiB below the stack top, and the 8 KiB environment
buffer of env_mmc_load_singular() would overwrite it.

No functional change: the SPLs and TPLs lose only the stores to the
copy.

Tested on CZ.NIC Turris 1.1 (SD boot, with the LTO build of this
series).

Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
Reviewed-by: Marek Mojík <marek.mojik@nic.cz>
Cc: Priyanka Jain <priyanka.jain@nxp.com>
Cc: Qiang Zhao <qiang.zhao@nxp.com>
Cc: Peng Fan <peng.fan@nxp.com>
Cc: Marek Behún <kabel@kernel.org>
Cc: Marek Mojík <marek.mojik@nic.cz>
---
(no changes since v1)
---
 board/nxp/p1010rdb/spl.c     | 9 +--------
 board/nxp/p1_p2_rdb_pc/spl.c | 9 +--------
 2 files changed, 2 insertions(+), 16 deletions(-)

diff --git a/board/nxp/p1010rdb/spl.c b/board/nxp/p1010rdb/spl.c
index fc26cef2cc8..7c36026a55a 100644
--- a/board/nxp/p1010rdb/spl.c
+++ b/board/nxp/p1010rdb/spl.c
@@ -60,22 +60,17 @@ void board_init_f(ulong bootflag)
 	relocate_code(CONFIG_VAL(RELOC_STACK), 0, CONFIG_SPL_RELOC_TEXT_BASE);
 }
 
-void board_init_r(gd_t *gd, ulong dest_addr)
+void board_init_r(gd_t *dummy, ulong dest_addr)
 {
-	/* Pointer is writable since we allocated a register for it */
-	gd = (gd_t *)CONFIG_VAL(GD_ADDR);
 	struct bd_info *bd;
 
-	memset(gd, 0, sizeof(gd_t));
 	bd = (struct bd_info *)(CONFIG_VAL(GD_ADDR) + sizeof(gd_t));
 	memset(bd, 0, sizeof(struct bd_info));
-	gd->bd = bd;
 
 	arch_cpu_init();
 	get_clocks();
 	mem_malloc_init(CONFIG_VAL(RELOC_MALLOC_ADDR),
 			CONFIG_VAL(RELOC_MALLOC_SIZE));
-	gd->flags |= GD_FLG_FULL_MALLOC_INIT;
 
 #ifndef CONFIG_SPL_NAND_BOOT
 	env_init();
@@ -88,8 +83,6 @@ void board_init_r(gd_t *gd, ulong dest_addr)
 #ifdef CONFIG_SPL_NAND_BOOT
 	nand_spl_load_image(CONFIG_ENV_OFFSET, CONFIG_ENV_SIZE,
 			    (uchar *)SPL_ENV_ADDR);
-			    gd->env_addr  = (ulong)(SPL_ENV_ADDR);
-	gd->env_valid = ENV_VALID;
 #else
 	env_relocate();
 #endif
diff --git a/board/nxp/p1_p2_rdb_pc/spl.c b/board/nxp/p1_p2_rdb_pc/spl.c
index b07f481fbf9..6db77682e3c 100644
--- a/board/nxp/p1_p2_rdb_pc/spl.c
+++ b/board/nxp/p1_p2_rdb_pc/spl.c
@@ -72,22 +72,17 @@ void board_init_f(ulong bootflag)
 	relocate_code(CONFIG_VAL(RELOC_STACK), 0, CONFIG_SPL_RELOC_TEXT_BASE);
 }
 
-void board_init_r(gd_t *gd, ulong dest_addr)
+void board_init_r(gd_t *dummy, ulong dest_addr)
 {
-	/* Pointer is writable since we allocated a register for it */
-	gd = (gd_t *)CONFIG_VAL(GD_ADDR);
 	struct bd_info *bd;
 
-	memset(gd, 0, sizeof(gd_t));
 	bd = (struct bd_info *)(CONFIG_VAL(GD_ADDR) + sizeof(gd_t));
 	memset(bd, 0, sizeof(struct bd_info));
-	gd->bd = bd;
 
 	arch_cpu_init();
 	get_clocks();
 	mem_malloc_init(CONFIG_VAL(RELOC_MALLOC_ADDR),
 			CONFIG_VAL(RELOC_MALLOC_SIZE));
-	gd->flags |= GD_FLG_FULL_MALLOC_INIT;
 
 #ifdef CONFIG_SPL_ENV_SUPPORT
 #ifndef CONFIG_SPL_NAND_BOOT
@@ -102,8 +97,6 @@ void board_init_r(gd_t *gd, ulong dest_addr)
 #ifdef CONFIG_SPL_NAND_BOOT
 	nand_spl_load_image(CONFIG_ENV_OFFSET, CONFIG_ENV_SIZE,
 			    (uchar *)SPL_ENV_ADDR);
-	gd->env_addr  = (ulong)(SPL_ENV_ADDR);
-	gd->env_valid = ENV_VALID;
 #else
 	env_relocate();
 #endif
-- 
2.54.0 (Apple Git-157)

