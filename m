Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80BCF606A31F
	for <u-boot@archiver.kernel.org>; Sat, 26 Dec 2026 10:35:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=K4aT+hLL;
	dkim=pass (1024-bit key) header.d=pigmoral.tech header.i=@pigmoral.tech header.a=rsa-sha256 header.s=zmail header.b=FDR0t8qP
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5E93480D35;
	Sat, 26 Dec 2026 10:35:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id THP4lNujrizY; Sat, 26 Dec 2026 10:35:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org DDE1680BE9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798281341;
	b=GuLTk3M4tOReZ7bkzSAGvocid93mQ92kanXBFa3RYTTVNLJRAPnfl3KfbTMW3M2hfIQ+
	 GRk2nGqkqmv3QbDQBjEbhn6uS1NrOHkrPGPbebPY4bIFkfy0yso0WraBvx4wnHeXQcTHH
	 kYTtoi69JdAXJ500+wqGCUSVtzSIf/IqBonWyBYEdsG/XS7pxz0St+SGc9zWlBZIEeURF
	 N7heRGjZUBZfIZRpopOE5xq8patNHakVnYmj801NRXoyeLcvFdimX2PZfv1D1t7hazQ4y
	 WIGJDdi2WlE8XzXwRNvlwieYu2fjFiT2fdf+dDiT3zYGkEioMJzxltCOYXF0tuXqRqg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798281341;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-ZohoMailClient:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Z0humMZTSb8HdW1G8BJQTKr/QA98rbudapNjj4WqXk8=;
	b=P0b8s4clF7I0zPLwMaJfFg2NY9Uy0n+0XGk266L9ji/o9pyL32l1EXRUOt8nhnXoEFeU
	 jUmSiUdzLW0bd+HM+CCByhTyBsYoui/6mvw8UyBrSObHPr6KEXCTq8YfwGP9CZcpwzYcn
	 JqkGBfdnhK1Pb2voIpz/vGxmIC0KNxuGORAu4x4s60+X3x6FYzT7vkYAahzeudKURBVtC
	 dQf/ruyN1wxW4cBcAKPRqUlsUank0AznJXbOEafTS4mnzrfcjQqpscKy/HxbtEv4Ltf2O
	 R/WPJZIMv+UZT87XMu+s4pwt1BfJtd55IpbsNZQBYN+QCTvK2TXjYFPeFc1XSA6sqgg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798281341;
	bh=Z0humMZTSb8HdW1G8BJQTKr/QA98rbudapNjj4WqXk8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=K4aT+hLLD/xPspIJEolG4v1J5iyC/98p72ZNj80SIwztjTwDpk3mJ0vs1WUAycSHq
	 8udddTpLgz1zxVr4+DdHBgG+N0br9v/DpQQkiyPGgbq4FJuqSM1T3Vi8FWDIDAY98l
	 SLqkcsrX3gNRri+ZxVZjEtVyWzqGUkyYOOsYMe6KBFvi6hdYvY5m/KYZC64dLxnmvA
	 B0Tnj+oqbvL3+X6jUCfT2dbKwrtXwEG2V2OOlRzFhRO+dJu8XIiM/B23dgvU3okz7M
	 k1uf5OceSBsJKPYzOZrnemxypPXNUC79fXofFx2K4YoZrx3QZ9P6vX0jyYKZyWdODR
	 veoXm7HwX4IRw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id DDE1680BE9;
	Sat, 26 Dec 2026 10:35:40 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id ABF5F6C
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 10:35:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 92C2140A7D
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 10:35:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id H8tJ9oCEQREJ for <u-boot@lists.u-boot-project.org>;
 Sat, 26 Dec 2026 10:35:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 27296405A9
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=165.173.182.15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=165.173.182.15;
 helo=sender5-op-o15.zoho.com; envelope-from=junhui.liu@pigmoral.tech;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=pigmoral.tech
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key) header.d=pigmoral.tech header.i=@pigmoral.tech
 header.a=rsa-sha256 header.s=zmail header.b=FDR0t8qP
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com
 [165.173.182.15])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 27296405A9
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 10:35:36 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=FDR0t8qPvrrNFj6Vo8zmM1nizll4GuW8cmgeHIjKFmY+IejJh2EFpw4B+gbvMW5z6RjiShe7fyKa97wqhM4DQ4F5PBpf3gyCMt32i9stG4qtWbI/ZK+J7hs82Y9CFxlxgXwoMBuVLx5rqS3OCxtJ3gUBfA7ROSDf+KnNi9x6Q7s=;
 c=relaxed/relaxed; s=zmail; d=pigmoral.tech; v=1;
 bh=Z0humMZTSb8HdW1G8BJQTKr/QA98rbudapNjj4WqXk8=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798281313373351.5484995724397;
 Sat, 26 Dec 2026 02:35:13 -0800 (PST)
From: Junhui Liu <junhui.liu@pigmoral.tech>
Date: Sat, 26 Dec 2026 18:33:19 +0800
Subject: [PATCH v2 6/7] riscv: dts: spacemit: k3: Add USB3 Port A
 peripheral nodes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261226-k3-fastboot-v2-6-9e0ea0249e6a@pigmoral.tech>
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

Add the Port A DWC3 controller and its USB 2.0 PHY to
spacemit-k3-u-boot.dtsi in high-speed peripheral mode with
bootph-pre-ram for SPL and U-Boot proper fastboot.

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

