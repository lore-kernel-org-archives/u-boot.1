Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11757606A31D
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 11:33:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=gJCAFmO0;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=pigmoral.tech header.i=@pigmoral.tech header.a=rsa-sha256 header.s=zmail header.b=kYiKJe/G
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DEC3C408FC;
	Thu, 10 Dec 2026 11:33:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id T9DiemHYbEIt; Thu, 10 Dec 2026 11:33:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C2AB240434
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796902389;
	b=FzOlgmjRj/H75odYH6+qZrzWREvx6GkRwmYwk5ylCGYp+0uJDOoFjCaPEfGTHuIWFYmH
	 J4SUp1hsofplVOAFxKyRatrdK2t710EVddDSitMa05zM+y6o58T3NpUZxcjQHYFIt72m0
	 yWrTiQt1UnCsdzchA2xBYnLmLbj/IHp8bFvDyMUP8cY3u4rv37gNuB4xSu/IBkKowXs0M
	 4lbpWnL94cnCzW37buFFUURmMcp1xzuf/MD2xeOM5lSOM2kT/SuEykip86RTl4lWu9YBE
	 JbDAFiyt358lHDkZOlYIYYHBKQCP2XrLhVC3VzloFhMUJvvT5sCEEtORO4CjVCIeR4Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796902389;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-ZohoMailClient:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=rsbntGaULbVELXjv2tKrsdPpbnOp5WfwhoIKIQFn4Bg=;
	b=EaYkPl6h6y2CkxFsdEM5981pAp3/HD+YhzcypHOZNVG3+Ke1emS6JfrXUK86EgH2avQ9
	 Qd2fv/Aw3cAAHpe0JX55sxMfeZ5goPYgrBCOF2BnyKWdNUr8q7GmC9tDs5Vv6XT1aMdJR
	 x90TADPbxiricvJ28oqw3ySOmFRvOJi7+c2Q6gOzz2ORdOqdjn3Dmp7DujOVP+63eUsXn
	 YScJOrw8VdhcNLMw96z+j3Ss8fGvn73L8irBDJWJfbi3bnBaMTjF8BY04XgoCec58sGVg
	 wjjZKj4BuDnA/IQ3YuVMD9YYn9ddxcbZZvOiN7UY+99/19XFb9qq9MaK7i742xLZPAg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=none header.from=pigmoral.tech;
	dkim=pass header.d=pigmoral.tech header.i=@pigmoral.tech header.a=rsa-sha256 header.s=zmail header.b="kYiKJe/G";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796902389;
	bh=rsbntGaULbVELXjv2tKrsdPpbnOp5WfwhoIKIQFn4Bg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=gJCAFmO0CDYwAQdVT30RuwhPTJmr+WxU1QzwIxm5CUiWPn4H92TigHcwldNWD28xg
	 guI8h2Xln0IvZW0OnC9U1toKONvAAA5+jWfrAWs6Gb+yOMbMjJXcJDhZAWNoxlTFU4
	 x1lRMwWSDtTMw6f5hvvxTej4u8EC4G7VDvdjV8gVSAPzDHzKKHTtt9P8axZ0v3kZnS
	 GlMuuN4Nt3wbSDDRKHYSNLnUk9etYjivz+VdGufjgYhnQ8HHpNnfbAfr3MgfrjZIaT
	 iL/uvzX4ywidTJqguABQEyVwl7csG08PwkaZBxjwGd+g4giqCRb6Y2IvlwFr295XP9
	 WErKvzs8f95Aw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C2AB240434;
	Thu, 10 Dec 2026 11:33:09 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id B852D372
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:33:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id AA87540C48
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:33:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PDwsen3Z2K-w for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 11:33:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B662140CAE
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=165.173.180.15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=165.173.180.15;
 helo=sender6-op-o15.zoho.com; envelope-from=junhui.liu@pigmoral.tech;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=pigmoral.tech
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=pigmoral.tech header.i=@pigmoral.tech
 header.a=rsa-sha256 header.s=zmail header.b=kYiKJe/G
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com
 [165.173.180.15])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B662140CAE
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:33:04 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=kYiKJe/GdGnw6cxHH1f33zHmL1qvBC7jncxpqxJlTsVl9CkAhZfkn8Z7WDb8cv3/fq2lYnuc4jYaNU4UG/b/+pufNNQdIjKNVTapejZwPEefDzafGmw1jx50VtXqUc9LAThNG0Z/wJ7SvgiaX9YPMemY825zXaX0iz3U1OjPXzA=;
 c=relaxed/relaxed; s=zmail; d=pigmoral.tech; v=1;
 bh=rsbntGaULbVELXjv2tKrsdPpbnOp5WfwhoIKIQFn4Bg=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 179690236966784.25178142553682;
 Thu, 10 Dec 2026 03:32:49 -0800 (PST)
From: Junhui Liu <junhui.liu@pigmoral.tech>
Date: Thu, 10 Dec 2026 19:31:06 +0800
Subject: [PATCH v3 3/5] riscv: dts: spacemit: k3: Add SPL device and image
 descriptions
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-k3-ddr-v3-3-291af23695f7@pigmoral.tech>
References: <20261210-k3-ddr-v3-0-291af23695f7@pigmoral.tech>
In-Reply-To: <20261210-k3-ddr-v3-0-291af23695f7@pigmoral.tech>
To: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>, 
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>, u-boot-spacemit@groups.io
Cc: Tom Rini <trini@konsulko.com>, Yixun Lan <dlan@kernel.org>, 
 Junhui Liu <junhui.liu@pigmoral.tech>, 
 Guillaume La Roque <glaroque@baylibre.com>, Bin Liu <b-liu@ti.com>, 
 Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>, 
 E Shattow <e@freeshell.de>, Eric Chung <eric.chung@riscstar.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2506;
 i=junhui.liu@pigmoral.tech; h=from:subject:message-id;
 bh=nS/d6jGvCebaWgNeoEikXIQwCn/lH/JqZJO6TXgtWcs=;
 b=owGbwMvMwCWWvDb1VEXc8j+Mp9WSGLKlend7vs2u2KIx5Yut2Wlz7YwkuUBznpjmAxWZTH8TZ
 2jYJr3oKGVhEONikBVTZOHyF/9nrcPz7YhA632YOaxMIEMYuDgFYCKpIgx/ZY98/vF/wuE30r1M
 hwu+M3HKrJo+PTJtYYXblrq7QU0pRYwM99KMLBf+yuQ15ZFaGKH4/6R/rmXDKUstrp6Vd2puWt1
 jBQA=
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

Add the DDR controller node and mark the UART, I2C EEPROM, pinctrl
controller, I2C pin configuration and required clock and reset providers
for use before DRAM initialization.

Add a binman description for spl/u-boot-spl-mkimage.bin, combining SPL
with the external LPDDR5 PMU IMEM firmware and wrapping the payload in
a SpacemiT K3 boot image header.

Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>
Tested-by: Guillaume La Roque <glaroque@baylibre.com>
Signed-off-by: Junhui Liu <junhui.liu@pigmoral.tech>
---
 arch/riscv/dts/spacemit-k3-binman.dtsi | 24 +++++++++++++
 arch/riscv/dts/spacemit-k3-u-boot.dtsi | 66 ++++++++++++++++++++++++++++++++++
 2 files changed, 90 insertions(+)

diff --git a/arch/riscv/dts/spacemit-k3-binman.dtsi b/arch/riscv/dts/spacemit-k3-binman.dtsi
index f1c1c3ee6fd..3f77868a90c 100644
--- a/arch/riscv/dts/spacemit-k3-binman.dtsi
+++ b/arch/riscv/dts/spacemit-k3-binman.dtsi
@@ -4,3 +4,27 @@
  */
 
 #include "binman.dtsi"
+
+&binman {
+#ifdef CONFIG_SPL
+	spl-img {
+		filename = "spl/u-boot-spl-mkimage.bin";
+
+		mkimage {
+			args = "-T", "smtimage", "-n", "k3";
+
+			u-boot-spl-ddr {
+				type = "section";
+
+				u-boot-spl {
+				};
+
+				lpddr5-imem {
+					filename = "lpddr5_imem.bin";
+					type = "blob-ext";
+				};
+			};
+		};
+	};
+#endif
+};
diff --git a/arch/riscv/dts/spacemit-k3-u-boot.dtsi b/arch/riscv/dts/spacemit-k3-u-boot.dtsi
index 278b36acc79..99ff9141525 100644
--- a/arch/riscv/dts/spacemit-k3-u-boot.dtsi
+++ b/arch/riscv/dts/spacemit-k3-u-boot.dtsi
@@ -8,3 +8,69 @@
 &maplic { status = "okay"; };
 
 #include "spacemit-k3-binman.dtsi"
+
+&{/soc} {
+	memory-controller@cb000000 {
+		compatible = "spacemit,k3-ddrc";
+		reg = <0x0 0xcb000000 0x0 0x01000000>,
+		      <0x0 0xcc000000 0x0 0x01000000>;
+		spacemit,apmu = <&syscon_apmu 0x4e8>;
+		bootph-pre-ram;
+	};
+};
+
+&i2c2 {
+	bootph-pre-ram;
+
+	eeprom@50 {
+		bootph-pre-ram;
+	};
+};
+
+&i2c2_1_cfg {
+	bootph-pre-ram;
+
+	i2c2-1-pins {
+		bootph-pre-ram;
+	};
+};
+
+&osc_32k {
+	bootph-pre-ram;
+};
+
+&pinctrl {
+	bootph-pre-ram;
+};
+
+&pll {
+	bootph-pre-ram;
+};
+
+&syscon_apbc {
+	bootph-pre-ram;
+};
+
+&syscon_apmu {
+	bootph-pre-ram;
+};
+
+&syscon_mpmu {
+	bootph-pre-ram;
+};
+
+&uart0 {
+	bootph-pre-ram;
+};
+
+&vctcxo_1m {
+	bootph-pre-ram;
+};
+
+&vctcxo_24m {
+	bootph-pre-ram;
+};
+
+&vctcxo_3m {
+	bootph-pre-ram;
+};

-- 
2.56.1

