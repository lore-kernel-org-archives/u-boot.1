Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77EE5606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 09:44:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=QmXbG027;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Z7qWkUL1
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 537D54121F;
	Sat, 19 Dec 2026 09:44:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id N9hac6CvhAP2; Sat, 19 Dec 2026 09:44:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8CAFA41217
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797673446;
	b=gA/YQgrWg2xY4eHPOgUggOvc+7b/zyK1byKZpgP+KE1UgIkkR5ob0gIpM2rUG8sX8owY
	 X1BOXQICZWKIY668hE0O+mfpTTyDtCH5duPiYPzlTsrBeGALMNnQyScE1rVBWRd0h53HR
	 nQz2KK1swEZXg/em9gRnRfCFM+a1+1a7dGftgQ2tKkB9QP959sOu3Q3Qw0qI76KD4g3SU
	 4U79MIxLkLE8ppBr8XppSakvbgQIV88owvo/x9CpwF/pQ33fcuK2ySJiOZKkN0vIY/mGr
	 11IKyEszKoW/W1iKYrnbDOeDbqI/Hi1vApEUa891wri/iA5yPiNoDZSt+ugR3mR9/WA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797673446;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=950tZnrtQKQRQpRsOwU9+ci6IOF08gbr5SUrjNdvXYk=;
	b=siuviHV4HaeCOl4HakiRgVJcVlQswkeuF4wpJH/xreBgksW/pWYEOJ2ksc/CoANdA+E1
	 uyxBnSecUmnMvl8VDLfJvdXyd0ANEjssrf18uvMZMA2OG2Y350WF9B2uRLQrWnNiit+lY
	 x6WlinYgxOYcLYg5TfpgByxc7trKw843NTsRNpg1eQ6BE/XlroOgGtOvVuYpGY7cQhQja
	 OroVggudU1hhMxTZLInlLzhKwEbE/EUEnIgOYNFztbIMIVS04qHyuyuiPxNZVN0i5Kht1
	 Msq/LOuiUq1MZ4iddEfxtSd0fgMDIw4Z3dQTECzYq7X2AoE473Uuxbxjd/JRAUb7BkQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797673446;
	bh=950tZnrtQKQRQpRsOwU9+ci6IOF08gbr5SUrjNdvXYk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=QmXbG027BeGvYHAjv6Wfrbq1bQtKS6IkNRQCAmuWKKlH2GpSA3Ewc1fjZMNyIUgjI
	 L23SKqgJQVmWKLdqBTzIDs2e4jiYMMcwGSciOtLvufPg2GI8VUmtMG7lfTcl64u1vJ
	 vAGxqY7L1BZ1n2YPJ3Bp+zEAVb8Tqpmz10vp3uNbGlxvJpx0gmidF+RArFfgjb5SUt
	 kyfwttbeZw/9w5QtWEExzpsKgZaPy1LRFCwsZFYkaAA9gHEF7mg5tKtUZcMc6AEqNc
	 XtboLK3QyPSD+Fa21CNGq/dO95tIk3Lb2yMTSSgh9Ffdr1LCUedFbmYUFHX3laer2Z
	 jCZlhWZpZ+gyQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8CAFA41217;
	Sat, 19 Dec 2026 09:44:06 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id C58131A6
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:44:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B722640063
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:44:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id w3LO1n522LUu for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 09:44:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org CAE1840087
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::429"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::429; helo=mail-wr1-x429.google.com;
 envelope-from=ilias.apalodimas@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=Z7qWkUL1
Received: from mail-wr1-x429.google.com (mail-wr1-x429.google.com
 [IPv6:2a00:1450:4864:20::429])
 by smtp2.osuosl.org (Postfix) with ESMTPS id CAE1840087
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:44:04 +0000 (UTC)
Received: by mail-wr1-x429.google.com with SMTP id
 ffacd0b85a97d-4ec860521d9so2140424f8f.3
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 01:44:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797673443; x=1798278243;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=950tZnrtQKQRQpRsOwU9+ci6IOF08gbr5SUrjNdvXYk=;
 b=Z7qWkUL1ipsTd5Tbz2O7ElXBfNNJy82QYqvXE5uSS2XQPps8IeelCE8ZOP9ZpqZR31
 /AWl5PxbD19Ul6f97mstqcX2NHUwd0/M7afh61vIsmKGiots5DCKKRkieeHrlUo6Wf1Q
 7sEBMTzMw17W7ntb485dZQBL5+cHgy0rKgYMaFbFLScUs0pQISPV9d7HBNZ0Jp1PDWqA
 /i8+/gIo6sFPR31gQw5QlDpVdAK72eAbXVTP/xG1x+ovGyKj7nPcOJ6sgDWPh7Mp9vVY
 770lFTWsn0g5c1nHkCtcGL4kuFXTVuBO0OxgSg5WwrapiNILKgaP7ePZElMTrMbJ6/5G
 U1zQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797673443; x=1798278243;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=950tZnrtQKQRQpRsOwU9+ci6IOF08gbr5SUrjNdvXYk=;
 b=uR5nE6b5myjAXzR8WHOIIGMDDjZZ6g1mH712WHb6Cen4ItxD8qXU9T5AFPEE0QI6Pn
 A+lwDu4cQ0TlVRrJX9Q+4+2GMD2OHj0aLhFsoABVbLsjfXMFMt2OrkZoj2GdSGlclitf
 L6VwGl+oHSXcoFNO8IVBXg4ORHRfNKEaIubqKZqrQF1cxYpzATqhOhZHkUIooaJEP6/O
 sIBOTtn/LXC4lmpAn8r9lF2cIys0knBUH7/5xymsA7vych6eNHO8Qq0ID5zdKZWIgc41
 Qjjojf9jtxehJZzA7vmquC1bm1qL9VCgHvFgoer6+bjJuMXUFDsAE8aDeX5V9am+db63
 7MqQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGagx6EDyuogPiFCOktuqBz8/j2YkiJU1XR7xEkeGr5J/zctmDU6Djtt21bv8J13hvRCZP8rZk=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHadgi+Cj0yIGmfhZm/ejtU2SvNNH8TGrgZrQ8Z5WQQiP7CNr0W
 5Hn3LVC0fLbMiW3KT04Mf3zLU99uwO4A0+0mVEU/DMv6gspFpz1dg0wmEZ/wdgldmm4sZzJk/Dl
 5XnyOIVo=
X-Gm-Gg: AZFdTZe3jNViz7wlt1cps5G11/mC1e4bNvNMAH5xFlh8mQXRUCR4qLtw1GNtzfWcdbc
 6JEQ9I5zKcGX9qGL3hIXG8cw5uX/+OdU+3+tR92Bq1Pk85LdhBTAZAZtDbCquzEuWvhf7R7auNs
 tOLgc/3blZRel9xOXOCHnMUxD4IdMD9+I1FiqqRvrNjqTtN4lO06stDyOGNtl8lezA489pqS4KV
 kueuAHoEn59aLU8piqM8PP/7sO4NkvSJXMqKYn82ft4DbpZRFEZl6/V2deYU11kdHkZTLVQL+am
 g3t69+/09Uk/l1z7aoIH6ZcnjgXn0vjtqsSnRNO40XbY5mvNTi4BAABH2YJ3Xv63fYIqLJZA48G
 Li+he2xItLPn/UXsfavfEpl1sy6a6yeU0hf8RE6KyxIfTVclF17TVi9XlUhAtKELtf5SkXBnYKd
 eunjyoQPVP30Yi//84AOxvrYU87+bY80P//rEhvoezFCND8MmYywbEAuKaFadG0FPT0u2d5qWXO
 BlhW/TkVDEmPDucaH67njKMHrnPewrrVbG7HpXQOP3htMJNl35phal8IuUEyIs1m1oBIwVj/ZTg
 5eYxld4BfHmRhWm9W0nP4dLzLW7qnYj6/4fcZYhtX3XH7agHCm7owDkSdEnqrZug3oL4919c1aR
 sYwKh5fWWni2U5afNq1oYkyHL279tFAExPxpHDOEpuwI2D621bZahI6LIn6gjpLEjFW9G4uz2pH
 3fS2a15Naue1Z9KmoOSR1RlSOk3Q7uIMSiv3HLhgN11Y4nWnEgH/FxrVvgeb05ZZg1sYgBvwibv
 kpxK2L3NTQ6afQmqHlnc50B+1ik5/MwMtMQqm0cpjIAa9nvoqDnJm/3WDuXwWOj3RM0yszMv9Xm
 vU561lICf2NDR+UswCWyqWW8CLSLGke9WOkxOBpE7EbFmD8FS4Icumh+wnCBFzJpDvSgn3SErdf
 6mXNCUqfvGT2lyXKwH1QVS/abZ0fnkNHhFhLfI8FzuSgm1UY10uWfySG9dUdD9qmrshCMsD4aTG
 5UZqAyGuH/1A==
X-Received: by 2002:a05:600c:3b0e:b0:4bc:549a:d69 with SMTP id
 5b1f17b1804b1-4bdb2540813mr18160695e9.8.1797673442843; 
 Sat, 19 Dec 2026 01:44:02 -0800 (PST)
Received: from hades ([94.131.143.12]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee1419c5dsm3107283f8f.26.2026.12.19.01.44.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 01:44:02 -0800 (PST)
From: Ilias Apalodimas <ilias.apalodimas@linaro.org>
To: trini@konsulko.com,
	heinrich.schuchardt@canonical.com
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org
Subject: [PATCH 19/22] efi_loader: Move the RISC-V SBI implementation of
 ResetSystem()
Date: Sat, 19 Dec 2026 11:41:04 +0200
Message-ID: <20261219094219.1582403-20-ilias.apalodimas@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219094219.1582403-1-ilias.apalodimas@linaro.org>
References: <20261219094219.1582403-1-ilias.apalodimas@linaro.org>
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

Continue moving runtime services to their own self contained .o.

Move efi_reset_system() for the SBI system reset extension from
lib/efi_driver to lib/efi_loader/runtime.

Signed-off-by: Ilias Apalodimas <ilias.apalodimas@linaro.org>
---
 lib/efi_driver/Makefile                                  | 1 -
 lib/efi_loader/runtime/Makefile                          | 1 +
 lib/{efi_driver => efi_loader/runtime}/efi_reset_riscv.c | 8 ++++----
 3 files changed, 5 insertions(+), 5 deletions(-)
 rename lib/{efi_driver => efi_loader/runtime}/efi_reset_riscv.c (79%)

diff --git a/lib/efi_driver/Makefile b/lib/efi_driver/Makefile
index 0da20fe91d36..f2b6c05cc240 100644
--- a/lib/efi_driver/Makefile
+++ b/lib/efi_driver/Makefile
@@ -9,4 +9,3 @@ obj-y += efi_uclass.o
 ifeq ($(CONFIG_PARTITIONS),y)
 obj-y += efi_block_device.o
 endif
-obj-$(CONFIG_SYSRESET_SBI) += efi_reset_riscv.o
diff --git a/lib/efi_loader/runtime/Makefile b/lib/efi_loader/runtime/Makefile
index 2551d5d10ed8..7c7395233f7b 100644
--- a/lib/efi_loader/runtime/Makefile
+++ b/lib/efi_loader/runtime/Makefile
@@ -24,6 +24,7 @@ ifeq ($(CONFIG_FSL_LAYERSCAPE)_$(CONFIG_PSCI_RESET),y_)
 rt-y += efi_reset_layerscape.o fsl-layerscape-reset_cpu.o
 endif
 rt-$(CONFIG_SYSRESET_X86) += efi_reset_x86.o
+rt-$(CONFIG_SYSRESET_SBI) += efi_reset_riscv.o
 
 # Sources U-Boot proper builds as well, built a second time for the runtime
 rt-y += lib-crc32.o
diff --git a/lib/efi_driver/efi_reset_riscv.c b/lib/efi_loader/runtime/efi_reset_riscv.c
similarity index 79%
rename from lib/efi_driver/efi_reset_riscv.c
rename to lib/efi_loader/runtime/efi_reset_riscv.c
index 89b23522e95b..d5ed17177327 100644
--- a/lib/efi_driver/efi_reset_riscv.c
+++ b/lib/efi_loader/runtime/efi_reset_riscv.c
@@ -3,10 +3,10 @@
 #include <efi_loader.h>
 #include <asm/sbi.h>
 
-void __efi_runtime EFIAPI efi_reset_system(enum efi_reset_type reset_type,
-					   efi_status_t reset_status,
-					   unsigned long data_size,
-					   void *reset_data)
+void EFIAPI efi_reset_system(enum efi_reset_type reset_type,
+			     efi_status_t reset_status,
+			     unsigned long data_size,
+			     void *reset_data)
 {
 	register unsigned long eid asm("a7") = SBI_EXT_SRST;
 	register unsigned long fid asm("a6") = SBI_EXT_SRST_RESET;
-- 
2.53.0

