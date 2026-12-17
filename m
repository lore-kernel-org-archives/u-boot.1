Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB7DE606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:33:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=IzVY+IMB;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WiiXZLOI
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A44DD822DB;
	Thu, 17 Dec 2026 13:33:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id W3q8dBpot30b; Thu, 17 Dec 2026 13:33:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org EEDCE8220F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797514418;
	b=IYtGCMaVbjIFTJ3bFh6hWT7ywYpGo0NrAAhXAkTmvaNlsbCKg+hNMu2pl6HwQetxDPwV
	 IlFrt4F+hXxQ1JgPtAvK4fjQYQYj62WwVzfdddOdlJLXoO3HnXefopRC6rhKNBZP+L4Yq
	 bByGBmlfNdzuayuiEj1iHjv4GKBnvPBldOPzctNW06hrjQtI2rORLGyTE70LHLdtKTMQ5
	 PqSAjLvOBEPA14qXk7g58Lwu8ryESwSLNaSeCSoPFTLHaz942k7R40tfx9TCOHBSpU/lr
	 HRqB01Vhz8AWhgbkVFgxj3EwRbiaISmSPhiRZvhVgPz54a/32hnGZmdifgKZ9HVqgsg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514418;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=nitSsJwCFj2hDLy35F19v5k1KnsP6VP/Jbh7G3RUeiY=;
	b=kPrFQ00eT64Rb68sXFYrD25mE4uN5cmGbCQ3eGkZpVTRZqn3ABViuL8YKWTfsl6YMfp3
	 3p16NB0PlgIRDXozNZd2d6Dg5Hhsa8insgs8Bp7JbVf6uWOmsVRCBFhab9XVBkXHEq+SL
	 ZtPAl8LOQvBRwFHKUniurOFCkmdx3vxr4af1YmL2qUzJUu3MUYFx7o4kfTWUdKuJuDFY8
	 EgftkOhcoLzFJWBxwnC0cS1SPAKNCOY3ydRLUpaeuWilPv/nzz5cs9lDF+mi2cZ0Lvz2y
	 hAlYS1BlWUaBeJqlu6zMxhD1x1S8uFLW+U6RbGGxm2nW8o3poMJrI8InFvMsSstXq6g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797514418;
	bh=nitSsJwCFj2hDLy35F19v5k1KnsP6VP/Jbh7G3RUeiY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=IzVY+IMBI4db7KpKozobMJS75p74eKHdxuGA8NGT6rUZP3y76cpOGbzc5PnOd32RH
	 ewF5LVSVkTSfMvEBnCD142gAPXREFOfrEYgZ0fGgvT3JW0lKp2dT8B9G8WHmrsAkGp
	 2wm71Cz7OBKwihBUxzFOg27Dr/cdt87Yz3j7ADzrXRznubqKNqc7IuGvBbhyGsQbWu
	 yq8NYhR1wbGNKw1vaodk3vj3W51/jPAEVQbwescYDoY2byT6VouHnM4VqbtXLtzgCa
	 s7u7CZipyDfJ/CZo0hHl5Hbs1C/ql/VIIX1zq9Uvg1ItvWUB4yvwtdGrbSGsY3IaCb
	 rycWY78aMIf3A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id EEDCE8220F;
	Thu, 17 Dec 2026 13:33:37 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 2F48FE5C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 11:03:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 201C040712
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 11:03:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Kyv3fkbpkYAv for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 11:03:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 6DB4D406F4
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=devnull+me.fromdisposition.org@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=WiiXZLOI
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 6DB4D406F4
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 11:03:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A3A4B404C8;
 Thu, 17 Dec 2026 11:03:17 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 03DCC1F0156A;
 Thu, 17 Dec 2026 11:03:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797505397;
 bh=nitSsJwCFj2hDLy35F19v5k1KnsP6VP/Jbh7G3RUeiY=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=WiiXZLOIm4FCgqFVlNnf3kFU0hwHgiHpvKwIXphx057jv1VWHkC9DwetFX392YKMn
 5Tap3y0cyrdTwZESgamoPJtHAlDUn1tnllc7RWd4NtjjlhFqpRL9v3RZ/d/1Sr7LCy
 xClPMu9kLcg0JE5FFB1CthIYoQd9vN75pUbd7qPm/54uhtWdXiWQiyzKwcqKAxKU2D
 sO9XhcJt9bN8ORNOuvy5Q/7iqSILs2mmdvZpsQ85EUrGje3Ye3yrDMlcqLp7v9MxUO
 KG7+Mn89LfOkFsmqSMGIThhx9eMTM87RN4Ma2Tr26ebXv+R8eL04COqxZPvQe2Ihuc
 7NAFiduKbdVig==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 70B2F54BEC;
 Thu, 17 Dec 2026 11:03:16 +0000 (UTC)
From: Demeter Barna via B4 Relay <devnull+me.fromdisposition.org@kernel.org>
Date: Thu, 17 Dec 2026 11:03:14 +0000
Subject: [PATCH v2 7/8] phy: qcom: Add SM8350 to QMP UFS PHY driver
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261217-sm8350-support-v2-7-a373a674ff46@fromdisposition.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797505403; l=1211;
 i=me@fromdisposition.org; s=20261012; h=from:subject:message-id;
 bh=QM8IOu9UCmh77VR+ZdsWXJq1pGeCwfS9HH/P+muLx6c=;
 b=oKTxygrsT2BwsU4c+ZOjXHJMya58LtUR8jeYcnc1xbc9Ry7UT9TY+KRpw1MZNta9JJwdgVwxP
 /nqK6bUk2t7A8dl5fGgRCnrTZMTZdy1If+y3IY5x72y48zfzkyTbm1s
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

The SA8775P configuration is made of the SM8350 init tables and is
Linux's sm8350_ufsphy_cfg, so reuse it for SM8350, as QCS8300 does.

Signed-off-by: Demeter Barna <me@fromdisposition.org>
Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>
---
 drivers/phy/qcom/phy-qcom-qmp-ufs.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/phy/qcom/phy-qcom-qmp-ufs.c b/drivers/phy/qcom/phy-qcom-qmp-ufs.c
index 35fa38a5..5a0c406b 100644
--- a/drivers/phy/qcom/phy-qcom-qmp-ufs.c
+++ b/drivers/phy/qcom/phy-qcom-qmp-ufs.c
@@ -1747,6 +1747,7 @@ static const struct udevice_id qmp_ufs_ids[] = {
 	{ .compatible = "qcom,sm7150-qmp-ufs-phy", .data = (ulong)&sm7150_ufsphy_cfg },
 	{ .compatible = "qcom,sm8150-qmp-ufs-phy", .data = (ulong)&sm8150_ufsphy_cfg },
 	{ .compatible = "qcom,sm8250-qmp-ufs-phy", .data = (ulong)&sm8250_ufsphy_cfg },
+	{ .compatible = "qcom,sm8350-qmp-ufs-phy", .data = (ulong)&sa8775p_ufsphy_cfg },
 	{ .compatible = "qcom,qcs8300-qmp-ufs-phy", .data = (ulong)&sa8775p_ufsphy_cfg },
 	{ .compatible = "qcom,sm8550-qmp-ufs-phy", .data = (ulong)&sm8550_ufsphy_cfg },
 	{ .compatible = "qcom,sm8650-qmp-ufs-phy", .data = (ulong)&sm8650_ufsphy_cfg },

-- 
2.53.0


