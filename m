Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA904606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:33:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=u0Yg1kyC;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HQa60X0Q
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A09CB410D1;
	Thu, 17 Dec 2026 13:33:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id a3EPDFEDUWzz; Thu, 17 Dec 2026 13:33:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8DBD44111B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797514419;
	b=ZasDtbKtu5P2InWRR/e+naj5fLwEAxeWCsEy4dQ0v/WguFHqMCMk3SWXs/Jly8JO+k4Z
	 uJOUPizytXyQObuh4YMs4cdlnk2UszfpLvAi5syXNxpaCVM0NZSdlUzxDCccUZXguZz5J
	 RsUBfF6Xpt8CCsc3xTBYENVzkz2+KM/3febLNN/op/9JQ4XOSQaG72dvSYRo2pWQckWh0
	 fSx2MCs+plJhJk3qjSlbAnDxrtkDj7WR39EFoEuRncpztDuuscbFPQSQaVm0xvVzIk+Pm
	 X9PJ83O4Tkgiu2T+FO08SQLtpW+odv35rEcz1FmcHgNQwOvsP7rOB/AngVPSD5d//Fw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514419;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=/Q4KXXxg5hBWCuO/0G7XOXwFlurEULxZAOchSao4Nrw=;
	b=ZxlHrY+JBLmqP2jcke0umCJbBGeIaRKBdgF9b8Lu4tdtmLPLHP8PQ1KlJU2wxLhpeY1h
	 SuvmXZGStf23mrDAyOuIF2y2kH0bxU10eOdFo0mdQgizyYXR7Ocrsz5oMkHr2GbH+y1wj
	 ARY2//9+XmGhHfX7fTQGywahe8k57qgcn/IJuqQZuhWun3Up8IohzbIX6HwvQMm2+bH2T
	 K6QggwL229qeH9LssfS8xKiVyAmdSRkvrp5eR34fiH8KfZ2DxwamjQxqLEKwou1SwNbrU
	 K7OAxZsPtZJM12dLNqyZWjFXZcWOuFS50hd/OexJN9fYSymYrZVl1tM8H/Cd+osbgLA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797514419;
	bh=/Q4KXXxg5hBWCuO/0G7XOXwFlurEULxZAOchSao4Nrw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=u0Yg1kyCwIuSghbBP48noghwLD7ANpVmEpeC7fFYXElOVJE2yOjjOyOe4SWYVdDrx
	 6+2tdLOjWIw7qOL+Q3sGURkUK9gICktgwL9mjc67/wduAJfkUPKJ4wYS2DsmhJt1Rc
	 g1632hnbdDTrQLLOFDZ377//eRphB4QePEAgAUguKWho7+MQON2/kodyub5X131LgL
	 1X5UB9WsM+TkGsRrLgJR1sSPHM6ZFhSE2vYwyH4Hh/TmBzWLfCFpV6ghynVmsU3XSN
	 TXjUla1wty8AroInEx2r/I/Gvn29yYrg9lt0W1jzkIf556ZsBmHCxXkwLeIu+r1Jka
	 LyvvfCL9KvBvw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8DBD44111B;
	Thu, 17 Dec 2026 13:33:39 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 56C8FE5C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 11:03:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3C7B5811FE
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 11:03:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SdLqjU5jV87v for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 11:03:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 88768811FC
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=devnull+me.fromdisposition.org@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=HQa60X0Q
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 88768811FC
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 11:03:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 38B2A40778;
 Thu, 17 Dec 2026 11:03:18 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 0B20F1F01567;
 Thu, 17 Dec 2026 11:03:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797505398;
 bh=/Q4KXXxg5hBWCuO/0G7XOXwFlurEULxZAOchSao4Nrw=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=HQa60X0QfF1lRYYo/NNpgYLml6+OysnJZIuQgPZ6l1GVPQgcvTAlvWxx7ljUlD17+
 OYPS3SbXEl9oCwE0LQkfNghIkI41nwXO4wvNMnvu22Ex+4tsiX/8yF3BahFo5YSWiB
 zBm/jFOWxddGCEM8fMNZfkHKWIFsW1qhWeLr72r6dJ45np05zzPP2npZdwh9tl7S06
 RArGbWKLc8BaV2xYmRncCldi8hGSjGRr0LYY0ETT+Li8fXiWMAbishcdhDW8f+QB3r
 kaPcj8/GzNR1QbQQYLR+zzkn1CNnzde4FOuUL+EkozlGmGYpFXIEFqP5C7N9mR4HLJ
 bxt6fXAEWxYZw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 8E47E54BDD;
 Thu, 17 Dec 2026 11:03:15 +0000 (UTC)
From: Demeter Barna via B4 Relay <devnull+me.fromdisposition.org@kernel.org>
Date: Thu, 17 Dec 2026 11:03:10 +0000
Subject: [PATCH v2 3/8] clk: qcom: sm8350: enable shared RPMH clock driver
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261217-sm8350-support-v2-3-a373a674ff46@fromdisposition.org>
References: <20261217-sm8350-support-v2-0-a373a674ff46@fromdisposition.org>
In-Reply-To: <20261217-sm8350-support-v2-0-a373a674ff46@fromdisposition.org>
To: Sumit Garg <sumit.garg@kernel.org>, u-boot@lists.u-boot-project.org, 
 u-boot-qcom@groups.io
Cc: Tom Rini <trini@konsulko.com>, Lukasz Majewski <lukma@nabladev.com>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>, 
 Biswapriyo Nath <nathbappai@gmail.com>, 
 Vitalii Skorkin <nikroks@mainlining.org>, 
 Erikas Bitovtas <xerikasxx@gmail.com>, Johan Jonker <jbx6244@gmail.com>, 
 Petr Hodina <petr.hodina@protonmail.com>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>, 
 Jaehoon Chung <jh80.chung@samsung.com>, Peng Fan <peng.fan@nxp.com>, 
 Federico Amedeo Izzo <federico@izzo.pro>, 
 Michael Srba <Michael.Srba@seznam.cz>, 
 Quentin Schulz <quentin.schulz@cherry.de>, David Heidelberg <david@ixit.cz>, 
 Linus Walleij <linusw@kernel.org>, Demeter Barna <me@fromdisposition.org>, 
 Sumit Garg <sumit.garg@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797505403; l=1512;
 i=me@fromdisposition.org; s=20261012; h=from:subject:message-id;
 bh=KWKn0LvL0R0jfKKRhaH88fdpmFqMD058f/LhQ7R06do=;
 b=ksSqtYqC5SDN8HFFmuwe4cpRnxEukGpnT/A3TAq8WJnIXnhL11/F9RWtoFvyVydl1KZ5oIl1X
 MeMfEuiehmqBX1nv6t6k5fsGzncnBtsGe5ept86t2yGeN1cI5tFVmKb
X-Developer-Key: i=me@fromdisposition.org; a=ed25519;
 pk=S0QFlGq1BQEaAtPPdAH8YKEOXMeRuSkTgctXuvtU+1Y=
X-Endpoint-Received: by B4 Relay for me@fromdisposition.org/20261012 with
 auth_id=1163
X-Original-From: Demeter Barna <me@fromdisposition.org>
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
Reply-To: me@fromdisposition.org
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Demeter Barna <me@fromdisposition.org>

SM8350's RPMH_CXO_CLK is bi_tcxo_div2 as well. Register the
"qcom,sm8350-rpmh-clk" compatible in the shared driver and have
CLK_QCOM_SM8350 select CLK_QCOM_RPMH.

Signed-off-by: Demeter Barna <me@fromdisposition.org>
Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>
---
 drivers/clk/qcom/Kconfig      | 1 +
 drivers/clk/qcom/clock-rpmh.c | 1 +
 2 files changed, 2 insertions(+)

diff --git a/drivers/clk/qcom/Kconfig b/drivers/clk/qcom/Kconfig
index e18d7c1c..ba27d4ba 100644
--- a/drivers/clk/qcom/Kconfig
+++ b/drivers/clk/qcom/Kconfig
@@ -163,6 +163,7 @@ config CLK_QCOM_SM8250
 config CLK_QCOM_SM8350
 	bool "Qualcomm SM8350 GCC"
 	select CLK_QCOM
+	select CLK_QCOM_RPMH
 	help
 	  Say Y here to enable support for the Global Clock Controller
 	  on the Snapdragon SM8350 SoC. This driver supports the clocks
diff --git a/drivers/clk/qcom/clock-rpmh.c b/drivers/clk/qcom/clock-rpmh.c
index 5d01b482..0154ad93 100644
--- a/drivers/clk/qcom/clock-rpmh.c
+++ b/drivers/clk/qcom/clock-rpmh.c
@@ -48,6 +48,7 @@ static struct clk_ops qcom_rpmh_clk_ops = {
 static const struct udevice_id qcom_rpmh_clk_ids[] = {
 	{ .compatible = "qcom,sa8775p-rpmh-clk", .data = TCXO_DIV2_RATE },
 	{ .compatible = "qcom,sc7280-rpmh-clk", .data = TCXO_DIV2_RATE },
+	{ .compatible = "qcom,sm8350-rpmh-clk", .data = TCXO_DIV2_RATE },
 	{ .compatible = "qcom,sm8550-rpmh-clk", .data = TCXO_DIV2_RATE },
 	{ .compatible = "qcom,sm8650-rpmh-clk", .data = TCXO_DIV2_RATE },
 	{ }

-- 
2.53.0


