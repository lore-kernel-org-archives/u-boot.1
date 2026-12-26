Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A34B3606A31F
	for <u-boot@archiver.kernel.org>; Sat, 26 Dec 2026 19:05:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ERP6qvHt;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f4RtR7Vi
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1CE6860619;
	Sat, 26 Dec 2026 19:05:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id m95G7SktBuBB; Sat, 26 Dec 2026 19:05:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 59BAA60600
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798311910;
	b=ca+fZ/nYPgwBimLkjSYP68RlTO0t2FD2hG6Egc3A8ziQM/RybS2YYOcc3AAUy49bxANQ
	 obrC2gA75LVQrs9QmEDUzoTghPxtsUVekzKuGMqeoijZxhybj7t1X9dcfjNB11HK3dbzH
	 6xdhXeiovFn0De4StadSkv2EJkB8BnfjxIOWymKfqKhrCHVfy/rxlO/Hci0ReRULM5jKQ
	 nQlsakDdDE9mRdElF/4U9Zwhr7Ib4l2JhsTsCL4p203DeTOewbQDtVmZMxnF8Rp9iAsl9
	 1JPuGw2h/+mUkT8k4a74A9Y1JzcUsL97rUKz9U8ymbMaDP/JMgoOFOK666fc4gL4k9w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798311910;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Virus-Scanned:X-Virus-Status:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=6izyhnBFaZcCbTuXfVfvCiOuDsqd0F+ZCPS+R78/57g=;
	b=kvLshPfq+Mg5quRCV75aYalpPNgkTJmd/ZPY1lzc7BSvg/QhxEUQOc9MixbZWVydaWvx
	 ze7/ByUOyrxgkTjCSqn6AL0brmvSU0VguNTnZ0C523NsC83/whs+FsC9rqseQZ05hbPOn
	 FK8e2OQmxDdzUWQbpYrf+pNV5ARXoLli29FR5qAkpyG1WbyWWI2iV0VcF+7rkWUviABHU
	 Hdw+yWB3lriuv73vJrZcMGuU/Ocoj7XF2D5gVaVAjGI/fHUW+0TooNgqxDKsRhSD0sCrT
	 WoP1hsWlsDFq9pPAWGS1HyEbqb0WOeDFL08Cgrf4rpgR0oJCQV0DWJnUbPJEblt0mgg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	spf=fail smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f4RtR7Vi;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798311910;
	bh=6izyhnBFaZcCbTuXfVfvCiOuDsqd0F+ZCPS+R78/57g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ERP6qvHtmOwAWRZWMmc3JyMCO74l9GKBX/kEBTzJrE4LK83Aq+qnPaxZAcqFzOI6I
	 I1UZe7YXtkp4rM9ZHbqnE6mEgW0mZbg4kD+QdxYqvqTdo3dOKsGj7+rN3X8brY+A/j
	 k+LrgklJfgOeP90+Xbzr2iO25pcAore77TQU+87ITXZABpx0/n1W7BgUozB7i7TUjT
	 CC8ywn/+B+hnI1REzhMKhPB+TJE4TdzQOQgm9xULmop+ewASOiQbWElEj2vkTlFr8j
	 7COK+HdT7ZU4hBmzNGIppy7Ywm3z3Pq3LLQ45xjlmSWfxoi8Dn/7AB/swpLvUIN/pv
	 QzBAeKDNlIQEg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 59BAA60600;
	Sat, 26 Dec 2026 19:05:10 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 6FE0743
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 19:05:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 620C86060C
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 19:05:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ar5t8IDqQuWZ for <u-boot@lists.u-boot-project.org>;
 Sat, 26 Dec 2026 19:05:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 24CBE605F7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=85.214.62.61
X-Comment: SPF check N/A for local connections - client-ip=85.214.62.61;
 helo=phobos.denx.de; envelope-from=prasanth.padarthi10@gmail.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; spf=fail smtp.mailfrom=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=f4RtR7Vi
Received: from phobos.denx.de (phobos.denx.de [85.214.62.61])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 24CBE605F7
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 19:05:06 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id 20D5C847E7; Sat, 26 Dec 2026 20:05:05 +0100 (CET)
Received: from mail-dl1-x1230.google.com (mail-dl1-x1230.google.com
 [IPv6:2607:f8b0:4864:20::1230])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id 8A4A8847E6
 for <u-boot@lists.denx.de>; Sat, 26 Dec 2026 20:04:57 +0100 (CET)
Authentication-Results: phobos.denx.de;
 dmarc=fail (p=none dis=none) header.from=gmail.com
Authentication-Results: phobos.denx.de;
 spf=pass smtp.mailfrom=prasanth.padarthi10@gmail.com
Received: by mail-dl1-x1230.google.com with SMTP id
 a92af1059eb24-1b6202bd026so1292922c88.0
 for <u-boot@lists.denx.de>; Sat, 26 Dec 2026 11:04:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798311896; x=1798916696; darn=lists.denx.de;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6izyhnBFaZcCbTuXfVfvCiOuDsqd0F+ZCPS+R78/57g=;
 b=f4RtR7VikYkCiIPqAVaH9Gf6RNlhsXRymijGPSNoHPtWZ79aPZ7zr214q2n40MFDI4
 1zeGndZImwdXHMFuuD0WQvI+fEnsZg0jnbMcttrJOmnaiTNZwCbt2AJhvK57dwraeUpz
 AVr8cLAIo3TQg4L929vn5OCUsic6bRxQ725Hzs8jWH3Fv8LAENVN+MgPZXELVQjqpmxZ
 ARyAU6jePVIIMpF+d8397EegW2vHCa71UQU7pLUWVOZTLZ6co+GLskCOBmQPNQK45e3X
 nkNtEaIrD4FAZoUBRWviIW9CFDMSP8v1ym9ILaFCo1GY4jxIk0QidW/IDpkILevxnp0x
 TVkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798311896; x=1798916696;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=6izyhnBFaZcCbTuXfVfvCiOuDsqd0F+ZCPS+R78/57g=;
 b=F4k113y6zXGbBImSfK84BFzXXb3KV8gM0ZWreAv57wY2Ct1uBH3SHpW2YV12Lk2p7L
 VgyyxAo0FHTzIv/Ni1tK3I1eRt2pZ9R2dMSduH1oUqoM2HTORHHvUoo/bwqi9FKDvFgR
 /VZ9xR1xynCo1AORRRero0lBSlDA+HemeoA2Y/gj+9mhtEeanEDvuBcHZzd5KNK2vO7b
 JjYkEcpto6dXkFjHzSt0CSRz0NvTQq7dC1SvERQF6eC7aawRjfmr1P1tmHHQJQDh1GgW
 eUlkkOd0JfUGLp/bjfGHaLvYfr8ebrsfwD/vU6cVWiawG2SU0sjiCadM8MP0Q5FI/gMv
 iO0g==
X-Gm-Message-State: AB4q+uGemLOyDpeG9GTfYBCn2abusikiWGdWj2pLyW9Xj9SZEe4E0ri2
 sXDpQ7+d2/5ROJSmMIGcdm3ihh81QHnge0+vQw3BeBssfwmke/ww2MfLF232hA==
X-Gm-Gg: AZFdTZflDkybsG0Rw2gVMwaMEOsMupbN5UlT9A6BJkRquj1X+lt0EHGs0SlwniOd0LM
 sSiFF/2CwQLEmHNC2bmte2OzRomv2WROVoSfQSgSaoNSeBR78HUjPzbcGYJHfDOxqd2ZAXsu2QA
 I3VTnGLztpuRGPzz8eXQPEJewD1UdDRnUgYK78UhAFPIfWFRAZeXhmAznWFKXrVAhpdOCetQ+DN
 kaOnBvgMQ00UJYz4E65ETsTd4jEDVaxP5aEG4d4QExAPAQ69UnQ7oq7uaG8MWvnJA6vCf0oaoiO
 ldK7MoZzqtjLrAx/fgUq20EP0xfD8TKClFfVXzIveOthakCapcWOmxPWm2gjRJ1zuDQoM/zgcqa
 /pcfR4YzEVF1tGxQSUPDwKxOoawuxeBCPVBvobO+Tan+bPY/EmFqSWfu/XNcxdjpGFih/cDpLmv
 wFffiflYlMXtgDLuyXINpsDcOfNRIDaVdiwAP+D1FVD9AP+s7ZsUhpZgu/kYJ9uG1qrIviDg/du
 nsV38qsChKt3scS8bxET+nBGNOrz/CYS/MWmuEWbrO0TwgK5jKmhWY4TqpOCZzrzOTbog3q1jsq
 3JYIy7KqsGVhigzlt2xHxPmEn29WRCEIlME90FwToEjiDds6d3rTmfvzah2uWwyO5A==
X-Received: by 2002:a05:701a:cb8a:10b0:13c:f65c:d5b5 with SMTP id
 a92af1059eb24-1c8b5463043mr15485450c88.3.1798311895635; 
 Sat, 26 Dec 2026 11:04:55 -0800 (PST)
Received: from debian.prasanth ([103.177.82.98])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c160189a4csm67367006c88.13.2026.12.26.11.04.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 11:04:55 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: u-boot@lists.denx.de
Cc: trini@konsulko.com, ilias.apalodimas@linaro.org, ryan_chen@aspeedtech.com,
 chiawei_wang@aspeedtech.com, BMC-SW@aspeedtech.com, joel@jms.id.au,
 Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
Subject: [PATCH 3/4] ast2600: spl: release the secondary CPU into OP-TEE
Date: Sun, 27 Dec 2026 00:33:19 +0530
Message-ID: <20261226190320.179319-4-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261226190320.179319-1-prasanth.padarthi10@gmail.com>
References: <20261226190320.179319-1-prasanth.padarthi10@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Virus-Scanned: clamav-milter 0.103.8 at phobos.denx.de
X-Virus-Status: Clean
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_FAIL,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With CONFIG_SPL_OPTEE_IMAGE the primary CPU hands off to OP-TEE, but the
mailbox code that releases the secondary CPU still jumps straight to the
entry published by the next stage, so the secondary CPU never passes
through OP-TEE.

Jump to the OP-TEE entry instead and pass the published entry in lr.
Add ASPEED_AST2600_OPTEE_TZDRAM_BASE for the entry address. The mailbox
code is copied to SRAM and runs from there, so the address is built from
immediates instead of a literal pool.

Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
 arch/arm/mach-aspeed/ast2600/Kconfig         |  8 ++++++++
 arch/arm/mach-aspeed/ast2600/lowlevel_init.S | 15 +++++++++++++++
 2 files changed, 23 insertions(+)

diff --git a/arch/arm/mach-aspeed/ast2600/Kconfig b/arch/arm/mach-aspeed/ast2600/Kconfig
index f3a53387a16..c622c977429 100644
--- a/arch/arm/mach-aspeed/ast2600/Kconfig
+++ b/arch/arm/mach-aspeed/ast2600/Kconfig
@@ -12,6 +12,14 @@ config TARGET_EVB_AST2600
 	  4 Serial ports, 4 USB ports, VGA port, PCIe, SD card slot,
 	  20 pin JTAG, pinouts for 14 I2Cs, 3 SPIs and eSPI, 8 PWMs.
 
+config ASPEED_AST2600_OPTEE_TZDRAM_BASE
+	hex "Base address of the OP-TEE TrustZone DRAM"
+	depends on SPL_OPTEE_IMAGE
+	help
+	  Physical base address of the DRAM reserved for OP-TEE. It is the
+	  OP-TEE entry point that the secondary CPU is released to. It must
+	  match the load and entry addresses of the OP-TEE image in the FIT.
+
 source "board/aspeed/evb_ast2600/Kconfig"
 
 endif
diff --git a/arch/arm/mach-aspeed/ast2600/lowlevel_init.S b/arch/arm/mach-aspeed/ast2600/lowlevel_init.S
index 8a9952b1a65..5ce7eeaeda6 100644
--- a/arch/arm/mach-aspeed/ast2600/lowlevel_init.S
+++ b/arch/arm/mach-aspeed/ast2600/lowlevel_init.S
@@ -225,7 +225,22 @@ poll_mailbox_smp_go:
 	bne	poll_mailbox_smp_go
 
 	/* SMP GO signal confirmed, release cpuN */
+#ifdef CONFIG_SPL_OPTEE_IMAGE
+#if !CONFIG_ASPEED_AST2600_OPTEE_TZDRAM_BASE
+#error "CONFIG_ASPEED_AST2600_OPTEE_TZDRAM_BASE must be set"
+#endif
+	/*
+	 * Enter OP-TEE with the entry published in the mailbox in lr. The
+	 * address is built from immediates since the code is relocated.
+	 */
+	dmb	sy
+	ldr	lr, [r1]
+	movw	r3, #(CONFIG_ASPEED_AST2600_OPTEE_TZDRAM_BASE & 0xffff)
+	movt	r3, #(CONFIG_ASPEED_AST2600_OPTEE_TZDRAM_BASE >> 16)
+	bx	r3
+#else
 	ldr	pc, [r1]
+#endif
 
 mailbox_insn_end:
 	/* should never reach */
-- 
2.47.3

