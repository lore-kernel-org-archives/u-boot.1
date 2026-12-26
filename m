Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 930F3606A31A
	for <u-boot@archiver.kernel.org>; Sat, 26 Dec 2026 10:35:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=z6f90pI7;
	dkim=pass (1024-bit key, unprotected) header.d=pigmoral.tech header.i=@pigmoral.tech header.a=rsa-sha256 header.s=zmail header.b=Luzq5D4I
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5C9E040656;
	Sat, 26 Dec 2026 10:35:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VSfYWVNEEtHN; Sat, 26 Dec 2026 10:35:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 9FB5B405C8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798281306;
	b=oMuybVHPWexckvU3l1OdYPxHR6pAKLTpZILXw3Vn7uCxwLJHQKmNNWfYSgMo0eTHxR81
	 xzle4U8TFLqWGQgrHpxXXzv+onl+u1xy6mG7rw1dcf+kAyIEOdFFMGNofLZNKQiqaiOIP
	 pgALZliW6XHqaJdt0PBDAr1N7fke8c4MYBLmWiw+enh2jlzhbciSTNDUgD3zDnFpKsw4d
	 47mtgIRE/5JuuceHtdEx17APEnr23P5HF9qQ7obn0xGco5aL08+AJ/sKDpkaJl8F58jiS
	 VQ6DVhxnpB1hrIm+o56QgZS93kPYcLfpoDHLZxWKVpHMHL0qaWzVpsPJu+3ONepavxQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798281306;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-ZohoMailClient:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=dhj+UfF0RutBFJ7vWDX4zeE+2dMiK+2hY4M5FsCRIXo=;
	b=gDhYFC9uqz8kALmtfHS65nRxt46U7IODd8auQXIqE1ZBIbmsE0iym0i50S9n1JwbzXJq
	 qgNxOQ88Em6yO4um/x69Ze/PimGe1cvU2ZciYCN75PiH6X8rwkhSRrE9knABTcJL134s6
	 XQrKNfq4o5sF/ksbPzHne2KnAEnbEpcTGgKfFFlq1kPEQ78uMdO4J0r1kGe0GxeAkgRDD
	 0iKPPiSoConadb6elwAZnq+vZuLIAKQ0tvElIVIwm2CNkHItxGYE1/O0ug5SIZEm6zkJ/
	 /6ZlsjVhC0zL4N9cUcx9V4nFDAJ1XB/WPQT23/TbZXrb1o3NBxNAlI7P4wFbAluLhAA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798281306;
	bh=dhj+UfF0RutBFJ7vWDX4zeE+2dMiK+2hY4M5FsCRIXo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=z6f90pI7vtf54unZN4F5oUPzkOltsId6SDCLsiWmqiq0RgPqYzitNrMtSWDHTV5an
	 ic5Tf2aQm0tIk4iuf9SMravrLIHXwPiFOHLGhMDNZgt3U3wov1GvVV+z0g9ipbWjCp
	 Hyq7IFY7Mozai57VJzMm4yh9OlUGComrIHhE81R6nAs/JIN4/EIGf28mjumUxXGmGi
	 R/kSudFsW+C125xdhRbqpmkykzBWGyJQvtRqeKbkHhlG7DAA5xKI9XvIDEldy39w2h
	 ceT4+sgZWaZ8lNGwvxsbNlX75RywWICXcpnPAIP16z5vIJ3U7QhsqUBVJ/xEYVG18s
	 jleaCaW495gkQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9FB5B405C8;
	Sat, 26 Dec 2026 10:35:06 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 3CDB76C
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 10:35:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 22F2D60606
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 10:35:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MVMNClq1vgBJ for <u-boot@lists.u-boot-project.org>;
 Sat, 26 Dec 2026 10:35:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org B079B60608
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=165.173.180.15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=165.173.180.15;
 helo=sender6-op-o15.zoho.com; envelope-from=junhui.liu@pigmoral.tech;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=pigmoral.tech
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=pigmoral.tech header.i=@pigmoral.tech
 header.a=rsa-sha256 header.s=zmail header.b=Luzq5D4I
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com
 [165.173.180.15])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B079B60608
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 10:35:01 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=Luzq5D4IIZ5EAirADchs/SGlnJkmqztS/kTeQJ/xSjt+FogVhh3T+MP9p3UWJ7BGcjXSF/Rr0rHSNqcm3h1WYzuGXwabje2kpevPRsLwjL00NLwl61+SjybsFSQLS8vAoELEtXZDDU5iUWrUw68kf/RMq9+RQ9h2CfLTHOzncw4=;
 c=relaxed/relaxed; s=zmail; d=pigmoral.tech; v=1;
 bh=dhj+UfF0RutBFJ7vWDX4zeE+2dMiK+2hY4M5FsCRIXo=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798281268361152.0460541476407;
 Sat, 26 Dec 2026 02:34:28 -0800 (PST)
From: Junhui Liu <junhui.liu@pigmoral.tech>
Date: Sat, 26 Dec 2026 18:33:14 +0800
Subject: [PATCH v2 1/7] riscv: cpu: Fix Zicbom/Zicboz detection in SPL
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261226-k3-fastboot-v2-1-9e0ea0249e6a@pigmoral.tech>
References: <20261226-k3-fastboot-v2-0-9e0ea0249e6a@pigmoral.tech>
In-Reply-To: <20261226-k3-fastboot-v2-0-9e0ea0249e6a@pigmoral.tech>
To: Yao Zi <me@ziyao.cc>, Mayuresh Chitale <mchitale@ventanamicro.com>, 
 Leo Yu-Chi Liang <ycliang@andestech.com>, u-boot@lists.u-boot-project.org
Cc: Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>, 
 Tom Rini <trini@konsulko.com>, Michal Simek <michal.simek@amd.com>, 
 Nikita Shubin <nikita.shubin@maquefel.me>, 
 Junhui Liu <junhui.liu@pigmoral.tech>, Yixun Lan <dlan@kernel.org>, 
 Guillaume La Roque <glaroque@baylibre.com>, E Shattow <e@freeshell.de>, 
 Chunyan Zhang <chunyan.zhang@linux.spacemit.com>
X-Mailer: b4 0.16.0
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

riscv_ext_zicbom_validate() and riscv_ext_zicboz_validate() check
CONFIG_IS_ENABLED(RISCV_ISA_ZICBOM), which always evaluates to false in
SPL because no SPL_RISCV_ISA_ZICBOM option exists. Consequently, SPL
skips reading riscv,cbom-block-size and riscv,cboz-block-size from the
device tree, preventing Zicbom cache maintenance.

Use IS_ENABLED(CONFIG_RISCV_ISA_ZICBOM) instead, without introducing a
separate SPL_RISCV_ISA_ZICBOM option.

Fixes: ab15e20ea9c7 ("riscv: Enhance extension probing")
Reviewed-by: Yixun Lan <dlan@kernel.org>
Reviewed-by: Yao Zi <me@ziyao.cc>
Signed-off-by: Junhui Liu <junhui.liu@pigmoral.tech>
---
 arch/riscv/cpu/cpu.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/riscv/cpu/cpu.c b/arch/riscv/cpu/cpu.c
index a65e6951384..59a63aae159 100644
--- a/arch/riscv/cpu/cpu.c
+++ b/arch/riscv/cpu/cpu.c
@@ -76,7 +76,7 @@ static int riscv_ext_zicbom_validate(const struct riscv_isa_ext_data *data,
 {
 	struct udevice *dev;
 
-	if (!CONFIG_IS_ENABLED(RISCV_ISA_ZICBOM) || riscv_cbom_block_size)
+	if (!IS_ENABLED(CONFIG_RISCV_ISA_ZICBOM) || riscv_cbom_block_size)
 		return 0;
 
 	uclass_first_device(UCLASS_CPU, &dev);
@@ -106,7 +106,7 @@ static int riscv_ext_zicboz_validate(const struct riscv_isa_ext_data *data,
 {
 	struct udevice *dev;
 
-	if (!CONFIG_IS_ENABLED(RISCV_ISA_ZICBOM) || riscv_cboz_block_size)
+	if (!IS_ENABLED(CONFIG_RISCV_ISA_ZICBOM) || riscv_cboz_block_size)
 		return 0;
 
 	uclass_first_device(UCLASS_CPU, &dev);

-- 
2.56.1

