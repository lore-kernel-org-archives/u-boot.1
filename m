Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 850C8606A31A
	for <u-boot@archiver.kernel.org>; Sun, 20 Dec 2026 10:46:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=hI7D2Cqq;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=jJQ5V3Vg
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4C5BA406A5;
	Sun, 20 Dec 2026 10:46:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id o4lG8XYeR_BT; Sun, 20 Dec 2026 10:46:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 89E53406AC
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797763617;
	b=QN3hT0rKSC+guvai9bvbXIEV3h39myA3qf85Spm0QQMdOU7G71kzo3c0EkQXHlGp9lfA
	 fzd/11AmMMthpSj9vTw8GTXi+I7yj7LIEWJGQPQqMTwomny9iOV60uKnHJWCZCySudFNZ
	 SF+b2Tq5POdUeCRxJP4ZLwbLL6yi7mBHMOXgvxXAl35urIfDE8B+4uLzh1w9vABER6JD3
	 OrEvJ2QjShDhccv7LTY8ngSQhv5Z4nVvTnc+b+KZOTwBa40ZFkAI7IL0os2ErujxYiTHF
	 gv3fZcPPcRgMdz01M8K76XehRYb33fd9lWHJco3tAp6DdkyGvSvs6FUPsAos0qY9Kfw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797763617;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=MHkb4nHZ6okJ07vZZ3EJrYC6WL3OtKXJnfIQDU85rv8=;
	b=l9tJN7tPmHn5a/+GrzzhXkaf9QpO0KbqlwZeNZnzzjlGQdNx0+LeATPomfwiy8ngKVPE
	 aTMF6JmfxP3mmZme1PHLVrYSObkZ3VYJtcuuKYCaVS7caX8onoEadEjUxr9vko0HowQA1
	 bDemYAME7rFznySteqmFswqltQJIWJIzOjHn8hUUsuEgGFh5qCjffL4dBb/Uh3UAl0Iaa
	 poJEuMU6NA49YkiXWOBvlOyLJk+M+nR9l3IrP4Uv1U3P2PJeTeCmLYQUpf7vDlCojKztV
	 SlQqOrnccz+8l/xJRjzi4GWBKxlX4asZfrFJKlV0yB/lNgOLg5GC+RfkHqf/4SYHErw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=jJQ5V3Vg;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797763617;
	bh=MHkb4nHZ6okJ07vZZ3EJrYC6WL3OtKXJnfIQDU85rv8=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=hI7D2CqqmiHYjJNvo0EBABzKeIdGRvYDo3Qib7VM0Dxr7myhxpqURJ9j8OnW3//mI
	 T6IC6oim5ZZ9BiIbG57LyMQUti3ydOYeanlJN/76Zfgz15oc/WoEl8JrZ+oDNafY3D
	 FK9WpkoisG3FoEVopd0lM9kkxWDKdvk2uXG057Z6QUciAelbqk1/oWVEBsnHsZlWCU
	 oy9ZbJ9vASNS6qvlNznzoPSZYTjk93aIK832e8d92kixDmdIrWq5hykmRn8jlV9F4x
	 Wmfacu4A2hwDzfXV13wk2+ppFdfHt2OfP1FROVcfNr1S4vkpXlIQ3Qjk7dD+yJmChV
	 34oHeuxs4YJdg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 89E53406AC;
	Sun, 20 Dec 2026 10:46:57 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id A5F962A8
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 10:46:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A28EC406AC
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 10:46:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4Z8JjDPEGLqM for <u-boot@lists.u-boot-project.org>;
 Sun, 20 Dec 2026 10:46:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DCA9F406A5
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::102e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::102e; helo=mail-pj1-x102e.google.com;
 envelope-from=william@wkennington.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=wkennington.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=wkennington.com header.i=@wkennington.com
 header.a=rsa-sha256 header.s=google header.b=jJQ5V3Vg
Received: from mail-pj1-x102e.google.com (mail-pj1-x102e.google.com
 [IPv6:2607:f8b0:4864:20::102e])
 by smtp4.osuosl.org (Postfix) with ESMTPS id DCA9F406A5
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 10:46:51 +0000 (UTC)
Received: by mail-pj1-x102e.google.com with SMTP id
 98e67ed59e1d1-3b501791bb5so1510703a91.1
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 02:46:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=wkennington.com; s=google; t=1797763611; x=1798368411;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=MHkb4nHZ6okJ07vZZ3EJrYC6WL3OtKXJnfIQDU85rv8=;
 b=jJQ5V3VgaMOKYmL4jQ+ZEthzIYqDoNIs3A5Ghd9TKxA8/LwO397FR20XH5KQru3avZ
 K0daXH7KdwiFWOgL7UYOCi07TIttRd+gFG4/eeND8U7iIWGa9Qp7nTHu3CQgOoxHI9R1
 RX1IuX33+Gge+Eicsd4TrIYRkzwDWKNvdTA0L6i7xF+MHRnLzUPeqtlpjGpjJbLWy/PE
 x04rwSm/60oa9VRziBVL8mn6/BO6v4m3x4l7qgWp26Z3jzD46new+wk46HIyzMpjPPld
 c53azcCCHAAyTbc1LK6HScXS11htvrsKMTVWXW0OpHKIt5P8E7P0cPk1ECeGqhw4jIZr
 qBAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797763611; x=1798368411;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=MHkb4nHZ6okJ07vZZ3EJrYC6WL3OtKXJnfIQDU85rv8=;
 b=Y8pml+s03O7a2JjHIeLJKqB2gofRVnVbDpMmPSmp7eF5FK5TB/08RMnjYkcrAxSWmp
 U5X7xusk45+O3ObuAd6oQqyGF/V7Ne9MT9cXIpebT+PQ2dQ1NS8aBNmZUOqHMIfOzmOK
 geKQ2d8kHIsqkphWrpczUG8B78DdQXbq767HetHR6GXCzaZYxGLjMuedyNlrDfVR8VPa
 MJUV8f6ChPie+GAOUHOD6BfWinxHsJmgI/WkpFvrdyKGo70LIohN8O4tKSZ7K6hene0V
 vsntsNl31Dpj4zrOjVPnTgoREVn3wI7MufgXQ0hV8ujnP9JQJZR2J9adjTglyMNUCN7J
 gpWQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFEsHb8GHxw8carDyb40nLbMpSM1kB+nJmz6esr27ryE6xlWgdf5kA4n+B3IaMi9E9XxVefaaE=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFyQRDL/bXiIbTIP/fVRQsf7rsEza0LQS8VS+YyLLWbmRRleGVQ
 7E87aOhWEWKjj5ZUUjNKyyR1+eNPcTmz3SALhMr9rY6S1yxo9vLi3z3/K2ZCcNBehJs=
X-Gm-Gg: AZFdTZcQ71y45Hdj1P8J9WxC70cgL5aLTixWmbpJ8hJL/Kn0xtcG2fhBDsaaCvgZehp
 kEIgI009HFuJcE1GV9Z6prQ0NbZuwkN0CKalOybRdgD8YNOiY5m4K3lESFtfHO5ODp5FQqbAhvb
 Qi/A+2xtBkTgu3Zt71GLNZOdvSn+3+jfsvwB+8+04m36vHrS2p7qsdfjLSRUjYYoQh8GHwse6kg
 CBdKadmTh3OPcVm+5QkWHe1+NtvPkgRNin+uUA12ZqgGk7BcqyaGqe2lGVTQoxx+esH2O9IV7v2
 L1LdQIr3pADTfg8vaUcWIuxfJCTe9VAjCLPNCTmID0Qo+mfBd2DsWAvdh5QPtng7Q2IgbWZsos7
 Ea10VCLT9iTmMxG6UERwMEB5Yu8353OxXznah59kxKi7dqpZPqHBAkcT8vVyHiYG6t4LbQViEGg
 eXT/M2Z55GngS0z7r7EFozX5URyNI/1f5PN9vLEdjuun/+nW4MEPUvCWSWZnBbeI9g2UQ967cqP
 M5LWv/Pc+Jvc5SEuctoYwsUw4rcXuNJrAndM4SSj0+2VS26QDVIYdyzsxeucFckTBv83ZFWzL3/
 5xXbj0w5F4f4w7d9fTKY8rrO88sg2oKcfyryn+EhbCaAXs0NupuIIbmiSddlqGIS1DIPN2m0wZ5
 Wz6kC5xcuBU1Wd1Isxtqr4+7mMNI8n88ikUrnJeJmTAY5Lqcn6VgoMzJL
X-Received: by 2002:a17:90b:55c8:b0:3b1:4018:bfdd with SMTP id
 98e67ed59e1d1-3b9b3891a17mr2508699a91.7.1797763610944; 
 Sun, 20 Dec 2026 02:46:50 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com.
 [34.82.163.115]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b98db38120sm6492402a91.3.2026.12.20.02.46.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 02:46:50 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Stefan Roese <stefan.roese@mailbox.org>,
	Tom Rini <trini@konsulko.com>
Cc: Stanley Chu <yschu@nuvoton.com>, Jim Liu <JJLIU0@nuvoton.com>,
 Tomer Maimon <tmaimon77@gmail.com>, u-boot@lists.u-boot-project.org
Subject: [PATCH] watchdog: npcm: restore WTCLK/WTIS timeout selection on
 NPCM7xx
Date: Sun, 20 Dec 2026 10:46:50 +0000
Message-ID: <20261220104650.884260-1-william@wkennington.com>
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

Commit f74beb8dcf32 ("watchdog: npcm: Support more timeout value")
replaced the discrete WTCLK/WTIS timeout table with a formula writing
WTCR bits [23:16] (the NPCM8xx prescale field) alongside WTCLK=2,
WTIS=0 (0x800).

NPCM7xx does not implement WTCR bits [23:16], so those upper bits are
ignored and any requested timeout under 343552 ms (including U-Boot's
default 60 s timeout) silently collapses to 1.34 s. With
CONFIG_WATCHDOG_AUTOSTART enabled on poleg_evb, this causes spurious
watchdog resets during normal boot and SPI flash reads.

Match nuvoton,npcm845-wdt and nuvoton,npcm750-wdt separately so
NPCM8xx keeps the prescale calculation while NPCM7xx uses the
WTCLK/WTIS interval table.

Fixes: f74beb8dcf32 ("watchdog: npcm: Support more timeout value")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/watchdog/npcm_wdt.c | 22 ++++++++++++++++++++--
 1 file changed, 20 insertions(+), 2 deletions(-)

diff --git a/drivers/watchdog/npcm_wdt.c b/drivers/watchdog/npcm_wdt.c
index 7becc646fda..acc74d47813 100644
--- a/drivers/watchdog/npcm_wdt.c
+++ b/drivers/watchdog/npcm_wdt.c
@@ -27,10 +27,27 @@ struct npcm_wdt_priv {
 static int npcm_wdt_start(struct udevice *dev, u64 timeout_ms, ulong flags)
 {
 	struct npcm_wdt_priv *priv = dev_get_priv(dev);
+	bool has_prescale = dev_get_driver_data(dev);
 	u32 val;
 
-	if (timeout_ms < 343552)
+	if (has_prescale && timeout_ms < 343552)
 		val = ((timeout_ms / 1342) << 16) + 0x800;
+	else if (timeout_ms < 2000)
+		val = 0x800;
+	else if (timeout_ms < 3000)
+		val = 0x420;
+	else if (timeout_ms < 6000)
+		val = 0x810;
+	else if (timeout_ms < 11000)
+		val = 0x430;
+	else if (timeout_ms < 22000)
+		val = 0x820;
+	else if (timeout_ms < 44000)
+		val = 0xc00;
+	else if (timeout_ms < 87000)
+		val = 0x830;
+	else if (timeout_ms < 173000)
+		val = 0xc10;
 	else if (timeout_ms < 688000)
 		val = 0xc20;
 	else
@@ -90,7 +107,8 @@ static const struct wdt_ops npcm_wdt_ops = {
 };
 
 static const struct udevice_id npcm_wdt_ids[] = {
-	{ .compatible = "nuvoton,npcm750-wdt" },
+	{ .compatible = "nuvoton,npcm845-wdt", .data = 1 },
+	{ .compatible = "nuvoton,npcm750-wdt", .data = 0 },
 	{ }
 };
 
-- 
2.98.0.rc2.307.g244b56dba8-goog

