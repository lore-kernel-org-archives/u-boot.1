Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B58E606A31A
	for <u-boot@archiver.kernel.org>; Sun, 20 Dec 2026 10:46:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=WKik1jiQ;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=LdH3ElWg
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 76B9D60648;
	Sun, 20 Dec 2026 10:46:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MW63rpKYkj9C; Sun, 20 Dec 2026 10:46:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9B6146063A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797763613;
	b=cVpPrdAjQj4yF9hZf/yf0gH+vZC2LPX8LWt/vgg3uNXUyWXSv2eFpnyXyVLJVzxy88tE
	 vVOKYQnscDHWU1duliS8I9bJZlnQ56P4sqlElKSSx7bNOXSoqQOixdTY4hP0dfGTR9Wsm
	 e1zYdf/wgjmgSzVhQm3b7i6lEf3T8V8+8Ac1AFny+MVXjQOqQkNMslzRy0rwvscJxYACI
	 jLLqrrB0ianDmzpsh992KWtos9c6vBND+4pspk7ctqn+Q1I85sFrj0a1vaLhHSY1olbvy
	 0kwOrJu95t3mrdLn0YJeNV5/VdU/rtwyhRg/eF+cTyERETYMWaN9hXb9tbvhdRKTZ0A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797763613;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=F02DcoqZfXMUmStHPNYuCm0NA7Fl6ZjwIwRdpBekQsA=;
	b=Tnw3TUKtGU7XadxeKRPicCS71ol/sqZ9IiaaYvzC8YZnwjz4ccWPeuTXFK/U+OGECo6p
	 VSRP6IY96tRnNLzJniDWyzuDHNqIAYolI3DUVkYUlTRhNhD5bX/1qhW6UsUG2eUIXpwfv
	 xneLU4Pk96ZvNv5OhFckXj2L1AcWYBu6l0BtXmdZKNmqf9LJU16/OgYDpjimQ5W56hDXs
	 HOKA6KbmlZpeZi6Uoz932h5uTCB2DG1ivUsd/6l7r1FR3jFQ1rFKzOxQkOljod9x+2GcY
	 apqFUTpOFD8srhbIB+xw9RYBfEMoYauDM67QK8afgn4rp7KFy23GbTDlIdbDLyxEFRg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797763613;
	bh=F02DcoqZfXMUmStHPNYuCm0NA7Fl6ZjwIwRdpBekQsA=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=WKik1jiQN3p17tfIz5k5UPjmzb3vPk1D23rp9CKKJ9Apy/LSPxuQcy6zKCYaVCEEm
	 0dfxWMCm2U1xl6P6stBKF/1oxntgciSCnEPEr9mlGIvoZsFBcbOdWnfUOGqQUIY93p
	 R5VbjKF4OdA326nLaW4bidEU881gDxPU7PcGuuPa6GbY2yUuHjmq7JecfO0y8uaxYS
	 dDjJYXEQdzHQiv9WFy3bHLbePafuiGH/1c1O4NvwWtNgsflZ5a+M8aytkh3dqGiCUb
	 HEVEUglyKTYRSI1Deg7EkHdsyx0DV4z7Yb/X7siYvuQ9QGIL4+lmrS4ZRasUE2uDFq
	 uN32nQsLnOygA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9B6146063A;
	Sun, 20 Dec 2026 10:46:53 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 09D2B30A
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 10:46:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E3B8380D56
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 10:46:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kMaZbfbAocsX for <u-boot@lists.u-boot-project.org>;
 Sun, 20 Dec 2026 10:46:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3760180D45
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::52e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::52e; helo=mail-pg1-x52e.google.com;
 envelope-from=william@wkennington.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=wkennington.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=wkennington.com header.i=@wkennington.com
 header.a=rsa-sha256 header.s=google header.b=LdH3ElWg
Received: from mail-pg1-x52e.google.com (mail-pg1-x52e.google.com
 [IPv6:2607:f8b0:4864:20::52e])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 3760180D45
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 10:46:50 +0000 (UTC)
Received: by mail-pg1-x52e.google.com with SMTP id
 41be03b00d2f7-ce146f2b8f9so1578009a12.2
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 02:46:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=wkennington.com; s=google; t=1797763610; x=1798368410;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=F02DcoqZfXMUmStHPNYuCm0NA7Fl6ZjwIwRdpBekQsA=;
 b=LdH3ElWgeFToU1QpFhmNJDJ2AsIOrd8g80zYDQ7fe+6vS9/Hluu0xzztlaGV6TxpSi
 7Q94pQ51A+RHPiivqFRA8kGFjv1oumaBSNxZ4m2x713vlW/UXw3CPmhmKzI3EGc6exLP
 bMOI0NmK00YnEJu7ZBig22xUQ13rYhXpfhntGgUUwjVbiEbbe9X6J7U+2YqVkHBAF8+y
 HGhp3F4K/HyWlkL5xa1cdB/8UetUvojn+vuClEnmSdSppFNSePPCDrCFVxaaRLuc83D+
 CtZKdDrZa2pC+UmrAzDJTZaRhHgtUhWaghyuxtlqy2eFAxBHnoU96CH1BFiqrey+4oZB
 JtjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797763610; x=1798368410;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=F02DcoqZfXMUmStHPNYuCm0NA7Fl6ZjwIwRdpBekQsA=;
 b=PVVdJuOT/JMycUJyr60u6fLOR+B5iVMn5DxYTBaGkKE8/803PCpmCxev9y7Wvk4b6Z
 bv37ognNkeyClbAA8VPyXuekzP6fisCKxn8OTeKQ0ZFGmve92oIPUQEdpztISIE4/bbP
 v7h2GgtI4JAQoPq8IG1OXbAHoKpJp98TQcckxHSzEMg7updLe3/t6f/R5uK/OnZExAR/
 dgjQVUZP+//yrGDOLoZKjSf880/+GT7jbfqm5PPbDoPV2oGnO7x29IqxYtPE7ecAwVmI
 U69MKiTMBi+SVkTEFcxQUcjxtmpl18cArcePhj1MiTHoFT4V2GDatJ9d2U0Y/dUdcbfL
 NI9g==
X-Forwarded-Encrypted: i=1;
 AL+hErFnkQ8ZC8hXfo+me0IMcq/XxCjdFr1Pj7BNT6TXigYM/+TDGI7T1tthUaH0i/Axi4bn4crs3B8=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEpbDr03drBULzJ3ZuBB+ZwUoVXmfRo3/nBzB8sTjSPwDOXZCqg
 c08bwdhZzZsajWiyMOwzpAC0rJx4sbO5jRVYLcC2mn2f4TaUhm5giQACxv26WlJwEjU=
X-Gm-Gg: AZFdTZdmp1/LOV0kvNpu2WbaiJqnu1TpSvQvar0yoNvd8RHVnlQZ1Wc1wXH5Lhg/ing
 BNW+jdWdq8jnD9XZi5ZvS/EK2/dmqECAfk4cTpOt4vV3nlSkPXK33pZTRhGqiO5tfghd3KOHrAd
 jUfDcEPN12x3F/4eyOYwOIgRxivrXXCvwWZfGWhZ1c27YHM70Ymkb+yH3XQ9PXmvznb60bt8QJ+
 EXHtuMMThIxTzLlvSN5uxRgEo755A9pYu3bSsb8+YOz7Z6YwuxnSntKn6foue//pU4KiqQZxMJQ
 w1/cKTj0d/9+HideHXEXobdzm5TzMPC71jH6Whpghe+gjO5bDKGdTI8EZolwBOE9WyWCPxvENin
 v/B5+vulbxdq2APE1dZodwSPjzDq8reg8oNFwxFO2roMHk1LKC8RU2wvx0jYtzTL6CfCjsSRD5/
 QhJjamfeaJq2InY19vX7iCnZt83d9rWc78xLJNM0Cvrm+/C5Ej9b15SAh6si/2RFJWncMSR/07I
 dQvrtoMgqdRVj+wOfieaqXQn8pNtDJbd2EUCVFMyBow8kProB/eFYaM3ggxEfNnPPSIcsc2zeVc
 9L3++A0cDVLO/pvcLim5S+XGSQvN6m4kiDmJVeHTbvxYSkMzLKTHWHQ9HtcR6Dkbat0fTfgvxzs
 YoUkR8wxO6zOE9a8WkbCzWYRHNqwXjob0ZJ0=
X-Received: by 2002:a05:6a00:a25c:b0:8e0:6d07:f113 with SMTP id
 d2e1a72fcca58-8f24610fc52mr3065137b3a.56.1797763610028; 
 Sun, 20 Dec 2026 02:46:50 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com.
 [34.82.163.115]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24626bad5sm2897981b3a.33.2026.12.20.02.46.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 02:46:49 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
Cc: Jim Liu <JJLIU0@nuvoton.com>, Tomer Maimon <tmaimon77@gmail.com>,
 Bart Van Assche <bvanassche@acm.org>, u-boot@lists.u-boot-project.org
Subject: [PATCH] arm: npcm7xx: enable Cortex-A9 errata 794072 and 845369
Date: Sun, 20 Dec 2026 10:46:49 +0000
Message-ID: <20261220104649.884128-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Select ARM_ERRATA_794072 and ARM_ERRATA_845369 for ARCH_NPCM7xx so
cpu_init_cp15 sets bits 4 and 22 in the Cortex-A9 CP15 diagnostic
control register (c15, c0, 1) on CPU 0 before enabling caches and the
MMU:

- Erratum 794072 (bit 4, all Cortex-A9 revisions): prevent a tight DMB
  loop from starving broadcast CP15 maintenance operations on another
  core.
- Erratum 845369 (bit 22, all Cortex-A9 revisions): disable transitions
  into streaming (read-allocate) mode that can corrupt or lose writes
  under SMP cache-line migration.

Match i.MX6 (which also uses Cortex-A9 and selects both options) so
NPCM7xx Cortex-A9 r4p1 CPUs boot with both workarounds enabled on
CPU 0. Adapted from Bart Van Assche's patch for the Nuvoton downstream
tree.

Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 arch/arm/mach-npcm/Kconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm/mach-npcm/Kconfig b/arch/arm/mach-npcm/Kconfig
index 24bd2ad423f..66da4a2659c 100644
--- a/arch/arm/mach-npcm/Kconfig
+++ b/arch/arm/mach-npcm/Kconfig
@@ -15,6 +15,8 @@ config ARCH_NPCM7xx
 	select CPU_V7A
 	select OF_CONTROL
 	select DM
+	select ARM_ERRATA_794072
+	select ARM_ERRATA_845369
 	help
 	  General support for NPCM7xx BMC (Poleg).
 	  Nuvoton NPCM7xx BMC is based on the Cortex A9.
-- 
2.98.0.rc2.307.g244b56dba8-goog

