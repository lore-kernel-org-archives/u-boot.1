Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DF19606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 05:10:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=FMkW32hi;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=pigmoral.tech header.i=@pigmoral.tech header.a=rsa-sha256 header.s=zmail header.b=m0R97yS0
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 02BDC40ECF;
	Wed, 16 Dec 2026 05:10:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZYILrUQ4pPPS; Wed, 16 Dec 2026 05:10:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9525640EBC
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797397853;
	b=jHIda8jKavu5corDEEfGUy9aMbQCOE+mb1qH9QYWU9vCPIQSowuQGVZGiBiYeRSH3JYM
	 FZ6xTRbCy4uCB1FmXJkpKuAdlXVfMwI4HwhmMWiT1FNZ8ltxWy0r39XMvW+lJpR9Fo3+O
	 RSs9uEGG+bV7vaqjvjIuXn471E5mTTptgf5cEu60qwt3FWK14WQox/en5gRjJvgirQhyC
	 mCAlHmOf2ajkVEf6xwcX9tQbSUlfZucaINos3PZImL7G7e6uLN0AfZMF6XexZQC7+JQMs
	 9Ugzds28pjp7Q3qT0KlkB8SV5MfdQLtMW9Vnc9uo+ccuzTuLlec2UDoLO9EBlQEMFtA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797397853;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-ZohoMailClient:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=+HAKdtDy/myWpJy4d1s3oxF5X8oS9LsW7GPcRocUStg=;
	b=pZOeFjW8EASuoC4WTgm3mtcW8+0onzJb5naj26CfkPLauIe2pAPuq+4VpZjECEBQqwZC
	 m3IrwNKi8btKzl2IUZ1nrfKrKICVi7o/qKD+memHFtUdBI8VPlP5AZZFf60jizr/ev2Yt
	 U2ekZYpXTnZ00JAhk5dZ5Z9XNIL89eNiik2RQbB0UnMIui16rjXhWDVJ/GmjtZh/NMdia
	 zSUmOP1CNxhtSnd/FC5ITIqkIboLIrhnCImNBRx63cB2e3z6QamMUX5ab9SGmMrENpTIN
	 5T1LTGHp3rzVetG2LrU8LRMRKRtvX5d1h3cDuz40p4D+gVA6noSgL+LAOr2MOrhbjuA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=none header.from=pigmoral.tech;
	dkim=pass header.d=pigmoral.tech header.i=@pigmoral.tech header.a=rsa-sha256 header.s=zmail header.b=m0R97yS0;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797397853;
	bh=+HAKdtDy/myWpJy4d1s3oxF5X8oS9LsW7GPcRocUStg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FMkW32hiqhVuWUAooBis+mWjwddP5PgeKS7qBo4iI9b3NgdXfnmkzDxNeVJC7gYJ3
	 WF4bbhrFgCYaGa+qRRXBVU0NK0Fq6TqJkSH4K2YKKl8paj5caFXN3oAtHjLlJIfm7A
	 4LPgs67IawMsY5WDcXTzIUN0eVBk5+Eq2NnjVVjmdu2mjZ49f/HkmoUF2lowHTKnBh
	 +txtJj8tor08+b7V4EzmaJ7JUKELSWhO5XgyYQQsIDq93kR2suVBpDJfIAOYFm+C7w
	 nWWyfO5M0ZbHbmWN2aTcQduI9s7N3r0hT2V4LpR7WyYGVdWtDL9WrMqW6qIwstqB/E
	 N9HOoiu0N/yqg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9525640EBC;
	Wed, 16 Dec 2026 05:10:53 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id E492AD7
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 05:10:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D662340EBC
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 05:10:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KDlBvCemPjAK for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 05:10:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7461640EA5
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=165.173.180.15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=165.173.180.15;
 helo=sender6-op-o15.zoho.com; envelope-from=junhui.liu@pigmoral.tech;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=pigmoral.tech
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=pigmoral.tech header.i=@pigmoral.tech
 header.a=rsa-sha256 header.s=zmail header.b=m0R97yS0
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com
 [165.173.180.15])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7461640EA5
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 05:10:48 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=m0R97yS0IJaN57O/ZinJ7HbWQlQTOadZyC/mWmEldzk5O69vk/fPWOVWmtqN92ubHzWa1sHS9sDLKlc3jVa0wJPu+hdE7FVR3+KeaPhdiDXDa2jO4HbOC71j/VLYK0AgHk1lX8a3rPcO4uKr90UtzkMyOE2UbVr/PhOlUeXeki0=;
 c=relaxed/relaxed; s=zmail; d=pigmoral.tech; v=1;
 bh=+HAKdtDy/myWpJy4d1s3oxF5X8oS9LsW7GPcRocUStg=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797397823644676.8228181957223;
 Tue, 15 Dec 2026 21:10:23 -0800 (PST)
From: Junhui Liu <junhui.liu@pigmoral.tech>
Date: Wed, 16 Dec 2026 13:09:35 +0800
Subject: [PATCH 2/6] riscv: dts: spacemit: k3: spl: Keep cpu@0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-k3-fastboot-v1-2-52556f105a5f@pigmoral.tech>
References: <20261216-k3-fastboot-v1-0-52556f105a5f@pigmoral.tech>
In-Reply-To: <20261216-k3-fastboot-v1-0-52556f105a5f@pigmoral.tech>
To: Yao Zi <me@ziyao.cc>, Mayuresh Chitale <mchitale@ventanamicro.com>, 
 Leo Yu-Chi Liang <ycliang@andestech.com>, u-boot@lists.u-boot-project.org
Cc: Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>, 
 Tom Rini <trini@konsulko.com>, Michal Simek <michal.simek@amd.com>, 
 Nikita Shubin <nikita.shubin@maquefel.me>, 
 Junhui Liu <junhui.liu@pigmoral.tech>, Yixun Lan <dlan@kernel.org>, 
 Guillaume La Roque <glaroque@baylibre.com>, E Shattow <e@freeshell.de>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=717;
 i=junhui.liu@pigmoral.tech; h=from:subject:message-id;
 bh=ZZTvwZCbm5A4bwOrj8Qz627Z8OLHkXjMjsauGQ38m+M=;
 b=owGbwMvMwCWWvDb1VEXc8j+Mp9WSGLKVZEXXbn9ffsp+dur8zb80JrovPlOVG+6+PHLHib0eJ
 1eesDjc0VHKwiDGxSArpsjC5S/+z1qH59sRgdb7MHNYmUCGMHBxCsBE+q0YGV5ydK6edfP2FBaL
 M5vmbZmW4pkuaiPdzxv1OK6wdeEb7+WMDNfef1gb4BUu6144YUKLjuGy0x6pb/KPPLWN+eEhlOv
 +ihEA
X-Developer-Key: i=junhui.liu@pigmoral.tech; a=openpgp;
 fpr=15B30CC69C4BF0CC3C08F85A2A90CDC122DF37BF
X-ZohoMailClient: External
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add bootph-pre-ram to the /cpus and cpu@0 nodes so the SPL device tree
retains the CPU ISA and riscv,cbom-block-size properties required by
riscv_cpu_setup() for Zicbom detection.

Signed-off-by: Junhui Liu <junhui.liu@pigmoral.tech>
---
 arch/riscv/dts/spacemit-k3-u-boot.dtsi | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/riscv/dts/spacemit-k3-u-boot.dtsi b/arch/riscv/dts/spacemit-k3-u-boot.dtsi
index 01194ceb9c7..b22f45ba77e 100644
--- a/arch/riscv/dts/spacemit-k3-u-boot.dtsi
+++ b/arch/riscv/dts/spacemit-k3-u-boot.dtsi
@@ -19,6 +19,14 @@
 	};
 };
 
+&cpus {
+	bootph-pre-ram;
+
+	cpu@0 {
+		bootph-pre-ram;
+	};
+};
+
 &i2c2 {
 	bootph-pre-ram;
 

-- 
2.56.1

