Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE0D6606A31A
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 13:20:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=JfxNSMYC;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JS8IsnBI
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6151C40B3A;
	Fri, 11 Dec 2026 13:20:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JugjWX8bW9JY; Fri, 11 Dec 2026 13:20:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9026D40B2F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796995210;
	b=R9anvI+PQqjpfls/eqiXlcmpIXrcuZt8fsEqs+02zzkDWrlQodZwOXh3Ng4MkZiwjYJK
	 iF7zcp9MAG+i4s8DEJBybr61JwXj0oYdnkD2BeQmNJ7jMXLDIXWth8F6Cz8M4EeoCPHqo
	 tqTXFxrU1in5cOarTouXU90I5mFg4+xtI3lhLMvWVOYK2ZWB3hDNhcaFS7kx+K4lUvMQW
	 sO6nAPeuEmjlN8TfW9w2jaEDs+x8DeuCowRxwSZPPXs42aMsT5DMFFWfZrLbCWtPEPNUp
	 pJe0CG8VRlCVMMibZWkqY8JlWSVvRZ2+7hgG5QfTzIRxwmLbM7y91blcLu96MMavpUQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796995210;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=dyZUzg7KEIDAPTdIgtXsaGvCxnQ2ZEwBDi1qDwCw/Ms=;
	b=DxOpOklTApJIvxXgdQHv5w5WN6VSi004PFYZ2nIk95MhPZaJqnMdx2buJUDkFni3PPFk
	 P4GDEId+KTOguexyktUNKCZOZN6mI0p1HinS4WpqLJgMR72UnaYsbT9dexLZSusaLa9LT
	 bjonREv41un1VkW2siLwAPT0f7tMb3DJwhMkexyAgoqlINJ32vf+TPZ8OLdoopX4lQwuh
	 8jHKLCnSMzj637HiMxClw25f04CgylNvc0g5Fi8IRxaMIo6FZaYbahCKiE3O8WkvAPr/c
	 cNFZIwAMzvoMsSzAEmiS+P+6W7ZKOrnB03TgljbU4TZDWyWIx/5xyf6jO1dxg/Jz3eQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JS8IsnBI;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796995210;
	bh=dyZUzg7KEIDAPTdIgtXsaGvCxnQ2ZEwBDi1qDwCw/Ms=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=JfxNSMYCi9cSUz0D/dxj+GC2hIr3Nc2F2cREZLKGkh8tw+7AXqlD8qFetWO7My1Fb
	 nw3IpAf4FuaZQFqIc+eNIGAM96Hz9xBJH5oi8XN/TXi2VeUuaLJSSoq97u55Fg15EY
	 Jn9LITPoYJNfMaxAxIvBgFZYyVhQ7/mBQhXoxCMPJE0gh+t7zJFZSQPc1WAkFrXCtF
	 y5NI2OfzrVpGsxB0jHYw6iulb/49Q0HvbpgXTqPoEhfVcGX3Aq1jmosoFg1R8kM+1h
	 5qSbW9ylAib1SXHAuTFf55xL9lDtLzAD5Y4mDNnQI1D9MzKrbTqykIs3jIpZkfyZnv
	 5461dO8GkH6mQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9026D40B2F;
	Fri, 11 Dec 2026 13:20:10 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 33D9A325
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 01:20:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 19C9F40ACF
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 01:20:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Q-qNdv3xiwN6 for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 01:20:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1BCFE40AB5
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::433"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::433; helo=mail-wr1-x433.google.com;
 envelope-from=pmazzini@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=JS8IsnBI
Received: from mail-wr1-x433.google.com (mail-wr1-x433.google.com
 [IPv6:2a00:1450:4864:20::433])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1BCFE40AB5
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 01:20:44 +0000 (UTC)
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-4a358881793so206169f8f.0
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 17:20:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796952043; x=1797556843;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=dyZUzg7KEIDAPTdIgtXsaGvCxnQ2ZEwBDi1qDwCw/Ms=;
 b=JS8IsnBIQvS+3adnLiiSlP+luWctmUcOzfUzbVj5lXPhc4wUsGQdmRH0rMoUSWQVIu
 zQDmoxRVIAQKhEzoTZ7wbO0cKaSVSRYZ4XSQe9o0w8rAF5oRuS0cZcOgs+W8lr4Eercv
 o8ntK/MHMrA9gh2qtqY+oxpN/Cx5aVOjdYHm78cgGeF6kstNMsYAX6zDeTYNo/tyFLkv
 EYe5gkxqbqFxv8P0MYDfTgPLM/ROwRLdL/HPEWOutitKw3JIcWfBwmswmSOdexvHiFq+
 vToGBLK7WTgt7hO+NXUYqZQaortQKDx4lNmizWv67e8ls7CuYO0NvtBwj3Mc6g8V2sN2
 CH5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796952043; x=1797556843;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dyZUzg7KEIDAPTdIgtXsaGvCxnQ2ZEwBDi1qDwCw/Ms=;
 b=nwHAM+dHuE5ov73m5pJYFGEyccd8s3btVNAyGlpH9mpdEi02xVF5Dz8W53RcLFX9QS
 KBg4h8kFv6GdS7VP1OaS/Jk5/4o73AhcUkiIis+adeRqUfe5XzlslSd9KBx089LkwWP8
 EchunebNADTolin7UwbLqYKveX1XNj52IF/OWIAPikp8a4wn16TxQAfvytDlhYA34U/w
 ihb7PWPNEO3ymeBwmDIpls6y8WI8FNSwRFYvaij8t272TLwsGRdyabUfKkmbmDH8nCMr
 HP9KMi8f1sjCvQPaUiw0qTmZweDjpVFA1z1OK0qE+jBu8Lvem4WQ3Q4KIMHR5UZAivjr
 WA7A==
X-Forwarded-Encrypted: i=1;
 AL+hErGt+eesa9X73O/TQIcgV1yJdYToZyzEA/qmU0/9CuIVzZeaaZtH4EZ9O0E+gYT22SGzXA33KPM=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uH4FlyyT9UOuASfL8kbTiB/HfDhtW4mGnQpyWU+IixUpzsQj27I
 y6sQ+vNbgr6toYNMx9LLmUDAK4aCvkS5v5mwG/2Cb6q5dCcykE/mp2DG
X-Gm-Gg: AZFdTZf1xh48udx8K8yLDN7JsdhS9oYi5lSOWf/7QkeBwdKxBx99fLY9JWnPTCnTTmI
 3sbkk0LZF7Xbka3H2bY9v9QxOuc74u0YaLjRc6sZOXX1XI+kCK12Ya092Zo1nUHzaGI0R7nWGfY
 gjgawxpSYNMdIJnjTZiT2Yb5io2l/QBAMb2al7bD11t657QbRs1DmZQrKv+Kcf5lyA0Gmt1yvt3
 EsU+xuZBYwSFFab2FGDRU2VEWk+kDRWVWCQJ16NjZ+QUwxNYr6IYriMVrUupxg94PbwwAAhWDlI
 HctZI5y3fc8kBHd8CVwGHHJYkDtoQL4FDLVyS80CJs+SvcylvxtfmYt5yjytP3XAGOvGQPhD5f7
 bOgWhhVBuxSpzJhW/XF8Kqn64S+8TBOousfPVkgxMDWpXgDriRmfqjgKHQN4CUiOj/1v+RQKPua
 5xGbKquArqQ4/meEp2xwIjDOjwldbDt/uLIByDL+QGqrLnpKWiPLl4iFmXq2Jabfxnt7f+F0DSk
 c6rf+bhgNYaNbg22vfRNpX0Ns4dSIjNOA9j9AZpxx0e+fzGq9Y3YF2kNnZ2gCQf8A6M8sl2+biI
 n43/cFv79v3A+BzfIlKKJd+0nuS5srD7MWKAubFX068KkyA7AcUZK3KQ08zrveOGnQ4C++u2NhA
 =
X-Received: by 2002:a5d:584d:0:b0:4a7:b8ab:df86 with SMTP id
 ffacd0b85a97d-4e33f5f7b1fmr1500735f8f.38.1796952042610; 
 Thu, 10 Dec 2026 17:20:42 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c092:400::5:7cd8])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e3418b3661sm2014942f8f.20.2026.12.10.17.20.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 17:20:41 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Quentin Schulz <u-boot@0leil.net>
Cc: Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org, Pablo Mazzini <pmazzini@gmail.com>
Subject: [PATCH] rockchip: bootrom: Restore the BootROM mode and vectors
Date: Fri, 11 Dec 2026 01:20:32 +0000
Message-ID: <20261211012032.419568-1-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 11 Dec 2026 13:20:09 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The BootROM can call the SPL in IRQ mode, from its USB download, with
the vectors at 0. The armv7 start code switches to SVC mode and points
VBAR to the SPL vectors, so returning to the BootROM hangs the download.

Save CPSR and VBAR in save_boot_params() and restore them before
returning, as sunxi does for FEL.

Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
---

Notes:
    Tested on an RK3126C board, loading the SPL over USB with rkdeveloptool.

 arch/arm/mach-rockchip/bootrom.c | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/arch/arm/mach-rockchip/bootrom.c b/arch/arm/mach-rockchip/bootrom.c
index 1db38546d55..20bbfdc727d 100644
--- a/arch/arm/mach-rockchip/bootrom.c
+++ b/arch/arm/mach-rockchip/bootrom.c
@@ -17,8 +17,22 @@
  */
 static jmp_buf brom_ctx __section(".data");
 
+#ifndef CONFIG_ARM64
+/*
+ * The BootROM can call us in IRQ mode, from its USB download, but the
+ * armv7 start code switches to SVC mode and moves the vectors.
+ */
+static u32 brom_cpsr __section(".data");
+static u32 brom_vbar __section(".data");
+#endif
+
 static void _back_to_bootrom(enum rockchip_bootrom_cmd brom_cmd)
 {
+#ifndef CONFIG_ARM64
+	asm volatile("mcr p15, 0, %0, c12, c0, 0" : : "r" (brom_vbar));
+	isb();
+	asm volatile("msr cpsr_c, %0" : : "r" (brom_cpsr));
+#endif
 	longjmp(brom_ctx, brom_cmd);
 }
 
@@ -69,6 +83,10 @@ int save_boot_params(void)
 
 	switch (ret) {
 	case 0:
+#ifndef CONFIG_ARM64
+		brom_cpsr = get_cpsr();
+		asm volatile("mrc p15, 0, %0, c12, c0, 0" : "=r" (brom_vbar));
+#endif
 		if (check_back_to_brom_dnl_flag())
 			_back_to_bootrom(BROM_BOOT_ENTER_DNL);
 		/*

base-commit: 1ee9117fd7025b47e53dbed378e7d583bc5710e8
-- 
2.53.1

