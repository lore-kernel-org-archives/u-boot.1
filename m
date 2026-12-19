Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D30A606A332
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 07:24:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=fA6FrnkT;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BiO2LJIS
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 344844121B;
	Sat, 19 Dec 2026 07:24:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id f2P1BgoSePuX; Sat, 19 Dec 2026 07:24:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DD759411E4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797665084;
	b=MhYPBxkqE81G1PG60tVYLoWIXgIIq3RZJSljXbPHF3soyXZfmQE37+2gs3uh9HXW3nZl
	 orommI7wwpD1cgPF0Q9IFqaMHWu7UakNp74H/0hgp3efiZhtt/eGX0TGuJyXU1FBlq0gC
	 mZf1JtDOYDZDB5kZv12PysovxeDmU5U9k9cngQOL17JmNsPeGlv2/tB/rTOnlcx/0Rdch
	 cRyB1oqWkawQ7YB2mzOQ3p04yFxVu8EI0NfREXD4x7lun/qLW5kiVXgkOvSU8ah8YEnY9
	 cTEMIFRmujrMBy1s7gty3/Tz0Y+jXgNj82EpaKZW7Onf5ThBBn39HKZM04mKcj+HU3g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797665084;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=15ilybU8SnzTJ89QfY7qSCCIo6zSGGofwiY43c+lPLk=;
	b=kzHiXL7Q0l4WcewnXqyqEE7azc99dNJReMznzgn1zbOOAXlFsX8kjsM2RfQ1sBI/NGfu
	 xxM5ObSuihG14F1kh7k6VWDAffYnQR45cyKMU/LfC8g+2FTJPWTvqNwwo4phnObV8gHAx
	 5WnvXx/nkkrFCYmYz7m1DFiitlzXmhUFLY4nzI71thhnN2fHgV+K0XnBKQysvZSWqKUXp
	 YIs6AyMWAgSPfc9RCeCadmhhjKBS73OkckIXmQw87VuV6qACntg0FFtcAryooC7J+BQc+
	 cWQFHgdeqJIlD+HIkw5pGpagA8vz2qn663YaoU/hZxylKUSU6Lx9qYikcpWJyFsysww==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797665084;
	bh=15ilybU8SnzTJ89QfY7qSCCIo6zSGGofwiY43c+lPLk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=fA6FrnkT9v1GL6UktbZaKYujQrhUEoWllz996DLCaeyzYGiQykCyhhDD269wfvhRN
	 wTfot6yB8PiATeSf/F6evtr84l/b+bO+fKgN/Pdn5naxmjg2g2RZcPTbwmIFQee0wC
	 FjIUqJDRggqVA9dgkprqI0LUQev7r2jI63LR4qwo/fjqKXMgs94afUFJ1KgX3aLB1/
	 DsrIBDMduxEI80mVQhABoF3HtfVZfXIJcMtjngBuBMM8mCTTIZbRThg6PJ+V/lOw5W
	 5nid1J7TTusHKilAJweRRWn6ihaEy0+jBmieWGLeYNn/hhhBBjdT96k46X5Jm6Melt
	 p7m7REIneduOg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id DD759411E4;
	Sat, 19 Dec 2026 07:24:43 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id A13496C
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 02:47:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 86F03400EF
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 02:47:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pqTU8OgIRiKZ for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 02:47:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org D0AB240070
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::831"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::831; helo=mail-qt1-x831.google.com;
 envelope-from=pmazzini@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=BiO2LJIS
Received: from mail-qt1-x831.google.com (mail-qt1-x831.google.com
 [IPv6:2607:f8b0:4864:20::831])
 by smtp2.osuosl.org (Postfix) with ESMTPS id D0AB240070
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 02:47:11 +0000 (UTC)
Received: by mail-qt1-x831.google.com with SMTP id
 d75a77b69052e-55eaf398dd6so20084641cf.2
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 18:47:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797648430; x=1798253230;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=15ilybU8SnzTJ89QfY7qSCCIo6zSGGofwiY43c+lPLk=;
 b=BiO2LJISqe+roaa/pYZn5/BT5aN70ib2Wts4+rTtUBH2mXYVCxNQsrRIghxmIZw+qK
 bgkeeHO7xNnkA7cCZRsipe/e+IQ95aNHIWVrI0i4RtQUk6WJ45n4+5J81CBCUrqvQZIz
 JJAvAzq00G77Qt9Njrj7IPBskfeAB/jxJ7XaCGRj1ZmPvUHWpmwCtEYfjzuyK0DX3iZ7
 mmJ+35xvfYqYJjUgpDq04lkvTzCNGcEiygxc5WQZUXmo6MXARbyN9pLeXTIXQ/BKeoQb
 JvTiy0OwmgINnnlopec775r5zbmbcZjwbQzvEMHX1SCwJ/q2FGH57jmsKbURj+UIV7rX
 +4rQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797648430; x=1798253230;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=15ilybU8SnzTJ89QfY7qSCCIo6zSGGofwiY43c+lPLk=;
 b=yW0p34dnujgcJPitQRU5/lwnnPcJvQxmY258tU7q4Ts5R54ZNWRLtnbzahUIXKVZx6
 eZfPjAbrUs+CgLu8iYeKVXLC+frWiysat3d7avXyvtu2r2vJZ2STVbz8+ORioCyu3Pn+
 BIxWq5c7hfGip5MMO/Y2zXSK37JB38UAO8GrsZEMYmCPre9dGjC9IG8RkhbEWaxPc3qY
 2P/yNCvtPLig5OL7LkXJhTR25bzK/CsKiWMUFgWOD8KKj/O1wS4R5/3BJ/oqcYNU63V3
 Wv6ZxJW1V6hYDXKYhE64GSZU2aTUAPs/VaPoHglldLIDh37loXOIvoZZ7wdZpgSmrn80
 WSYA==
X-Forwarded-Encrypted: i=1;
 AL+hErGv7PO6ddpddcO/xsRqcxpKx/ntWQ1yEKAas9wDmSC5yS8Df4nozyjmC2kKSfESCa3kYsZvZfI=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHR9mBjCyRRsQVvHH5Uu4F3Dcq0i3wELnV6+kMNGuPrdz7GzRdP
 5uItLm2WLQactPfUnNxKuxOYSepJQj4ceesmwAiG/sTxRSOy1g8yk40G
X-Gm-Gg: AZFdTZcYiSL28HninAaf7l0aqds8bpfcgYYfI3EuH1gVOsNKsiTSp1Gn79m4dDGlorq
 /q9DRsxbDi0boYhOZJmYY3Gc7BjTYzsAVIAzj5ESkRi/awBr0WVJUnnBqgIeBWeVZzRVEheyvj4
 e4L3E7q/eQDNhGXmJRaZZSyWMMWdcOxNkXbs+F0+a5jUeEalwJzAgzuHelhLAivlX3MK6g54tKa
 EqXLDy4+9iuWcEYWYwByhdEEffSkCL8L45Lb+5+C4azO13o+yEmh9xhxZemyNdK2jvF16rT+s8+
 O+PTB0F/0FXaYiVNQ9Q3xwwCyj5A8S8Rf6f/8/sRAbzSiSko7DHySMXe1cfMIJVBIix4cpS/AeT
 CPiwFzqbN6f2EDDab2Zx6O475WanxjbmpMXoOQzJSKSbmYJ4IOLYZITltRebxwIcuJFQX478TmW
 +Jl/0o40ZQ/11VKz0BWE3FEiSsNCqU+QpgiAWvkYD81KPK0f7RTZTEm0yQ7H1+qn7ZZEgqi1a9W
 9nBgqiwhhGdohXpFfpXeZs27MRWKo/JpIrWITQy3AFINT0jCElMu4762wE82ifEQzCX+rb8DNOY
 7dhO8vUq2tmCFt1IecuDtCDrGhTQQ3Hvi0UsiDZO7P52hRXgeSs4IJlIv6p72kvpvsV30sSqxVA
 b
X-Received: by 2002:a05:622a:614:b0:55c:9b4f:f35f with SMTP id
 d75a77b69052e-5606a6b6465mr8339511cf.49.1797648430402; 
 Fri, 18 Dec 2026 18:47:10 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c091:400::4:7657])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5606a66d768sm4365171cf.20.2026.12.18.18.47.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 18:47:09 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Quentin Schulz <u-boot@0leil.net>
Cc: Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Jonas Karlman <jonas@kwiboo.se>, u-boot@lists.u-boot-project.org
Subject: [PATCH 1/4] rockchip: px30: End the interrupt left active by the
 BootROM
Date: Sat, 19 Dec 2026 02:46:43 +0000
Message-ID: <20261219024646.401591-2-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219024646.401591-1-pmazzini@gmail.com>
References: <20261219024646.401591-1-pmazzini@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 19 Dec 2026 07:24:23 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In MaskROM USB mode, the BootROM jumps to the downloaded code from its
USB interrupt handler without ending the interrupt (usb20_otg, SPI 62).
It stays active in the GIC CPU interface with priority 0, which masks
every later interrupt: Linux hangs at its first sleep, and only the
boot CPU comes up.

End all active interrupts in SPL.

Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
---
 arch/arm/mach-rockchip/px30/px30.c | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/arch/arm/mach-rockchip/px30/px30.c b/arch/arm/mach-rockchip/px30/px30.c
index 5a5c119328f..7e004558c9d 100644
--- a/arch/arm/mach-rockchip/px30/px30.c
+++ b/arch/arm/mach-rockchip/px30/px30.c
@@ -12,6 +12,7 @@
 #include <misc.h>
 #include <spl.h>
 #include <asm/armv8/mmu.h>
+#include <asm/gic.h>
 #include <asm/arch-rockchip/bootrom.h>
 #include <asm/arch-rockchip/grf_px30.h>
 #include <asm/arch-rockchip/hardware.h>
@@ -243,6 +244,27 @@ enum {
 	GPIO0C0_PMU_DEBUG3,
 };
 
+/*
+ * After a download in MaskROM USB mode, the BootROM jumps to the
+ * downloaded code from its USB interrupt handler without ending the
+ * interrupt. It stays active in the GIC and masks every interrupt.
+ */
+static void __maybe_unused px30_gic_end_active(void)
+{
+	void __iomem *gicd = (void __iomem *)GICD_BASE;
+	void __iomem *gicc = (void __iomem *)GICC_BASE;
+	u32 lines = (readl(gicd + GICD_TYPER) & 0x1f) + 1;
+	u32 i, active;
+
+	for (i = 0; i < lines; i++) {
+		active = readl(gicd + GICD_ISACTIVERn + 4 * i);
+		while (active) {
+			writel(i * 32 + __ffs(active), gicc + GICC_EOIR);
+			active &= active - 1;
+		}
+	}
+}
+
 int arch_cpu_init(void)
 {
 	static struct px30_grf * const grf = (void *)GRF_BASE;
@@ -251,6 +273,8 @@ int arch_cpu_init(void)
 
 #ifdef CONFIG_XPL_BUILD
 	/* We do some SoC one time setting here. */
+	px30_gic_end_active();
+
 	/* Disable the ddr secure region setting to make it non-secure */
 	writel(0x0, DDR_FW_BASE + FW_DDR_CON);
 
-- 
2.53.1

