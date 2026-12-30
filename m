Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C83C606A31F
	for <u-boot@archiver.kernel.org>; Wed, 30 Dec 2026 13:48:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Q5wBmLZn;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=duQfeoqx
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 136A480AA0;
	Wed, 30 Dec 2026 13:48:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oE5G0VTkVAM6; Wed, 30 Dec 2026 13:48:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 04B1D80B50
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798638516;
	b=AaU+AdKZL7FhA4fwuC5pmJcXciNss3W1eTu65DDtFv2Ssm+UvNMl1bDKCufDMet3ej8n
	 X272v6pxbT+bW3clhHfyzwgS208r3GTnMysjhylAhJzOupCB3BJuzp0xWR/G1j1qCCe6z
	 cnv4FsoA1IuWs7yMKAkvUilZhbITwM2kPETKZCiATOuV5JmlUtvUd/kTJh+WONpNidb7g
	 P0XDOIA6qMQdCMFQ65QkoZIoLPAKPVPC4Z1tTIHnfil+ug4TyF0gnIfVSoyTvbrZ8Pq2G
	 aLY+VDtjp6oyRhXm35dQz4S8CuE69O2edINQFNkywpzBmnGHsyuZHJlko1GrpI7RUJA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798638516;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=mXckbNelxjl8dCbcSL4vTOihEH0EDjucnhV0EcvrUH4=;
	b=XU/JJkJCRFrg8KfvPWPcZn4heWW2vH5EeBHoRUeBD742/4IL3cWxlt7en7JHC6u1YRUl
	 egaoRWhpvIY2DzsJmGzMNKg4GI6XdO+7mSiwt+4iDA0jWdY+l1uuvJHhagv+bRAzd4Aig
	 eAm9xU5er+0j9Jmop1fjFF/lSCPv/spPZsfiQe/0w9A/kRkBWlXxqa34twGgYuANCFQKB
	 moiygDr04wYin1hcNnhZvRTQZ4/X9FQyBTQT7KN56VZKZkuFs7hou9rfay10FtgYkN+L4
	 9NC7rqJzJPWXG1PGLZRzukwmvNnObY41sh7/bhTtWCK2WF8hcnxJH1+vgCZ1vscjjvQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=duQfeoqx;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798638516;
	bh=mXckbNelxjl8dCbcSL4vTOihEH0EDjucnhV0EcvrUH4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Q5wBmLZnPYNl9Cr+hjIDDagIp2+OwuiaHWBBZRTlOqWd2tcMBJRyw4VI4wfYJ7Gvc
	 UMcr3ljqzXbmJZZvJf8nCYZedgPyFwH/nja3SPhtvGo7iGvonQIfZeWc0EIEhE8yW1
	 Nuej1R8Fm8G15owwivT4y/yQKgIfoGzO0DV5yGBDH4hFRegGcekIcMs4gNKmye/uF1
	 8xZfzdaCr1/vph2rE/DJncFWB5RMQy8t9BqfqUCn0ZEOdXl/kRujcA+nvoQgWXIGoX
	 PGCSaukTixJs8BaGgOHyFo2SwvI8Lh9wYnUmmIaR23GVPr3ykzlOASdBsP23DeiRYv
	 J+u91zk/AuDNg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 04B1D80B50;
	Wed, 30 Dec 2026 13:48:36 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id BC528D7
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 04:57:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id AD9B580881
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 04:57:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nJ1RmZ6a1e-o for <u-boot@lists.u-boot-project.org>;
 Wed, 30 Dec 2026 04:57:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org C1A8380879
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=185.125.188.123
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.188.123;
 helo=smtp-relay-internal-1.canonical.com;
 envelope-from=aristo.chen@canonical.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=canonical.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com
 header.a=rsa-sha256 header.s=20251003 header.b=duQfeoqx
Received: from smtp-relay-internal-1.canonical.com
 (smtp-relay-internal-1.canonical.com [185.125.188.123])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C1A8380879
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 04:57:34 +0000 (UTC)
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com
 [209.85.214.198])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 835123F6EC
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 04:57:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1798606652;
 bh=mXckbNelxjl8dCbcSL4vTOihEH0EDjucnhV0EcvrUH4=;
 h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
 MIME-Version;
 b=duQfeoqxX3dTm+Z6j/qFVBkGMocTnOmFOs9g0Cizvmo9b0YzXpUF9bvZnF/K7k3Gm
 eMEEvawUC8iMp6yWVCegX55oFnqjWg2WlEHlBy8rsgpQueUJ5SNNlAg/o7i0sEvAPk
 rp9pczl+TV5LapVQMJ9lbTgJDdOkVDdX+MKFjkqXAuk/cV005jULDm2dIINgMGL5Gp
 L0y4n9on/HlO7mQUpMWqZpiECC/5mc2oQZQlSxv1RjKEd74iQLYRzBC5sZrrJZpnCY
 DUQXO8VqKyw9sPr/5JQSuUowm4v6gIe2VAb1ZOuLu7hzwIvm13TTAZMxx3oOUYWrCO
 EvO4r9DiRelYWGGS6rfU3Ls48VgsRZwWvsL2zquuKew5MWQR6Bvo4n3hFyZk72EMlI
 yf9+I3PvSNV4ajOb2HpV8TDaII7mnu7Zu2RCgkaq6NViWur9S4we27eVQEgHr5v79T
 VcNJKJqaaLvFW2Sdo8KbTQLIdfvlDQJMfwiqNiUEtZvWbojzjv22BC2S7fuzgo8UKV
 38O6Miz9ZLPPKEYyZal73x79rIdR2BH28psGN8Rw3vatnqkoStEvxLTmpTJwCtCXBH
 Rfi3W4INOL0DJrcNCNocUF0nHnipzZ/GeDfW58gHXQgQMP1XExvNbmSqqBlY10qqRe
 j0sk2Lnag+sg5x/Fjb/DXaXw=
Received: by mail-pl1-f198.google.com with SMTP id
 d9443c01a7336-2f400b34631so98393255ad.2
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 20:57:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798606651; x=1799211451;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=mXckbNelxjl8dCbcSL4vTOihEH0EDjucnhV0EcvrUH4=;
 b=vT//qaTQGYw4+8+oqgi2KbAHcbToBmOz5oiRR6hqPHwkK6rFfLEGTNf4cBkMKYB7Aw
 uTToIfCnm7Ax/YMIGwNjFhfokDzRho9ukMSBleR/UWHWceTRac1x/IPJW4F5UelLDvcb
 BNUMlH+r4hPwgA3N9SxSQ+292J2O0b38I3O9qg0Cvxs0YVDTedY2BiYrpZfw45cksbbh
 c9/f3E844UFvvj1RHt/HE3sDU51EuwnAuxsVwPvAG7S/JgCLRc/XADuZwX0YH8wJnliN
 8T/LGT7YqbFXZvC/1YdNBSqrWdespi2cwTF3Z43NiVgHv1RHpKC1yRXhjZZ7jwNQ2m4z
 d+7Q==
X-Gm-Message-State: AB4q+uHkqmsjQSNAnWOoQkGDt942QU2vwlD0VFuYt11MQQWBRKUD/LEk
 UlZBXE5iDqmcembyg0Q6P2E2bqmepiDfl+b3rNK4pN6nIXYQ+Ui01OAmKloGTyPdNUwjyiJhHw6
 4obzhtZrWVHLFcLjllAFrWLRDXICkRx6vbTTMFROvlVwaTAwcAyTTbPYdDQ9R3JPRF199okOlNs
 YuWUbTAxKUCBwJVhQ6OA==
X-Gm-Gg: AZFdTZdXwmdxhKtynXZvwMRCAES3pasxeTYqQH/Agrz6vatG88gujMfy4nnKUIfuYMy
 gLRvOuKuPY53I1Ql5U/gjJxJJWj+mgwdY/RkPXtCv2OG/fNo5j8pFZhZ8fmUxlBfniYNdXV5OC0
 fWapz9glwHJZ1r/mBTEwkRtK+lJkvHIf2NKUd3h4q0Yz4rNb5ButzSarCj+fRstVKDFyl9HejCb
 YieSN/8+3zqTdFYXw8YO5CQemDba7NMo96QpoRHkXFM5KJxW6oJkuLg9WxFWqZEC7m9Q3t4goyo
 iXhd2fYgRA3OguQZBR3flnR3ISWfFkKr2QXh/QaczsliFm3BhRyobm21yhXLs1q1UI4Qq9dUJdY
 bjcZZNkLrMRRqvE5xLqudvpu19tSLqxZYMCy568HGLb9ulGvJOeZF/7ceUpaZPGBWZoWbmSd46L
 eH4n1+o+AWWvsRoFSgXIQizs13i+0Kath0SeKYT2Z8pNeC3fxsViSlei6X0+2sJFSmN7v3eGphT
 7LvGmFHXU+QvFvGLoc=
X-Received: by 2002:a17:903:2284:b0:2f7:21f3:b6d with SMTP id
 d9443c01a7336-2f772376668mr204567295ad.40.1798606651025; 
 Tue, 29 Dec 2026 20:57:31 -0800 (PST)
X-Received: by 2002:a17:903:2284:b0:2f7:21f3:b6d with SMTP id
 d9443c01a7336-2f772376668mr204567145ad.40.1798606650656; 
 Tue, 29 Dec 2026 20:57:30 -0800 (PST)
Received: from noble-uboot.tail872496.ts.net
 (2001-b011-3808-dee5-288a-331c-9741-5a56.dynamic-ip6.hinet.net.
 [2001:b011:3808:dee5:288a:331c:9741:5a56])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f246264551sm23611832b3a.30.2026.12.29.20.57.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 20:57:30 -0800 (PST)
From: Aristo Chen <aristo.chen@canonical.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Sughosh Ganu <sughosh.ganu@arm.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Marek Vasut <marek.vasut@mailbox.org>,
 Aristo Chen <aristo.chen@canonical.com>,
 Daniel Golle <daniel@makrotopia.org>
Subject: [PATCH v1 1/2] bootm: keep the kernel_noload buffer below the end of
 the bootm window
Date: Wed, 30 Dec 2026 04:03:01 +0000
Message-ID: <20261230045501.1529384-2-aristo.chen@canonical.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230045501.1529384-1-aristo.chen@canonical.com>
References: <20261230045501.1529384-1-aristo.chen@canonical.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 30 Dec 2026 13:48:30 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

bootm_low and bootm_size restrict the memory that bootm may use. Up to
v2024.10 this included the buffer for a compressed kernel_noload kernel,
because it came from an LMB that only covered that window. Since the LMB
map is global, bootm_load_os() takes the buffer from anywhere in free
memory, usually near the top of RAM.

At that point bootm has not seen the reserved-memory nodes of the kernel's
device tree, so the kernel can end up on top of one of them, even if the
board restricts bootm to another part of RAM.

Allocate the buffer below bootm_low + bootm_size. boot_ramdisk_high() and
boot_relocate_fdt() place the ramdisk and the device tree in the same
way, with bootm_mapsize as the size. As there, only the upper end is
enforced: if the window is full, the buffer can end up below bootm_low,
where v2024.10 failed.

Without bootm_low and bootm_size their defaults apply, as they did up to
v2024.10: the buffer is then normally allocated below gd->ram_top, and
below gd->ram_base + gd->ram_size if that is lower. On a board with free
RAM above that limit the buffer therefore moves below it.

If the sum wraps to 0, as it does with a 32-bit phys_addr_t for RAM that
ends at 4 GiB, the allocator takes that as no limit, which is the
behaviour before this patch.

Fixes: ed17a33fed29 ("lmb: make LMB memory map persistent and global")
Signed-off-by: Aristo Chen <aristo.chen@canonical.com>
---
 boot/bootm.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/boot/bootm.c b/boot/bootm.c
index daf67be3e0c..81a689a35c2 100644
--- a/boot/bootm.c
+++ b/boot/bootm.c
@@ -795,10 +795,11 @@ static int bootm_load_os(struct bootm_headers *images, int boot_progress)
 	 * Otherwise fall back to an 8x multiplier, which comfortably covers
 	 * what zstd and xz achieve on real kernels with headroom for
 	 * well-compressed payloads. Use an alignment of 2MB since this
-	 * might help arm64.
+	 * might help arm64. Keep the buffer below bootm_low + bootm_size,
+	 * the end of the memory that bootm may use.
 	 */
 	if (os.type == IH_TYPE_KERNEL_NOLOAD && os.comp != IH_COMP_NONE) {
-		phys_addr_t addr;
+		phys_addr_t addr = env_get_bootm_low() + env_get_bootm_size();
 		ulong hdr_size = 0;
 
 		switch (os.comp) {
@@ -834,7 +835,7 @@ static int bootm_load_os(struct bootm_headers *images, int boot_progress)
 		else
 			decomp_len = ALIGN(image_len * 8, SZ_1M);
 		decomp_limit = BOOTM_DECOMP_LIMIT_PER_IMAGE;
-		err = lmb_alloc_mem(LMB_MEM_ALLOC_ANY, SZ_2M, &addr,
+		err = lmb_alloc_mem(LMB_MEM_ALLOC_MAX, SZ_2M, &addr,
 				    decomp_len, LMB_NONE);
 		if (err)
 			return 1;
-- 
2.43.0

