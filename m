Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 749DA606A31A
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 21:39:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=nHHQPFzr;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W7SolVKy
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4622D40C3E;
	Fri, 11 Dec 2026 21:39:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SI4aa_d5KHvg; Fri, 11 Dec 2026 21:39:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8D01540C24
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797025149;
	b=MpXlSIavN9o9vUXw7sl8rOz62sp4/ZXi1CrH+uNbv+h5rKKUKcLz3DvQ2DMKlAp6z8x0
	 bo01p0fkifBffxRN7o5tT0fhvUho6KiN73XoN84cSGp9oW0wWWuKSdQAHDnbIHDvKq0i6
	 gzdrXgBNplH8Wa7iJjiP7r2Ek131svjyJ/UNzABRHPchAfwAJ8mGGkQWALRPpYXxJTcyn
	 0RF2uJJ5eaFNv2RGtfSkYRq2uFIK13W/N59tTMtvwQHrYiynaydGNhrGuOV9MEM/sQHZe
	 EeQshV2RlCFzeE7JVetWaajPGBgxAqxsbKpcIo2TBPAz4FW+f233aX6tZQ3ESFp7dew==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797025149;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=3d2bCNIPSP80r+C/LOAABLMUiQQ9JiMcPMKR5Bihpjw=;
	b=aufBbgzJLtGSEiKcj6eh9zSjt/8p6yz3qEh8xW5CUy9vBcyDmUjWlKAuy4LzCEe7lwfH
	 vj3oxZ3yAIywgw8zzxyoI0jZalIiqH/7HdVaeT75XA60vWaPugLVA5JjqyZzab0prVYoC
	 xTTTGvsBfvkOQ/rKL48IQALfIkYW2RH6fG4oRW3aciPkM+quk3VyT1Wti6c0/+XFSRUCr
	 xGzVGSWUg9/BklZvS30ozAnoo8gpS6va9U6fkFgBUAM6ieYl0tq6Tjz/W70qp7zqEZWd2
	 1qYP6Bky2xw/XorVyagrxqsCcnbodwr+NRCiT21QBVg5UJiO4h3l8f/H8Sox8E7ORCg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W7SolVKy;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797025149;
	bh=3d2bCNIPSP80r+C/LOAABLMUiQQ9JiMcPMKR5Bihpjw=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=nHHQPFzriyXDzwLDSzEEFd2HGbpFNmVVjsMOpHlBAZvIokU1xBxJETbkqLtKzsnff
	 niC/oarlRkSRMBssSBysFIfKs2BRCUaViPERovw8CuWMQb65RIuD1JTiEeww9VG9GU
	 SX6b6YUNuP1sBWR+xYTxKgnSbMBTam+s/uZe0zuleyxPdZEm6dWSJxeEgU1m7DB3tY
	 oVaITtErqxX06jwFi5ualB6KwajVNxElfwyKZZXvSGxmPjfngYngCo6rBtUDME+oi/
	 eUVeRZN818e8G505MCTRNjBrc206GNAAV9gD2myJ3YiTuW+mQeq0Ty/Z6/lsIC8zTI
	 S8B6syqoGaIeA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8D01540C24;
	Fri, 11 Dec 2026 21:39:09 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 2392DF3
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 21:39:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 153E740C24
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 21:39:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vArl7MvQUPRI for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 21:39:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4196040BE9
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=W7SolVKy
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4196040BE9
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 21:39:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 11CAC43DA8;
 Fri, 11 Dec 2026 21:39:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B21921F0156F;
 Fri, 11 Dec 2026 21:39:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797025146;
 bh=3d2bCNIPSP80r+C/LOAABLMUiQQ9JiMcPMKR5Bihpjw=;
 h=From:Date:Subject:To:Cc;
 b=W7SolVKyioZpnSCIXZN6EStSbpEm/DEo/zJiqoNYJIunrxDq52raC5xeTqDOs8pKZ
 yD6c9GdOBijwdMPhRRydfWqwNgzxS1F46cvwicu1FhXrutlf/EICzlBv4A5k8ELGMN
 lfwPiK8oqweEqkVj3UUGoFdRMLoGubPt5B0c68cQfQpV25OWTZgss2hkBrvzG9HKkf
 f3rMkVJ+rNtS3sGANvF3onBSk/VYvONrPZUn5LMPHAu3pQkK2TFVDmruyr2reDNxfo
 uTpim/F9rsMygmwHnALogiIncje/jyFX7Nm6NQavhv8xUlKXMkyy5Y+oBEBaZ6pLEg
 xeOycDk9t3ZSQ==
From: Yixun Lan <dlan@kernel.org>
Date: Fri, 11 Dec 2026 21:38:59 +0000
Subject: [PATCH] clk: spacemit: k1: Add QSPI clock in SPL phase
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-06-k1-qspl-spl-clk-v1-1-dfa33f98b9c0@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMuw6DMAyF4VdBnmsp9gBSXwUxkNQFF8QlBlQp4
 t0b6HCGbzh/ApOoYvAsEkQ51HSeMuhRQOjbqRPUVzaw45KYCF2JA+Fqy4jXwjhg5StpXWDnPUM
 +LlHe+r2jdfO37f4jYbtKcJ4/AdLt2XYAAAA=
X-Change-ID: 20261211-06-k1-qspl-spl-clk-7b7ea0c20bb2
To: u-boot@lists.u-boot-project.org
Cc: Peng Fan <peng.fan@nxp.com>, Lukasz Majewski <lukma@nabladev.com>, 
 Tom Rini <trini@konsulko.com>, Junhui Liu <junhui.liu@pigmoral.tech>, 
 Yixun Lan <dlan@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2645; i=dlan@kernel.org;
 h=from:subject:message-id; bh=ZDwQ9OkfCWu0eQRPBOPE1lyTHyiw6K31BEops9pzP3U=;
 b=owEB6QIW/ZANAwAKATGq6kdZTbvtAcsmYgBrHG11B0qYtrrkC0v6MuwvHxSF1sWqdxp1VHN+a
 wixzRbW3Y2JAq8EAAEKAJkWIQS1urjJwxtxFWcCI9wxqupHWU277QUCaxxtdRsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDJfFIAAAAAALgAoaXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5
 maWZ0aGhvcnNlbWFuLm5ldEI1QkFCOEM5QzMxQjcxMTU2NzAyMjNEQzMxQUFFQTQ3NTk0REJCRU
 QACgkQMarqR1lNu+3t3w//Yt6LY8mF+rpNo42XoJYkgwdo06Iq+BuQcILE7hnHdv1psB/ca7yBk
 vcagx5B1gjeCiZf4HEy0qcRZHHZzJedriPGFVLbkhscotYqjPoHaZSrurClzVi83jeKYUC9JY2F
 6x6+crlZmLxs277ugN7dTqOfyyCfQHTQo0Xr8SXssKR64Jdx82jsxALDWPYrqtrdNo4lCtRRSDM
 NjmgyrP/OrKpn81rHBkwT3HGtvjxuet2qKb7nucAPONM45bZtEODc3N8LPrPatXEnzuVTs1pg5E
 b2Ge3Pn7rVba0wek52Wn/aoFestK0Wux5X+cxB9lKO3FyHWcegmfgGG1PGC87hRvvYLXFJnH1hQ
 V3ZfPBP8OXiC8ZYEsTiS8RpjCQx306p2NadjO7zOu9Fx/7C1dB0/7SuJBEHMV7eURfmIBWnSDro
 9aPLubVe7pm4UXRtxIWnqmuGOwIP7KsKpPINWHMn0HQPfc76yOveUfN7rr5AvQp0Ez6eOKJxwi+
 GNuBA8iLauMFUKsXmKIXSOXbGmQcxHkk+ezfTFPDr7Xy0XeZgn3k9/THzHs+xVU4HhlQbMpZQpa
 3fEUzfEDIkscIOmlsanTek3xp3IrogDDFt9jKqbx/Rn3S4OwyxC6Ng42GQg7lNCUGAiFZIFxQUr
 HlGVFAGC+3GwEhuFarx7Zfyuu8qI+M=
X-Developer-Key: i=dlan@kernel.org; a=openpgp;
 fpr=50B03A1A5CBCD33576EF8CD7920C0DBCAABEFD55
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With the fsl_qspi driver support optional clock, the SpacemiT K1
board got a boot failure in SPL phase:
    Enable system-controller@d4282800 failed
    fsl_qspi spi@d420c000: Failed to enable clocks: -2

The problem is that k1 SoC implement a reduced clock tree for the
SPL phase, which currently has no qspi clock support, while in device
tree level, if a qspi device explicitly request the clock support,
fail to provide it from clock driver will cause a boot failure.

    qspi: spi@d420c000 {
        compatible = "spacemit,k1-qspi";
        clocks = <&syscon_apmu CLK_QSPI_BUS>,
                 <&syscon_apmu CLK_QSPI>;
    }

Fixes: 7030b5d8bdf1 ("spi: fsl_qspi: Add optional clock support")
Signed-off-by: Yixun Lan <dlan@kernel.org>
---
Want to clarify about "optional clock" for fsl_qspi driver:

As the fsl_qspi itself support several controllers from different
SoC(ASIC IP) vendors, most do not require explicit clock support,
while other may requires (as SpacemiT here), for those do explicitly
requires clock, fail to provide the support in clock driver will
trigger a boot failure.

Simply put, for qspi controller to request clock support, it become
mandatory.
---
 drivers/clk/spacemit/clk-k1.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/clk/spacemit/clk-k1.c b/drivers/clk/spacemit/clk-k1.c
index 20b8595aa3c..cdd7d01601b 100644
--- a/drivers/clk/spacemit/clk-k1.c
+++ b/drivers/clk/spacemit/clk-k1.c
@@ -689,6 +689,20 @@ CCU_MUX_DIV_FC_DEFINE(CLK_PMUA_ACLK, pmua_aclk, pmua_aclk, pmua_aclk_parents,
 CCU_GATE_DEFINE(CLK_SDH_AXI, sdh_axi_aclk, sdh_axi_aclk, "pmua_aclk",
 		APMU_SDH0_CLK_RES_CTRL, BIT(3), 0);
 
+static const char * const qspi_parents[] = {
+	"pll1_d6_409p6",
+	"clock-dummy",
+	"pll1_d8_307p2",
+};
+
+CCU_MUX_DIV_GATE_SPLIT_FC_DEFINE(CLK_QSPI, qspi_clk, qspi_clk, qspi_parents,
+				 ARRAY_SIZE(qspi_parents),
+				 APMU_QSPI_CLK_RES_CTRL,
+				 APMU_QSPI_CLK_RES_CTRL, 9, 3, BIT(12), 6, 3,
+				 BIT(4), 0);
+CCU_GATE_DEFINE(CLK_QSPI_BUS, qspi_bus_clk, qspi_bus_clk, "pmua_aclk",
+		APMU_QSPI_CLK_RES_CTRL, BIT(3), 0);
+
 static const char * const sdh01_parents[] = {
 	"pll1_d6_409p6",
 };
@@ -1433,6 +1447,8 @@ static struct clk *k1_ccu_apmu_clks[] = {
 	&sdh_axi_aclk.common.clk,
 	&sdh0_clk.common.clk,
 	&sdh2_clk.common.clk,
+	&qspi_clk.common.clk,
+	&qspi_bus_clk.common.clk,
 };
 #else
 static struct clk *k1_ccu_apmu_clks[] = {

---
base-commit: 496cb67596cf83a0c75a9ccf138c6fb4069c730f
change-id: 20261211-06-k1-qspl-spl-clk-7b7ea0c20bb2

Best regards,
--  
Yixun Lan <dlan@kernel.org>

