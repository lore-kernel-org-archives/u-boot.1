Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92FF1606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:34:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=rbkH58Xj;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d0f/H80a
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 573AD4111B;
	Thu, 17 Dec 2026 13:34:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 77Uf9P_dXSEX; Thu, 17 Dec 2026 13:34:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 17EC3411D4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797514434;
	b=AQ94/ePubo8ZnYIxOZObXYp8YTwDyUYpB8jwc+Gu2nQwKK23NEk+gDjSWsPi+E+0pyRg
	 UeRXtg7DicHt1cS/BZ9gNrlggDBRelr1N03f64VM1qAe3tkJLaDo3wrzkbjr1eI2/xhsI
	 3Q9g+lTQMnoiOV9b4BwWKPZrgAMBRwbfX0MDhgHJK4aERfUzcp5JoNhhgwOA4RBj8qTXs
	 IePIDYmb0eL1Z7iKZjiMd2+BhcJApTJnAWdPNhKDWmgg1N/UZncgIUNfvr7F4+/VQndzz
	 dv1GxZyxnJy0sl0SKT/i4exGeEqXYV0qb1ix2CpJqLibp4z1reVSimSrmQfr3i+cz9Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514434;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=o6Gc2DLC38TYBSx9LQeSC2W3yY1RvFCjebeVpxO/xcY=;
	b=oFEKM7Mfke+lo6qjAiRNjWWf/bI9l4sxCi2Eu/uAyHFIWx2dx3wHi/xKK9ZArFbQmLnD
	 K+MDUjXJZ2Q7katSnZnNL8KZU+RuVkk0FXcozBZGLOYFDrdYI/CK3FYOWFHDt9AVwQVHG
	 aAwJyTBTt55nVbjjzKlggKUfZGotEOay2R5PW7mv8WFB6ym0xiN1w64GTOpMx4bXavm+V
	 NCYCn76b33mn/9vpGGsbrpZVaNmb/BYKic8nkoyf8jWn1OIvWyOtEC40XMfvNam40cjK3
	 JVD0/cxUZCj12rl+AV2tVEoKNZQUsbrvF17PW0KeoJwjEuS0NT/8ii/dKQBT1H+Mi9g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797514434;
	bh=o6Gc2DLC38TYBSx9LQeSC2W3yY1RvFCjebeVpxO/xcY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=rbkH58XjtZMSKsaTq0bXZi7WSxBCvyLKE1JVpMJi+jrSJ4nF+J068ER7ClJwAs7rJ
	 s2wCEkLs5djTKzTUzx//nqRHeRlPEihadJDpPuIeV5VjbMlcxkSOhp/KLfLyYwnbwK
	 WpqTqN9ujyMNHeaonrpE0fLSa3R/C3zef9ABsnAi8dBrbc6q129JydkmyW51hbJMkd
	 oWq9fGOf+XMbXpLykD+e61V+jGDSIl+GFbIYZFMZtqA8i7XdbghaoFWxjPkTBr/9xt
	 Lwe7gXXF3oba+nt6WOM/YpVmxZB0heUtP8v7eDI2pBJYthnnu+YsC+y3sMByFlrKma
	 On5nNtaqX2rqA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 17EC3411D4;
	Thu, 17 Dec 2026 13:33:54 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id EDFEFD3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 13:02:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id EB6EC40C82
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 13:02:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0ASgwbA8M53g for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 13:02:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 460E240722
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=devnull+gollusciolorenzo.gmail.com@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=d0f/H80a
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 460E240722
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 13:02:46 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B176D40443;
 Thu, 17 Dec 2026 13:02:46 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 1FBEE1F00936;
 Thu, 17 Dec 2026 13:02:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797512566;
 bh=o6Gc2DLC38TYBSx9LQeSC2W3yY1RvFCjebeVpxO/xcY=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=d0f/H80aMye3UQS+OGDIiqyy1mRR+0yIp10g6atoPhUYnDHKe0RMMWdhTl4uG3V35
 4AQxBIfzoMYo+lKOc7y4bid6vixi27/zQBZTccZj2pgkPq7p1tDspPXxONniY/3VFm
 P4jt4u6Q/zCLMWLPyFJc1S0+k1TVwsuWwac/O5GPqxAw9g4dXOeBV9VoT7ZBkpAmdx
 vQa3g3vY8nVzVhWlFuV/6xQUaL3Tet8NbyjZ3V+bBqfQorohnqd4P5hJRtKX7NiFLd
 W3z85HSZ/W9ARX+9R9JiSey1e01Hw1wxoe3bnBylFs7veagFzVUW2uh/hEaj6762qO
 NVtj0dUmT0D+w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id A55EC54C48;
 Thu, 17 Dec 2026 13:02:45 +0000 (UTC)
From: Lorenzo Golluscio via B4 Relay
 <devnull+gollusciolorenzo.gmail.com@kernel.org>
Date: Thu, 17 Dec 2026 14:02:36 +0100
Subject: [PATCH v2 1/8] clk: qcom: allow gate clocks at register offset 0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261217-qcom-sm8750-support-v2-1-c3270d36bfa4@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797512562; l=1230;
 i=gollusciolorenzo@gmail.com; s=default; h=from:subject:message-id;
 bh=Gwe0xn8t8Ksiq/E9LzLcBpbaQr18vE6hTsIgz3wWUqw=;
 b=ZL1hFUHDwKB+JtZL7TugiZ9nMx+h5pEokNn1V98S+HXeNK+1NawXIKNmOV8GX/wqdtqnsCrlb
 pSSr1VaC0OnATqhaBTCF6Oq3SyR442AslHNCoP3Hj/3qODM0YP6VuyC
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

qcom_gate_clk_en() rejects entries with reg == 0 to catch unpopulated
slots in sparse gate_clk arrays. However, register offset 0x0000 is
valid for clock controllers such as SM8750 TCSRCC (where
TCSR_PCIE_0_CLKREF_EN sits at offset 0x0000).

Check !en_val instead, since unpopulated slots always have a zero
enable mask while every valid gate clock specifies a non-zero mask.

Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
---
Changes in v2:
- New patch to support TCSR_PCIE_0_CLKREF_EN at offset 0x0000.
---
 drivers/clk/qcom/clock-qcom.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/qcom/clock-qcom.c b/drivers/clk/qcom/clock-qcom.c
index fbb0552a..0383c313 100644
--- a/drivers/clk/qcom/clock-qcom.c
+++ b/drivers/clk/qcom/clock-qcom.c
@@ -76,7 +76,7 @@ void clk_enable_vote_clk(phys_addr_t base, const struct vote_clk *vclk)
 
 int qcom_gate_clk_en(const struct msm_clk_priv *priv, unsigned long id)
 {
-	if (id >= priv->data->num_clks || priv->data->clks[id].reg == 0) {
+	if (id >= priv->data->num_clks || !priv->data->clks[id].en_val) {
 		log_err("gcc@%#08llx: unknown clock ID %lu!\n",
 			priv->base, id);
 		return -ENOENT;

-- 
2.56.1


