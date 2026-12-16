Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC9FA606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 05:11:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=tk7MQA4U;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=pigmoral.tech header.i=@pigmoral.tech header.a=rsa-sha256 header.s=zmail header.b=pxmOSjRP
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7CAA482090;
	Wed, 16 Dec 2026 05:11:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fGgxM4LiAhYJ; Wed, 16 Dec 2026 05:11:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9219082087
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797397865;
	b=Rvq02oqQR7WfpKHqSt1Kw6/ExAt/CnpJtVAjuw4MoYxx34278II9T4xnhibCO8M31lhr
	 0xaUsJohaLgCQhjcbbON3mx2/eCP0GEit7kBiYFgXz9mwbVx/HRnZyC3/8QCUcICZnlM5
	 t8v1hohMJ/9KgQy3mPSflV0zMMTD7NMIaKQf6stEGTcUoxi/E5c3Cb6dVxYB4LRlkOTAJ
	 +3p82x1FhZnZ3qJygnEWcXlBQI+5kRZ3oLme/xsHDRp6xzuDKbQP/wRKv7Pj9DjWYpCrS
	 oW6+/wviONB2jwsohLmrdXdqxgi7EtvVsVoepzb3vyE1SGlW89DLk6pwkDJ/HMnoiRA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797397865;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-ZohoMailClient:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=u/P38g7cVKPWKnvuc8Teo9apb8fUJVYJfqYIveK+/Ag=;
	b=Y2qBgiBjCcojDhD5ILS5Kzmf8ed5G6wJRlybND5HFM6RQQoR9gQtBpVkWjL4no17oeau
	 Nfe5pgbYZzdF9BDAQG/C0UND6CGsFLMrsl1HjtxRlIzDbFSk4rXtH71DFtgUCINFPFI5T
	 fohoD+G2G7EIVxfDqzgA3MznH48U3YXJRNcYQdB8AAlZ94kKHX5Dm0gobSmscJyoJcCR9
	 6AICi5soF8pxiolfcwEdMLKc2hMa4f9+IGsoYOX/y+M1OlrbKW8nJZd533gParLDWiImW
	 h1xESTiGfQAslAChvBASVIOQSAwJoOG7CTN4rf+RVWcskyFIx8QVRwMYmLpoUpWomEw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797397865;
	bh=u/P38g7cVKPWKnvuc8Teo9apb8fUJVYJfqYIveK+/Ag=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=tk7MQA4UHxOgnlHYhhAN/UVKQsKgATnSEjeDFB953bHsRQrjPEhnMTbQXKgWKHlbM
	 YYX/srw3Dt4JbqnpBQB/+LkAaJcIOWka3HQZqoMI7ynp7gCgf6ao2rPnyQItyx2j/t
	 4nHNJIApmCIrdvhfdUcViorQnMYf40KlEstbd4zmo/i2+NjjG5PpS+P+RGHgDMUTUp
	 MGeHWx028nBR+/QdQYyE/lBr2Sd+27nS/AutMy2ZVE82J1WTk+Puh0/DN9lsqgSnSF
	 K3gup/s+FSJSapgOWxeMPtHNmogOqaDYbydIgZOoh8UMQklm0b/kDeFY4tPaktTtbO
	 JEVQRBNhSb0kA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9219082087;
	Wed, 16 Dec 2026 05:11:05 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 7502C105
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 05:11:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 5B5CC40634
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 05:11:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lF3u4yKASPG9 for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 05:11:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 6086140677
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=165.173.180.15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=165.173.180.15;
 helo=sender6-op-o15.zoho.com; envelope-from=junhui.liu@pigmoral.tech;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=none (p=none dis=none) header.from=pigmoral.tech
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key) header.d=pigmoral.tech header.i=@pigmoral.tech
 header.a=rsa-sha256 header.s=zmail header.b=pxmOSjRP
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com
 [165.173.180.15])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 6086140677
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 05:11:01 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=pxmOSjRPD58WgIJn3vs92Y/UUxwGXaXYJQNKKmCuiE/odkBmFzpzHkWyod3/iebpJmrh+Xas6jaAgYTA14eSdgGaSTh7zmUFVj5IvacpWOJ1ApT19O4/nt7M6+2vGKH3tU7nc5L4iKaGxXst2sI07DAPposDfCzb+5/OFkbq1bc=;
 c=relaxed/relaxed; s=zmail; d=pigmoral.tech; v=1;
 bh=u/P38g7cVKPWKnvuc8Teo9apb8fUJVYJfqYIveK+/Ag=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797397837196866.3694242046708;
 Tue, 15 Dec 2026 21:10:37 -0800 (PST)
From: Junhui Liu <junhui.liu@pigmoral.tech>
Date: Wed, 16 Dec 2026 13:09:37 +0800
Subject: [PATCH 4/6] riscv: dts: spacemit: k3: Add USB3 Port A peripheral nodes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-k3-fastboot-v1-4-52556f105a5f@pigmoral.tech>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2418;
 i=junhui.liu@pigmoral.tech; h=from:subject:message-id;
 bh=RhOEieSH4jtIzGHwSxNW1e7L1TpLLxL9bRSjVFpzGso=;
 b=owGbwMvMwCWWvDb1VEXc8j+Mp9WSGLKVZKWzn+6ve7dfamVB5uyXB7o+1D1XPFs2wb/x+rWNv
 z12XmXm7ChlYRDjYpAVU2Th8hf/Z63D8+2IQOt9mDmsTCBDGLg4BWAillyMDL9Pmvnt3bLxc1k+
 i3dNN8fEO0clHP5uVr2T02R22GhCrxTD/1IHiStTl17guHXWhPn6Gvv9y9Pkrfab6XZMfb96Tuz
 yRFYA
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the Port A DWC3 controller and its USB 2.0 PHY to
spacemit-k3-u-boot.dtsi in high-speed peripheral mode with
bootph-pre-ram for SPL and U-Boot proper fastboot.

Because no upstream K3 Port A USB3 PHY binding or driver exists yet,
only the USB 2.0 PHY is described. Even when using only USB 2.0, Port A
gadget enumeration requires the Port A USB3 PHY PU register (0xcad30040)
to be configured. As a result, this only works when booting over USB,
where the BootROM initializes the USB3 PHY beforehand.

Based on the upstream Linux patch [1] from Chunyan. Keep these nodes in
spacemit-k3-u-boot.dtsi temporarily until Port A support lands in the
upstream Linux devicetree.

Link: https://lore.kernel.org/spacemit/20261105103125.2727341-1-chunyan.zhang@linux.spacemit.com/ [1]
Signed-off-by: Junhui Liu <junhui.liu@pigmoral.tech>
---
 arch/riscv/dts/spacemit-k3-u-boot.dtsi | 33 +++++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/arch/riscv/dts/spacemit-k3-u-boot.dtsi b/arch/riscv/dts/spacemit-k3-u-boot.dtsi
index b22f45ba77e..537208d7a36 100644
--- a/arch/riscv/dts/spacemit-k3-u-boot.dtsi
+++ b/arch/riscv/dts/spacemit-k3-u-boot.dtsi
@@ -10,6 +10,39 @@
 #include "spacemit-k3-binman.dtsi"
 
 &{/soc} {
+	usb3a: usb@cad00000 {
+		compatible = "spacemit,k3-dwc3";
+		reg = <0x0 0xcad00000 0x0 0x10000>;
+		clocks = <&syscon_apmu CLK_APMU_USB3_PORTA_BUS>;
+		clock-names = "usbdrd30";
+		interrupts = <118 IRQ_TYPE_LEVEL_HIGH>;
+		interrupt-parent = <&saplic>;
+		phys = <&usb3a_u2phy>;
+		phy-names = "usb2-phy";
+		resets = <&syscon_apmu RESET_APMU_USB3_A_AHB>,
+			 <&syscon_apmu RESET_APMU_USB3_A_VCC>,
+			 <&syscon_apmu RESET_APMU_USB3_A_PHY>;
+		reset-names = "ahb", "vcc", "phy";
+		dr_mode = "peripheral";
+		maximum-speed = "high-speed";
+		phy_type = "utmi";
+		snps,dis-del-phy-power-chg-quirk;
+		snps,dis-tx-ipgap-linecheck-quirk;
+		snps,dis_enblslpm_quirk;
+		snps,dis_u2_susphy_quirk;
+		snps,dis_u3_susphy_quirk;
+		snps,parkmode-disable-ss-quirk;
+		bootph-pre-ram;
+	};
+
+	usb3a_u2phy: phy@cad20000 {
+		compatible = "spacemit,k3-usb2-phy";
+		reg = <0x0 0xcad20000 0x0 0x200>;
+		clocks = <&syscon_apmu CLK_APMU_USB3_PORTA_BUS>;
+		#phy-cells = <0>;
+		bootph-pre-ram;
+	};
+
 	memory-controller@cb000000 {
 		compatible = "spacemit,k3-ddrc";
 		reg = <0x0 0xcb000000 0x0 0x01000000>,

-- 
2.56.1

