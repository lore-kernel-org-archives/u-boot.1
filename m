Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEF60606A31D
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 14:23:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=O/CoAJOG;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eRQYfKNg
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8EF7282070;
	Thu, 10 Dec 2026 14:23:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zuszcuXS8PYf; Thu, 10 Dec 2026 14:23:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6249D82066
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796912629;
	b=L7E+EWJQq7KfnHHY70+oAOyMflq/kE24zjctMHOEQbu9zU3SGUVhrm2pBOJxm6QVTjI6
	 zHyqjnx9mZXHG2DEpLdA1PnIRAtM4T+Zt6ZhrWRKkm0WNXTfuWTTclWzCcJxz7dCUoHCy
	 xuyE8SxfOnO1/Ju1KRC+AoNV7gYGKy98cr3zBqYOTctFRqxI5siPrr3VADz1nWMnjQp9V
	 7Jm41Sfp1Sm+zYCe8QNnRyR7MEzWKbJK8ZLVph8c29PFCpRN9rak1HJJTzli67TLI1WG6
	 H0Z9cGH6slPYJ9ZmpbQk4tcIwvFUX0crs1TQQs51OJUGC5yN78acyNilsvHQnkJ+3ug==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796912629;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=q0m2AdDvoByP0iPx4/GyYmUwgETpknGL21sXPwavzI8=;
	b=elkhQaqTJJmo8RVa+W8RBtuIUN87yYM/1L160MiwOzDLUPYicFJ+NjZXmTzSb3ZLwwy9
	 raLJzVcj83S1cziL5fR2D4aDf/maZAL3W5sfdr5mw5IKp1MKVhMxTeoLROb3HMh8+Jyd+
	 1X40esvrXkIzr1FVc3lsQ7IwTzy084oGAA9v8imIKA6ETJoGhZt4RgNVzkvBRtI1Psm+z
	 Ky+gRbnt/v3JuRsk/oimMOvqYCEVkCly+q7OD4YEJrH7ZBiOiVK5c/O17Y8ta/uLUvZeG
	 1sbpQlY9A20FECqCcNJ0shXwXHVbRFkKeSLDMJYWbosFi/yyr70F7fBCWT25myxSRsw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796912629;
	bh=q0m2AdDvoByP0iPx4/GyYmUwgETpknGL21sXPwavzI8=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=O/CoAJOGPgjk3z6Ke2Z5zhb3O7rrWF3JiIs5irkN5BZFK8+QMRq9V9TPRyP8tjmbg
	 RGxiXMnuRvgHvaYi4lG0fwoAFytEJzAiRjyWNOLjtDRVGaeH0xuvFjCYXXhGlFWUsY
	 hqbI+5lXqKLdSp5jBvHmpL1ibiDKjujNW20ON4VsOAzH7z6WynvsdxAXn9YDaUDyiS
	 CxqvJI/TLHTTty186qWpjr4PZV1Xfw9z6qqk7Jw9f0JvNaa0tsxAUtZGMyNQrThj1f
	 ERfRk/m4iF580q76iS0sI0R1j33eOFq7BUo4cPvVHe/Dqf2MgDzdV0A426hCXciMEh
	 a71QpAeJrQ1ug==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6249D82066;
	Thu, 10 Dec 2026 14:23:49 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id D4C0A47A
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 02:16:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B8F7A400F3
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 02:16:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9TZjThepORiN for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 02:16:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org CF1D1400B4
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42b; helo=mail-wr1-x42b.google.com;
 envelope-from=pmazzini@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=eRQYfKNg
Received: from mail-wr1-x42b.google.com (mail-wr1-x42b.google.com
 [IPv6:2a00:1450:4864:20::42b])
 by smtp2.osuosl.org (Postfix) with ESMTPS id CF1D1400B4
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 02:16:35 +0000 (UTC)
Received: by mail-wr1-x42b.google.com with SMTP id
 ffacd0b85a97d-4cf418d85bbso1062384f8f.2
 for <u-boot@lists.u-boot-project.org>; Wed, 09 Dec 2026 18:16:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796868993; x=1797473793;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=q0m2AdDvoByP0iPx4/GyYmUwgETpknGL21sXPwavzI8=;
 b=eRQYfKNgtJdIzKl3uMnnaOH8lvV17+7wB74hYytZDFHdUaERZ4Jn6YEWTsMrRKRX48
 ivRonYq+CF1ytFr6wTwhxkHIGYvoCRDk6TE3xiAm9XbDn54xlCadxT0CG5sYv9gxIo2R
 nH9VwLnEwwGATPCoQpz5jlwYAJ2DvqqzXhqJhuo5LGmJ8QNIGex67HAvUNgBZe5eJ2cb
 1empSdNAWxf9HaIDBQ6JtW8aBu8EVnfOYer+GlyNBVMWhNfC1Gbqbg8GZTC304sfy5Sv
 dlwqWr17C2ZRXC+Ay/tsTHvDirDTu4N0nzbu8oNJUgN7gfY5EBS+yMJ5QsE6JRNBQcgY
 qBJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796868993; x=1797473793;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=q0m2AdDvoByP0iPx4/GyYmUwgETpknGL21sXPwavzI8=;
 b=AtDriGqm1jjg5EwHcwVdfZ2mp2urBWC0VIJzygKL1SkjtKjZBLXilXM8sc9qN0iaoK
 qnKzx5OyjI3JpMcpMAHeTiKI9AW6wA4uE0BoFssKe46CmWkOtzMXV7iPCzYqvq/SEVQI
 eAjLCNUQmS98b3CP8gGwmOO0rd8oamhyMruTWXFmhgvkfeax6sgVzFtd5gVQjLEL/zl6
 TAjkXtnRAtPsNLCPljEOJXcOEewDx7qzMGfjepm07nILsf7ohOs75WnC7YKUqatJ+fiR
 QL79vG6JGPDK7/rGqKUNVLVINqqrXTSihVzQC0d0Tr9ISCIqxB6PEeSExJzRhxtgMFcC
 IWHw==
X-Forwarded-Encrypted: i=1;
 AL+hErFDQdEmcmEub9zoKbhoEFwZ+amT7WPJ+Jd7W07ddII840Ip2pEOrMk7PhqvG1ytR8Lw/xThLBs=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFHkQHm6YIUvyWhh/IAJZFoEYqH4NGFxl8uhkOsGTytXXlqNEQh
 0DD10qj9i/Ehu37dp8uGIk9TQx4tNm9nPMholS85+CBKvzUHyQzWwEJD
X-Gm-Gg: AZFdTZeh/1dGtjiyDcQeVDZBvhEFk8YzbCuFJIFOdnYXYBsgneMkwMMul143eH1PqRL
 ThFVHF4AF/QGID1kcl1e8lPLw7P6lRIfZVQiY+A/qgbF991lpbju5uv5V6cvuIAXC1WrNH4hYRl
 K0lDLCZ9Y66lIqyfvu2XDUPJgMBOGDRb8aMmLbSSNdWwL+b5p3o76mtrUKQPwhIKPWJWercVsqK
 NrIGfQAVbHHkRjzSbd/+vRDmVujMYlqLReJXwWCgSI43hP44zLz40zHw5YMRpIvvZLc8MM4k36p
 0LQLpcAkDym4R8j+pKlgiiFJIKnx2uBl3ehNg9IaeBOcbiXKsvMpac0RlObcYvJDnSu2p+pbh67
 z8m/d3YuCXFXvFAz+++z78HUH4wIyvWWOT72JVLAsLMvy/qZeRwV9Ttk89EVs0L2prPrQJan7o1
 f9xlKPYpl6OyPEcWo26Dw6I90FiU5germNEKZTuHjEsYDQA9Xc9/uC0QLQ1SCBlb0ogvwxOMXaH
 zJzwWJFR1hGGTZTZjqvTaZkZqhQGTJg/CfqZ9HkEeMqGqVwHghJe62a9lWgqOq5Vp73DAota4z9
 xQBtxtKFJVNl9KDb+P+2/IBGUReMUSZf3FI4E0RqVyPN9QxH1q/vlA==
X-Received: by 2002:a05:6000:188c:b0:48d:fd4d:7fbe with SMTP id
 ffacd0b85a97d-4e18aa3341dmr2771554f8f.2.1796868993650; 
 Wed, 09 Dec 2026 18:16:33 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c092:400::5:7cd8])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e0298ad849sm9724308f8f.49.2026.12.09.18.16.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 18:16:32 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Peng Fan <peng.fan@nxp.com>,
	Jaehoon Chung <jh80.chung@samsung.com>
Cc: Tanmay Kathpalia <tanmay.kathpalia@altera.com>,
 Quentin Schulz <u-boot@0leil.net>, Tom Rini <trini@konsulko.com>,
 u-boot@lists.u-boot-project.org, Pablo Mazzini <pmazzini@gmail.com>
Subject: [PATCH] mmc: dw_mmc: Use the FIFO without an internal DMA controller
Date: Thu, 10 Dec 2026 02:14:08 +0000
Message-ID: <20261210021408.325844-1-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Thu, 10 Dec 2026 14:23:45 +0000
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

The controller has an internal DMA controller (IDMAC) only when
HCON[17:16] is 0. Other configurations, such as the RK3128 one with
an external DMA interface, never complete IDMAC transfers.

Fall back to FIFO mode when there is no IDMAC, as Linux does.

Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
---
 drivers/mmc/dw_mmc.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/mmc/dw_mmc.c b/drivers/mmc/dw_mmc.c
index c2424d7875c..63d62346ed1 100644
--- a/drivers/mmc/dw_mmc.c
+++ b/drivers/mmc/dw_mmc.c
@@ -683,6 +683,10 @@ static void dwmci_init_dma(struct dwmci_host *host)
 {
 	int addr_config;
 
+	/* HCON[17:16] is 0 only when the internal DMA controller is present */
+	if ((dwmci_readl(host, DWMCI_HCON) >> 16) & 0x3)
+		host->fifo_mode = true;
+
 	if (host->fifo_mode)
 		return;
 

base-commit: d61c3cd83d7d2d9dc036f7a9554bfec8be62219a
-- 
2.53.1

