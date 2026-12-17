Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6209606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:34:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=BiVlnnrm;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EzXG4pFU
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3DD6441239;
	Thu, 17 Dec 2026 13:34:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OLb7FYBFKtnf; Thu, 17 Dec 2026 13:34:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DF9DF4112E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797514437;
	b=Bd+VP5lY1AODTdg5zJS6kMCphTqFOureuJSgAtn1UjB4HAxkhA53Ye+e03COXDT00ipQ
	 VRpu3r50nlSucuVkYj/bB0loYRpufm/2BC+lsuNY8atAi1P7wo7xIUIcKGitrPabFE1jr
	 1QKeKcEKGFhYW47p31pS3uWSx7cVtLvYNWwqxro7eU2BTwfg0vy2J3g1Sk+NFvfrL0gxi
	 XHGl9zlxzZMVKowaaifcgsAbIuwiUcQ2FAOQGeN2AGCNnlcGcPQ9otxEpEplUiFCTmrnt
	 2K9ssQ75Kcz/MAJE+/Jj5/2xl093a4MdCFSumE1SvBqkI5I1dU5LH3lM8/M/sXj2fgg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514437;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=zS6ki7pstkaV7qAo2ljcm/6t5b+71w4eu5xO4KBI4uA=;
	b=nGFkKENMCBG9v+zmYqTo9VWlRczzl0vAMISYrUDFoyL5DJALmBfIfQNtFyD1JiYmmJiR
	 rrXBYCcHR9BW1aMNGHTuW85SnBSJp5KdWZudbhcS+6cloX0rRCoCdlzcb5Z+55SspMj9X
	 iP2lDJ9hL+mOlfax+pMzxy7g8Su6/R7WTOscW1sMn3gmUCpiUL1lH4+tfo3iBn5ORlOJD
	 Mx3qHK8JU5cqRKWPdnv71SntZiCj1NW16M42QDrnhMOlUFabnyKxBr6e20IxSc0toitbT
	 aMFhBHI3+9HAv0xXh1e6xoWkiEHRiFVoj6lCw4L7+RROEyBcPmhPsdIZv/Y6NXwK95Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797514437;
	bh=zS6ki7pstkaV7qAo2ljcm/6t5b+71w4eu5xO4KBI4uA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=BiVlnnrmggqGprHfUL28zetKKm9984355+xYsa8Pr+vsROUbJcVvOeZ4hC1iFrrYZ
	 yYYfSpvvYXRJaqLg5GY2xH0x1LnE2OBNSOix3B0GSUmAFztetbxIyzAdpIoHgsKmJN
	 9CeEGwBhSeFJZNhBwoOvDrOcz6lr5wbqyZ3muvjOQOdqiTzVvCy8i6vv/tIxSU+6lN
	 Rja8isKxb9lzIyrHYx8OJGh7uzRZgkks1c59zWY3IgK6v9ximTKZDYLpglJ/BJ1o3e
	 tgoznP+2BFX6ZxIL5EybghAucw8kXs7ybgyBvxiR+fgoktcHYK1IPnSJp1LAj0spvq
	 UBooQNQ4qqsxQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id DF9DF4112E;
	Thu, 17 Dec 2026 13:33:56 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2F04E1836
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 13:02:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2106E82134
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 13:02:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DHU4dvhNWNu3 for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 13:02:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 58AA282082
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=devnull+gollusciolorenzo.gmail.com@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=EzXG4pFU
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 58AA282082
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 13:02:48 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 478266245C;
 Thu, 17 Dec 2026 13:02:47 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 5E7D31F01564;
 Thu, 17 Dec 2026 13:02:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797512566;
 bh=zS6ki7pstkaV7qAo2ljcm/6t5b+71w4eu5xO4KBI4uA=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=EzXG4pFU11Ire0x4jf9Lra02MvNR9vW01GEYc8tkoWe1aQtPyLwjOVzQiRTOKmCF0
 pnQf9swCj37fOPsCLQXD4RBbLtphsxvOIGzGKYoXYj9GCNt4JFYmB0C6WaQdpvS8zN
 LyrW0qYusEOqkGc0vy+fuO6K3PZAnuRjKzzu+05mNBdAswMSOZ5YZW7j0+sOlkGweK
 umZ6qlm7GNseEGxZH8p1hCSiMjYAlnI3YMATXQuI6ZsLKVKgg1ceSglxhXs1I54NDe
 LlLDjV3dul1yOTUZCbMB3e13PAPihSm21xyrxLIUgxtjPy+xVA30obPYg2SnHlLk6i
 Hr/5Olfx88TWA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id DE61154C7B;
 Thu, 17 Dec 2026 13:02:45 +0000 (UTC)
From: Lorenzo Golluscio via B4 Relay
 <devnull+gollusciolorenzo.gmail.com@kernel.org>
Date: Thu, 17 Dec 2026 14:02:37 +0100
Subject: [PATCH v2 2/8] clk: qcom: skip halt check for hardware-gated branches
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261217-qcom-sm8750-support-v2-2-c3270d36bfa4@gmail.com>
References: <20261217-qcom-sm8750-support-v2-0-c3270d36bfa4@gmail.com>
In-Reply-To: <20261217-qcom-sm8750-support-v2-0-c3270d36bfa4@gmail.com>
To: Sumit Garg <sumit.garg@kernel.org>, u-boot@lists.u-boot-project.org, 
 u-boot-qcom@groups.io
Cc: Tom Rini <trini@konsulko.com>, Lukasz Majewski <lukma@nabladev.com>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Marek Vasut <marek.vasut+usb@mailbox.org>, 
 Sumit Garg <sumit.garg@oss.qualcomm.com>, Linus Walleij <linusw@kernel.org>, 
 Lorenzo Golluscio <gollusciolorenzo@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797512562; l=2835;
 i=gollusciolorenzo@gmail.com; s=default; h=from:subject:message-id;
 bh=p9Gdi1/Qu6uKhs9m12UmBSahTastaq3w1tWF/frce/8=;
 b=GOjJGjmrPCrEe+Bupb/C3Wld8Z3kZ8liwe74Pk8R1mGO64AN88XkCtiOcsydXVZrX14y+6/9P
 TGdAgrWZxI5Dy7omeoIDxHDaeI0U3QBvho/HmAcaZuPsF/nZQ/GOq5K
X-Developer-Key: i=gollusciolorenzo@gmail.com; a=ed25519;
 pk=vjvEHm9EM/iCs/65F4jmg3XrFaZZvYGvZQRkjy5izFE=
X-Endpoint-Received: by B4 Relay for gollusciolorenzo@gmail.com/default
 with auth_id=1767
X-Original-From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Thu, 17 Dec 2026 13:32:37 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: gollusciolorenzo@gmail.com
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>

When hardware clock gating (HWCG) is enabled, an idle branch can report
CLK_OFF even though its enable bit is set, so the poll in
qcom_gate_clk_en() times out. Linux ignores the halt status in this
case (clk_branch_wait() in clk-branch.c).

Add an optional hwcg_mask to struct gate_clk and stop polling when that
bit is set in the branch control register. Add GATE_CLK_POLLED_HWCG() to
provide the mask, and build the existing macros from a common name
helper. Existing users are unaffected since their mask is zero.

Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
---
Changes in v2:
- New patch to handle hardware gating when polling a clock branch.
  Polling GCC_UFS_PHY_AHB_CLK on the OnePlus Pad 3 exposed a timeout
  that prevented UFS from probing.
---
 drivers/clk/qcom/clock-qcom.c |  3 +++
 drivers/clk/qcom/clock-qcom.h | 14 ++++++++++----
 2 files changed, 13 insertions(+), 4 deletions(-)

diff --git a/drivers/clk/qcom/clock-qcom.c b/drivers/clk/qcom/clock-qcom.c
index 0383c313..250dcc02 100644
--- a/drivers/clk/qcom/clock-qcom.c
+++ b/drivers/clk/qcom/clock-qcom.c
@@ -89,6 +89,9 @@ int qcom_gate_clk_en(const struct msm_clk_priv *priv, unsigned long id)
 
 		for (count = 0; count < 200; count++) {
 			val = readl(priv->base + priv->data->clks[id].cbcr_reg);
+			/* A hardware-gated branch may stay halted while idle. */
+			if (val & priv->data->clks[id].hwcg_mask)
+				break;
 			val &= BRANCH_CHECK_MASK;
 			if (val == BRANCH_ON_VAL || val == BRANCH_NOC_FSM_ON_VAL)
 				break;
diff --git a/drivers/clk/qcom/clock-qcom.h b/drivers/clk/qcom/clock-qcom.h
index 32ecda3f..509a8efb 100644
--- a/drivers/clk/qcom/clock-qcom.h
+++ b/drivers/clk/qcom/clock-qcom.h
@@ -55,6 +55,7 @@ struct freq_tbl {
 struct gate_clk {
 	uintptr_t reg;
 	u32 en_val;
+	u32 hwcg_mask;
 	uintptr_t cbcr_reg;
 	const char *name;
 };
@@ -64,13 +65,18 @@ struct gate_clk {
  * is running before we start making use of devices or registers.
  */
 #ifdef DEBUG
-#define GATE_CLK(clk, reg, val) [clk] = { reg, val, 0, #clk }
-#define GATE_CLK_POLLED(clk, en_reg, val, cbcr_reg) [clk] = { en_reg, val, cbcr_reg, #clk }
+#define GATE_CLK_NAME(name) name
 #else
-#define GATE_CLK(clk, reg, val) [clk] = { reg, val, 0, NULL }
-#define GATE_CLK_POLLED(clk, en_reg, val, cbcr_reg) [clk] = { en_reg, val, cbcr_reg, NULL }
+#define GATE_CLK_NAME(...) NULL
 #endif
 
+#define GATE_CLK(clk, reg, val) \
+	[clk] = { reg, val, 0, 0, GATE_CLK_NAME(#clk) }
+#define GATE_CLK_POLLED(clk, en_reg, val, cbcr_reg) \
+	[clk] = { en_reg, val, 0, cbcr_reg, GATE_CLK_NAME(#clk) }
+#define GATE_CLK_POLLED_HWCG(clk, en_reg, val, cbcr_reg, mask) \
+	[clk] = { en_reg, val, mask, cbcr_reg, GATE_CLK_NAME(#clk) }
+
 struct qcom_reset_map {
 	unsigned int reg;
 	u8 bit;

-- 
2.56.1


