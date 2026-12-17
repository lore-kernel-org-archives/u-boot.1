Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03BF5606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:33:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ZNd/X59v;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oLD6FGwp
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CDDA382250;
	Thu, 17 Dec 2026 13:33:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0Z2dJyj5IQir; Thu, 17 Dec 2026 13:33:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 27A8F82247
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797514422;
	b=NusszEtS+Vt0UK1xGkYJ5LHXgbSY7+NmKPV+F5hNnuZYKFVI6kef+ERq0qqXW2Qq4QlX
	 7xBNsnXUAiQGAHa7lWGL/rxCj9Azt8fjLIWUgNjBf/C9kV248UTgqjCIPkZPrXBamVjty
	 qNy9jM4FZRWM/nVBirb5KKtdydEuzGPbwTUoopEaw4hqPstkjo54EudV3c7VXMmuspInJ
	 BfB9Z/8iQVJYk/7TO6X3ryeBVT88jxDH4LCO/D+26PfRwthxlEq6w/OT3GrAZYm3q54YZ
	 n3tGhFxLoQSovhaEmaJd9ZkRBHsWZ1DDlIhlfmJBPexAw4pIoOkQ8pMorrbc+EE2OtQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514422;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=JBQNMSjZbiN6yVU+H6gCVprdPFUahJgW5LTnzQmvOUk=;
	b=HBV9U8Vrmq53FzIKjkZ1wlmvB/J4i75TIKW9SW85cXfXZNP+2KTSq6dpVVfF246GnA/X
	 HaWkG2x1J+oJpkR781G0E+sfx0AVR8Cf2p+zaFBwANh4qB/Paw0uERy0lBMyU7Ee154um
	 TQBl07qHlVtZIOsMM9PabEXz7OqGOB9HVC+D5m+3vnm37A+AyJlM0yL1bqVkfwCT3giFk
	 5W+22X+ynYlg2IgWsBl3G/NiRNzzabWLB5odJuV70vjHY9xSwvPIIEToklcOvCBvDx4lH
	 IPIJU2H/oeyzGLKMzbfvZuCq6qFZB3FL0pYkrNwen4wkvmG8IRd8JQUPwLz0Fr/bmzw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oLD6FGwp;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797514422;
	bh=JBQNMSjZbiN6yVU+H6gCVprdPFUahJgW5LTnzQmvOUk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=ZNd/X59v2vgt3S+ShbxXdnmY4aHvw6juSJybBAy2Kw8DTKht4ngy02bZpSEkNDUU9
	 VcZMxvGwfRew0VVCS1QfVm4Ahan8xbKpliJ6ODCVkrVOIYf4JufKG9tbQTgnwdGytc
	 W2X0D37BLBIHDF9MVPk/OW/4XtffaL5uWwsNU0440nDZV5HrgWid1R1SB2CBLJEiLZ
	 q5qlexHD0hCWAKAAQXv79E+P8HuRvLIy/cag8O0JBuWa4jBTz3GsXkVKCbJtetoOoW
	 roLrssB2EPI+9bBHm7zKj1E1DB6EyEFY+8Zs+WC9p+jHDQtAORh+AdC/qM4bPpn8Dc
	 x8ZpfyG2+tW8w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 27A8F82247;
	Thu, 17 Dec 2026 13:33:42 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id AFA5A1837
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 11:03:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A09EA811FC
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 11:03:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JGQxxZX77ugy for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 11:03:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D8865811FD
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=devnull+me.fromdisposition.org@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=oLD6FGwp
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D8865811FD
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 11:03:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id BDA8345686;
 Thu, 17 Dec 2026 11:03:17 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 22DE01F01565;
 Thu, 17 Dec 2026 11:03:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797505397;
 bh=JBQNMSjZbiN6yVU+H6gCVprdPFUahJgW5LTnzQmvOUk=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=oLD6FGwp6F++8WnYv328bo7M+2OKbbhSnqHYSiH3yK1hLvwwgxUmDeZd0x7TvTxhr
 O15ZI2nzhRiFnJ6Ecoj1+ERtiiyfZRmks81CbVvU/jCQd0sTPZn+ILd4FjT4uBkbyz
 xbekn0wmaAzp488dWyjnRLjD+YMFoxKzP7zl4+D486NpaRsgHA+R8ldX6dsbeCW86h
 E0AMG7IUBWxYVNhR0RrrpojehWIf31I2C7PQ+g+7B8zIkemrfhKM27Q8rbRyR/tLlP
 QSemiAoAZNZiN2Ja9ro0Yv+edrFPJHfOpHz6Ki7NlTrFEBnpZoQgP9GecIfiBPLhvC
 2QRemGNanMQVA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id A4E6B54BF0;
 Thu, 17 Dec 2026 11:03:16 +0000 (UTC)
From: Demeter Barna via B4 Relay <devnull+me.fromdisposition.org@kernel.org>
Date: Thu, 17 Dec 2026 11:03:15 +0000
Subject: [PATCH v2 8/8] qcom_defconfig: Enable SM8350 GCC and interconnect
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261217-sm8350-support-v2-8-a373a674ff46@fromdisposition.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797505403; l=911;
 i=me@fromdisposition.org; s=20261012; h=from:subject:message-id;
 bh=Rvma+MXmN9QPTssck8E46a6tGauTQ5Y5T3iKmUxV9wI=;
 b=wd9yoSBicqqJydypEdjNuvWBhKdGy8/THbyUoe6wuRWRnhonzjW5ROhJvC/lLtyILQ4dZDO5y
 S6yfsUgofSVBdaJLr0UitZQM6YPNGbf3jS1JmcB8I6kx53L7AizZhN/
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Demeter Barna <me@fromdisposition.org>

Enable the GCC and interconnect drivers for SM8350 in qcom_defconfig.

Signed-off-by: Demeter Barna <me@fromdisposition.org>
Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>
---
 configs/qcom_defconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/configs/qcom_defconfig b/configs/qcom_defconfig
index db399d92..c266d864 100644
--- a/configs/qcom_defconfig
+++ b/configs/qcom_defconfig
@@ -68,6 +68,7 @@ CONFIG_CLK_QCOM_SM6350=y
 CONFIG_CLK_QCOM_SM7150=y
 CONFIG_CLK_QCOM_SM8150=y
 CONFIG_CLK_QCOM_SM8250=y
+CONFIG_CLK_QCOM_SM8350=y
 CONFIG_CLK_QCOM_SM8550=y
 CONFIG_CLK_QCOM_SM8650=y
 CONFIG_CLK_QCOM_SC7180=y
@@ -92,6 +93,7 @@ CONFIG_BUTTON_KEYBOARD=y
 CONFIG_INTERCONNECT=y
 CONFIG_INTERCONNECT_QCOM_RPMH=y
 CONFIG_INTERCONNECT_QCOM_SC7280=y
+CONFIG_INTERCONNECT_QCOM_SM8350=y
 CONFIG_INTERCONNECT_QCOM_SM8650=y
 CONFIG_IOMMU=y
 CONFIG_QCOM_HYP_SMMU=y

-- 
2.53.0


