Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF31F606A31A
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 05:58:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=GhxmhBGn;
	dkim=pass (1024-bit key, unprotected) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=fH/hn6ze
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B385A60808;
	Tue, 22 Dec 2026 05:58:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sv0oelTPyb0k; Tue, 22 Dec 2026 05:58:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 170F5607C5
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797919118;
	b=SQKZvYUhYgT/czdu4i6I69LQ1VrtaLcCMzf7zMTZaUn18nv3pO2rqI6bThwX7AisTKO0
	 1X6LmyIodv03H+QZ1U8l8A9DVvwc0vj4oInxFxJhTCkOfE0lMwZYJhSPyvTe4Z0K/SujX
	 kp1+JXrXObS3K604wWY6wSYRNNXdeGQhzMswlwvJ/QRlBSkrd1ZACfrl9iX4X0Jy/tE5M
	 5FeM45E21DPLmkjK8boCAyDM5xeQtfayAF9R8SCbmBHh+hNQ9z55eoWzCteLe1EylJQGw
	 GQagpRs7z3Xc1kPZhhGMdY4wlM8+LiL8jsurTE0rhy34JL/QTIAPOLbVi8AKLOgJoZw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797919118;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=3unDyPFAuzYSaVaUn1qLgRv+m0G7bi0p63itpesHF/Q=;
	b=PWwEd5oXpROH1NXY33CALWSOEgzgd9JMTBfPvpYr4uASVZAK0o79wO+SW/8CP/jC7OYv
	 wRniWA6Yy19DG8JGOGh7EtA7urceE6j90NEPTRRu8ao3DI9h4lEgwT+2Vi1dCqVtQIm4Q
	 EZp7BIcROSHkZsH0y5LklkDKR6fV597v4U+pzPEv19MTKLd27N6TPB0IeENSMN5+4uRZB
	 quAto1q4fa8hkOoSIAXUc+WcicJYqrMQbA0HmMODIHHcxEElIvydjZuovInuGer5TXUNU
	 FgkcvAWiwyBeu6vGMd/9+Uf90W/5eU1YraOMtcwrrehXU9wmWZuLMEP62H6u6su8+GA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797919118;
	bh=3unDyPFAuzYSaVaUn1qLgRv+m0G7bi0p63itpesHF/Q=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=GhxmhBGnBZTZKFSRzmWmYx0z1dsNbSc/fqh+G7bZGNgJbNK0fChXvJ6ewbXKTS1x6
	 CdC5m3eQ/5tqqyeFts8SyzBmL9vVqOLW2BSNOP3NN7JgWmkXiLFAp67SfIzd2xEHYu
	 4lNjODWStI0ywFI2BgKSYNZjqOLO0D7I/pt/m3/rttC37JkHD4ltmzjWT0VGkndwaI
	 zLIHfqol77/fp3diw6OoMlCmi+QQD0ahvT+pO5jKo8I96fjUZT8Mpl3yu/pSzBr+ND
	 GsUqceuFh2fxp3dBbjEZ7Oo8YsImQxOsgVnM3Lu8PxwEsWm42kIT+VphnGGBMWdIoU
	 l1CvDPqHwqDsg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 170F5607C5;
	Tue, 22 Dec 2026 05:58:38 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 60C076C
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 01:57:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 428F74055E
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 01:57:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id REMMGcx2MdeA for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 01:57:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 17FE940545
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=54.204.34.130
Received-SPF: Pass (sender SPF authorized) identity=helo;
 client-ip=54.204.34.130; helo=smtpbguseast2.qq.com;
 envelope-from=goumin@linux.spacemit.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=none (p=none dis=none)
 header.from=linux.spacemit.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=linux.spacemit.com header.i=@linux.spacemit.com
 header.a=rsa-sha256 header.s=mxsw2412 header.b=fH/hn6ze
Received: from smtpbguseast2.qq.com (smtpbguseast2.qq.com [54.204.34.130])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 17FE940545
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 01:57:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
 s=mxsw2412; t=1797904558;
 bh=3unDyPFAuzYSaVaUn1qLgRv+m0G7bi0p63itpesHF/Q=;
 h=From:To:Subject:Date:Message-ID:MIME-Version;
 b=fH/hn6zesyjVO3h5Dx4W15yCVDwHfdj8lHOir9ib4P7Gj0a8KbgLDDv9rYUpEvFT9
 hG4yi32AHc7RswsXh/Vg7ZHFEpB1O2PVU0WODKMp+vgMfbg7cYlcK4eDexn+/HEQax
 t2lVv+BtHJIlaTYz7V/8UK+z0mVG06T+OnUW8jnc=
X-QQ-mid: esmtpsz20t1797904556t86c90c77
X-QQ-Originating-IP: WKaFBw+X2Xo/QxMGjlF8WkNGg3PAxpVzmPT5nDU/cuI=
Received: from work.tailfc8e48.ts.net ( [8.209.212.3])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Tue, 22 Dec 2026 09:55:52 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 2723577273256745104
EX-QQ-RecipientCnt: 10
From: Gou Min <goumin@linux.spacemit.com>
To: u-boot@lists.u-boot-project.org, u-boot-spacemit@groups.io,
 Yixun Lan <dlan@kernel.org>, Lukasz Majewski <lukma@nabladev.com>,
 Tom Rini <trini@konsulko.com>
Cc: E Shattow <e@freeshell.de>, Julien Stephan <jstephan@baylibre.com>,
 Junhui Liu <junhui.liu@pigmoral.tech>, Guodong Xu <guodong.xu@linux.dev>,
 Gou Min <goumin@linux.spacemit.com>
Subject: [PATCH] clk: spacemit: k3: follow the CPU cluster PLL muxes
Date: Tue, 22 Dec 2026 09:55:52 +0800
Message-ID: <7EEB01335DEE4EFD+20261222015552.3099937-1-goumin@linux.spacemit.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpsz:linux.spacemit.com:qybglogicsvrsz:qybglogicsvrsz4b-0
X-QQ-XMAILINFO: NQk2FWCFoNX4Kvog6g5JHSSB9+yu5zZ0ZO2WThjzN812yNHOmzxbYQEj
 vXpvoo3kxAUhLYcUhacgztyogDmYpVG3NHFL9/r7nJ/mKzFcpZK4Po6M6HwzgLCOi16UDVQ
 HPBOkpdwQTdjTl8cUHkrYGKrkMN3m2wq7RqZ20fBK1yzG+Ht4wBFXUj1Lb/uttKVwlEc9hm
 YX5t3Uod4DLC6VzNvjaEOi9dlcDCShGWNkCZ6jidVI3INYKgntl47j6jPHrW7D80tfFlpDF
 AkyxefPzm7V5I2sioIwtdTrN/hVW27JugZPlRr+CkCLKH+Rped9lD/Z8Q8RVlqb0bdEUGRk
 3SQaWwRl4oHbitaL67LaIKP5yBGzmJ9OCAP1UAqfC1fnP4XfDNMucjt5qiPovSyD5m9/3eO
 3207VWKkvwuUaDGwIWGC2FuiIvoBemfISVL3nmHK9a+vwC0a5hocTWAy6uhBXDmoh5p+lMf
 a49nDvg3n9PuLQe0fsy0nqYjBzL7dU9YGysstk4CEiv3XJmEt+48BEqAXgES9Y3ah0g1/+F
 Rjkd/thJ2eYAeuApqx5Bkvjl9xv2HPkvOr411tTKUrFVJfx7YJ8WSWVMTTrzf6p7usCvXLl
 /LIfQu9g+IJg93hhuSGTpbIYTvBJ47q/trmsDrAo0g7F7myceSNwKRUVdg1hZ1PcfCLg3gq
 xKqfZXyQSDW8ASjk22oZgqD+vzKZ6HU/sMy8dLYsKGk6hMtV4UEACLNbEjXDJmvMgsq8VX3
 +xcTwiVqrxJun0SxeUA+e2oRNzGB3lkC4FivVoAV1g2BPv749zJn6M2a++agDphnCB4B2/v
 pP/DkEIb0lJFC0cwdPCoeB3Ou8WDF5WPkBrvhfd5sZoiOB0GpHvY6NxuQVmar8uvsgAP8WZ
 FF4ZrnlvoMmaKVNGb/pycxoWhxn8FdzgH7O5rVa0dsgnQj1T4+ELLdeHJQ9hnQvqBWJFCVk
 IcO8gR83oTL++aEPhSB1c3sdDpfkKQKFoIdGIxhRuaHq9HNNGoLj5Uw18dhVY4vPmSsvnsL
 nLZuZ7CQXqp5tEapIF+6u9jBdpXttZJegft+wZtKp/SU0ZyvmDHHdpy9ucGQWMfb8cJcsmU
 0NP6gOl2TSU
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
X-QQ-RECHKSPAM: 0
X-Mailman-Approved-At: Tue, 22 Dec 2026 05:58:32 +0000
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

When the core clock selector is 7, bit 13 of APMU_CPU_C1_CLK_CTRL and
APMU_CPU_C3_CLK_CTRL selects the full-rate PLL source. Cluster 1 can
share PLL3 with Cluster 0 instead of using PLL4, and Cluster 3 can
share PLL5 with Cluster 2 instead of using PLL8.

Ignoring bit 13 makes the clock framework treat the active parent as
PLL4/PLL8 and attempt to enable an unused PLL during APMU probe, where
a lock timeout prevents dependent clocks from probing and leaves the
core clocks with the wrong parent rate.

Model both 1-bit muxes with driver-internal IDs outside the DT binding
ranges and register them before their consumers so boot clock
references stay on the active parents without modifying upstream DT
binding headers.

Fixes: efe62df16050 ("clk: spacemit: k3: add the clock tree")
Signed-off-by: Gou Min <goumin@linux.spacemit.com>
---
Tested:
- Build verified with zero warnings on spacemit_k3_defconfig and
  spacemit_k1_defconfig against spacemit/for-next (c0f03fd508d).
- Verified on SpacemiT K3 Pico-ITX via RAM boot `clk dump`:
  cpu_c1_core_clk parents on cpu_c1_pll_src -> pll3_d1 and
  cpu_c3_core_clk parents on cpu_c3_pll_src -> pll5_d1, with pll4
  and pll8 enable counts dropping from 1 to 0.

 drivers/clk/spacemit/clk-k3.c | 30 ++++++++++++++++++++++++++++--
 1 file changed, 28 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/spacemit/clk-k3.c b/drivers/clk/spacemit/clk-k3.c
index 5f6e5294b02..a3dadbf2d74 100644
--- a/drivers/clk/spacemit/clk-k3.c
+++ b/drivers/clk/spacemit/clk-k3.c
@@ -26,6 +26,12 @@
 #define K3_APMU_ID		900
 #define K3_DCIU_ID		1200
 
+/* Internal clocks, outside the per-region DT ID ranges */
+enum {
+	K3_CPU_C1_PLL_SRC = 1500,
+	K3_CPU_C3_PLL_SRC,
+};
+
 struct spacemit_ccu_data {
 	struct clk **clks;
 	size_t num;
@@ -867,8 +873,17 @@ CCU_MUX_DIV_FC_DEFINE(CLK_APMU_CPU_C0_CORE, cpu_c0_core_clk, cpu_c0_core_clk, cp
 		      APMU_CPU_C0_CLK_CTRL, APMU_CPU_C0_CLK_CTRL, 3, 3, BIT(12),
 		      0, 3, CLK_IS_CRITICAL);
 
+static const char * const cpu_c1_pll_src_parents[] = {
+	"pll4_d1", "pll3_d1",
+};
+
+CCU_MUX_DEFINE(K3_CPU_C1_PLL_SRC, cpu_c1_pll_src, cpu_c1_pll_src,
+	       cpu_c1_pll_src_parents, ARRAY_SIZE(cpu_c1_pll_src_parents),
+	       APMU_CPU_C1_CLK_CTRL, 13, 1, 0);
+
 static const char * const cpu_c1_clk_parents[] = {
-	"pll1_d3_819p2", "pll1_d5_491p52", "pll1_d4_614p4", "pll2_d3", "pll4_d2", "pll1_d2_1228p8", "pll2_d2", "pll4_d1",
+	"pll1_d3_819p2", "pll1_d5_491p52", "pll1_d4_614p4", "pll2_d3",
+	"pll4_d2", "pll1_d2_1228p8", "pll2_d2", "cpu_c1_pll_src",
 };
 CCU_MUX_DIV_FC_DEFINE(CLK_APMU_CPU_C1_CORE, cpu_c1_core_clk, cpu_c1_core_clk, cpu_c1_clk_parents, ARRAY_SIZE(cpu_c1_clk_parents),
 		      APMU_CPU_C1_CLK_CTRL, APMU_CPU_C1_CLK_CTRL, 3, 3, BIT(12),
@@ -881,8 +896,17 @@ CCU_MUX_DIV_FC_DEFINE(CLK_APMU_CPU_C2_CORE, cpu_c2_core_clk, cpu_c2_core_clk, cp
 		      APMU_CPU_C2_CLK_CTRL, APMU_CPU_C2_CLK_CTRL, 3, 3, BIT(12),
 		      0, 3, CLK_IS_CRITICAL);
 
+static const char * const cpu_c3_pll_src_parents[] = {
+	"pll8_d1", "pll5_d1",
+};
+
+CCU_MUX_DEFINE(K3_CPU_C3_PLL_SRC, cpu_c3_pll_src, cpu_c3_pll_src,
+	       cpu_c3_pll_src_parents, ARRAY_SIZE(cpu_c3_pll_src_parents),
+	       APMU_CPU_C3_CLK_CTRL, 13, 1, 0);
+
 static const char * const cpu_c3_clk_parents[] = {
-	"pll1_d3_819p2", "pll1_d5_491p52", "pll1_d4_614p4", "pll2_d3", "pll8_d2", "pll1_d2_1228p8", "pll2_d2", "pll8_d1",
+	"pll1_d3_819p2", "pll1_d5_491p52", "pll1_d4_614p4", "pll2_d3",
+	"pll8_d2", "pll1_d2_1228p8", "pll2_d2", "cpu_c3_pll_src",
 };
 CCU_MUX_DIV_FC_DEFINE(CLK_APMU_CPU_C3_CORE, cpu_c3_core_clk, cpu_c3_core_clk, cpu_c3_clk_parents, ARRAY_SIZE(cpu_c3_clk_parents),
 		      APMU_CPU_C3_CLK_CTRL, APMU_CPU_C3_CLK_CTRL, 3, 3, BIT(12),
@@ -1552,8 +1576,10 @@ static struct clk *k3_ccu_apmu_clks[] = {
 	&axi_clk.common.clk,
 	&cci550_clk.common.clk,
 	&cpu_c0_core_clk.common.clk,
+	&cpu_c1_pll_src.common.clk,
 	&cpu_c1_core_clk.common.clk,
 	&cpu_c2_core_clk.common.clk,
+	&cpu_c3_pll_src.common.clk,
 	&cpu_c3_core_clk.common.clk,
 	&ccic2phy_clk.common.clk,
 	&ccic3phy_clk.common.clk,

base-commit: c0f03fd508da7390e325be0b61816c4ab8e21f0f
-- 
2.34.1

