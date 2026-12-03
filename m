Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F22B606A32D
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 17:19:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=IMPZd7QY;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=d3MGdGa4
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id DE8B186782;
	Thu,  3 Dec 2026 17:19:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id witfGBUh8gBo; Thu,  3 Dec 2026 17:19:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 13BD186778
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796318396;
	b=VSEyowm7qnEvjEVUu131ONVzmZAmovOYTj5mUBV4FhgBv49g/+UNxBBxkajWZsZwvPRW
	 sloXwPr8KhrAZetmd5E93fdbkYemOar7E4mgSrvo/gMbil01QDFYQt4tYVHNNhXYSjZNS
	 V3dVa8gbPp3p+DplyhfV8vhDOx9xB5pSUGcRjwRJ1NkgzN/angqsVTEquQhFa+tlDdBiw
	 9R5UBlIypWk4G1DzxZ51ByAz0cZ/DYdjwfT/+lCWTnuOV4bjq9ok3zfh0VzR/eX3fhY76
	 WFB0cYd8AiHm9qaMmqdB3CzjHerif8bC0C0jZQ+yvvCGwfbeRCD4githrPaz0jar36Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796318396;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=firUyxtO9KLRMcFx16aO8Scj7YJsAy+Cv+h0WgfxJdo=;
	b=OGtiht/ZJwIgYPtYRTEX1OedgmYcvEkUBMW7y7d49FAI2wiJ0ZpQdpHnTSGNWsDJJMZl
	 gbAUT34ClXeSoU+DxpUxpfHftJMBd0RhU4BcSPBYi6m1cH/xIDvdmiZHzajqknb77kKrV
	 fn7YaECojxjUElTgvj/qzlk9a8WmMOW6EHSLHtQ2A/RG+v41el50eep+NpY4JBZx4SS6X
	 F7+vjwaAlybs4FliO+DMAGDtoVmf12FCFbp6v1KtX5h+edw9M9IVVpMuUtFJ7kxBbRooa
	 +gNio9Cx7Cnay0JM6qkXOxMJPGAuAYDkqunSohoKalMsKC/d5a5bC3s6bNzvhQd8I3A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796318396;
	bh=firUyxtO9KLRMcFx16aO8Scj7YJsAy+Cv+h0WgfxJdo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=IMPZd7QYDHXj9XcVCylwwybA/xcu/V/btCh8RV9ADivKxBOXCAr7I8xfDidYhRK/m
	 xDn2/Ea4dd9aF6yu3b/fklsYmWCbv+LQbVWIrJc/Rwk02fxHSA0vyLAjobOw1kNDB+
	 xMnQ2Y7AQOWfk2vzeOPp/gURclah5y8C89I4JrJ17Y2sEJ0ZEdGEFtq2VYr+Hw5snB
	 hgdvHO6le2uGtdDnzsw7rG1MUSOfsrlEdUPrhrK701ecTq3fIBpNGq4s5viarcC2mf
	 EnDrNFdWHAwROzeZYI8jVDSxjCUKeySR0dyvQgq5XvTui965kwEWrpR43Og8EqaPgt
	 eW4iGuxHLH9Fw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 13BD186778;
	Thu,  3 Dec 2026 17:19:56 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 022DC2B0
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E870B4051D
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id E_xTN57raz0D for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 17:19:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1928440486
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32c; helo=mail-wm1-x32c.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=d3MGdGa4
Received: from mail-wm1-x32c.google.com (mail-wm1-x32c.google.com
 [IPv6:2a00:1450:4864:20::32c])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1928440486
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:33 +0000 (UTC)
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4bb6886d30aso27465e9.3
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 09:19:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796318372; x=1796923172;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=firUyxtO9KLRMcFx16aO8Scj7YJsAy+Cv+h0WgfxJdo=;
 b=d3MGdGa4J30qXj5TKV7bfgv3r8AJAuhQR9mdUdHnPRRpeLpUDa3PjpVov58RswOo02
 PgN3tR7TJifDp6J89pdGtZBPBE5cOXE4g+6bJwzh0f9LEsBKA9w5NakLhdyDRwQfqPRY
 QPuJM1bQ8XEqDFYABIWtea24o/C+tlYFIPIp8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796318372; x=1796923172;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=firUyxtO9KLRMcFx16aO8Scj7YJsAy+Cv+h0WgfxJdo=;
 b=1J2j8UTKco54dvLp7ZJ+DAkS/CpGb3X9ZLBxfCiOeAV3G9lsYw4gveP7BCN3kgI5Ui
 hjkE8xmDEN4XkNCPmq8i0hUiHfh4IjYsT1gtaoHROHAetoAIgH5XIodHGd0b+oxymMU8
 wx5izDuiQa/4dPRj7GNhgEbGlx1v5KsdxckOMR31/LGLyJGc+26J3QBEqnaR4VeYcv2C
 L8YmBIW6KOy9j8XViMdfYxWr3pzjm0cQTUYFaKgrwTbT1PUfIwR8WtMl8AACbSpnrFyp
 Plci0QDmKjyYSfPkf/iXt5r2bIaoHLsnZMaN19wU4yWFcnd17EqTVumPEelzCgLbZjAz
 lK2g==
X-Forwarded-Encrypted: i=1;
 AL+hErECKRTPAU3EaJ98wmSQuhG/n5YXS0gDQW+Teq8+XyjgKTreYpHCnoy2hKioqE5IX33j92ikj3M=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z88fIWZLnBVhkcjkeUbqE2jDVMHSkdWEaffPiWO3ee8sTbxHtHH
 i8sakUmsSb+lzu+DzTNsQUOSnNDKSlMeLR86oMrfhezJ3gwfpr4YvLh8QvV073zXzAs=
X-Gm-Gg: AZFdTZfDnD+KBa+pouTWQCRvI1TVLNE/eVaarF2D3a1tkmq56fGXspscbDHMlsFphCb
 l7R+l2s5evvmjpwuORkBgjTbqlUnNtpGPQ1H6kq7sX8pM/v8rQrnzCy2rPjg6Uc7CD2TxBhiB/T
 +s44C6KK3EEpxN7nw0L1Y8pk5D+c/B2/iuVTvDOt/TGQWHdR7f2G6+itLDl8LFW1Prkrn0b1eaS
 RWfi5lnPhl/XFMDtLYb4yPQuRw8NTsB5+EWhgl0Fi+HUPUuZQjESzzMndIXavMMT304R+OCGzLG
 qpEQDEmM6ZYR+qvWbK1sipWKJgFnGjGLZ6TdcsPYWh+4Lb+1zwC3RLD55FpWWmjsDi5qYWKGyva
 1XbEl8zh5NE6Zd2p2nlU2Q1D4uGuCdoTgaXyH5u1JVlgOtMlK07zwK2DmWWjzjeQy01s3CIHMOF
 J1T2xFylLcXSXt2CVCDoMbZFkTaF1yB2xfdoI/dvEU8w/YjpMV1QmSKJol1e0rVC4JvP93j2uYg
 85ktl/vNwW3bdQfNvJxAUsRS8SCEeN4WsTrbOmlPJJvLIrPYj62JcrHZH2rHCno0tsXplO60zl1
 487nGsMC5mx5NNKzAeAhnStRwh7Yyuf7NlaC+OkL1iDn2Q4r4D68r32gJvxKlkqGphVozkB0VYm
 eufVWyrVzImOTf7GTSx0o+qzSYcnB3WzvoJF4MroYNf7jiOwUTLbhyIZ8s04AGGuH+ItnEnwmIk
 DgI2yuglonbPdxPQqH1k68Ba5m4w==
X-Received: by 2002:a05:600c:4e16:b0:4bb:6f77:1e35 with SMTP id
 5b1f17b1804b1-4bb88810991mr914917175e9.21.1796318371800; 
 Thu, 03 Dec 2026 09:19:31 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d173ab8e3fsm329012f8f.42.2026.12.03.09.19.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 09:19:31 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Patrice Chotard <patrice.chotard@foss.st.com>,
 Patrick Delaunay <patrick.delaunay@foss.st.com>
Cc: michael@amarulasolutions.com, Yannick Fertre <yannick.fertre@foss.st.com>,
 linux-amarula@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Tom Rini <trini@konsulko.com>, David Lechner <dlechner@baylibre.com>,
 u-boot@lists.u-boot-project.org (open list)
Subject: [PATCH v4 19/29] splash: make splash_video_logo_load() available to
 boards
Date: Thu,  3 Dec 2026 18:18:04 +0100
Message-ID: <20261203171852.62649-20-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203171852.62649-1-dario.binacchi@amarulasolutions.com>
References: <20261203171852.62649-1-dario.binacchi@amarulasolutions.com>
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Boards providing their own splash_screen_prepare() to load the splash
image from a board specific location have no way to fall back to the
built-in logo when that image is missing.

Export splash_video_logo_load(), which copies the built-in logo to
the "splashimage" address, so that they can use it as fallback.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Reviewed-by: Tom Rini <trini@konsulko.com>

---

(no changes since v2)

Changes in v2:
- Add Reviewed-by tag

 common/splash.c  | 4 +---
 include/splash.h | 9 +++++++++
 2 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/common/splash.c b/common/splash.c
index 8a65ae597771..5502b4f5452f 100644
--- a/common/splash.c
+++ b/common/splash.c
@@ -70,7 +70,7 @@ static struct splash_location default_splash_locations[] = {
 
 #include <bmp_logo_data.h>
 
-static int splash_video_logo_load(void)
+int splash_video_logo_load(void)
 {
 	char *splashimage;
 	ulong bmp_load_addr;
@@ -90,8 +90,6 @@ static int splash_video_logo_load(void)
 
 	return 0;
 }
-#else
-static inline int splash_video_logo_load(void) { return -ENOSYS; }
 #endif
 
 __weak int splash_screen_prepare(void)
diff --git a/include/splash.h b/include/splash.h
index 7671bd7e9c44..0a3ea0346030 100644
--- a/include/splash.h
+++ b/include/splash.h
@@ -61,6 +61,15 @@ static inline int splash_source_load(struct splash_location *locations,
 }
 #endif
 
+#if IS_ENABLED(CONFIG_VIDEO_LOGO)
+int splash_video_logo_load(void);
+#else
+static inline int splash_video_logo_load(void)
+{
+	return -ENOSYS;
+}
+#endif
+
 int splash_screen_prepare(void);
 void splash_get_pos(int *x, int *y);
 int splash_display(void);
-- 
2.43.0

