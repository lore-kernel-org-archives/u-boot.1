Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 855D9606A683
	for <u-boot@archiver.kernel.org>; Fri,  1 Jan 2027 01:46:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=O8iHeLkG;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fPbEzmWP
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 506D54061F;
	Fri,  1 Jan 2027 01:46:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id q0MqP7kiIDWS; Fri,  1 Jan 2027 01:46:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 0344E405DD
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798767972;
	b=gXqvRMwUIo1kQ3Y7GqJs8zOv+bYeYEWAQ7AXZ5ETjw5JN5vf554nAPoqEGM5DmXbDXf1
	 3FnG/vYYuphM+1NNeagXsAGyL54FzOMLbwRdc1TOh87XEY/TpJ1jXpq3yXqAgoGEb4VIL
	 XdbM37vEiHvO0mrhzhlfY2+o/aJVNBHdNB/+H6jqMtAq8p1BJqzSuoa2BBxPkywFOdg2C
	 TTzeAYa6Q+gdAfA+tRXaD/hOR190NnsZ+IsHHd8OqSA3P45zpTp3ZC103g6Ti+QVJb8G4
	 XV7iWACjl7PeiYAizOAyOjdVlwcCuC2YTrucABEbaBwvXV1yq7+H575lOeJa9ryxJJA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798767972;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=u3fN9wXmEggVbT9qNwSmE9GI8JfkQdor1OsU79iCzR4=;
	b=Mnn8U3GJnIJ9zJect05IQ/6NaFsxTeFdHlLoj/veyQtGE1cwIQ7yFsrSXgL72sGAuYI4
	 b5TJtMksIV/IyVmfvuu10oFFUHeF7BvUUqR/mif3s32towmIQlhMh9M3bBrscm73+febL
	 K2W9eup6TpgxzO3NDcbRItYsYfFJaU7fQvhGaFCkOkeCeTs6latY/Q22CC1WXQvEbriBf
	 wqI/4T6ZwnzWVcYmRopPO9qKUu/y1SxyMgKdYeqsR6LHFVIu2LJdPxJmpds3LFEqcFlbO
	 NXrQllybjDU+IcpcgJ8Nom2Q8hAuYvuyARVYMJvAz4fhb2t8Dj41YCP3qQqRrU3GDMw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798767972;
	bh=u3fN9wXmEggVbT9qNwSmE9GI8JfkQdor1OsU79iCzR4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=O8iHeLkGNluDmCyzQrnHmaqhdVFCSEW9XxQNYV7odsD/RyxNbO+HmF4L2yfJBnXk1
	 uRJ92zbg1vECDl99ook/e6oPSRM84UcQWin8x8Z+KzneJVNW/FNQYgrXTydubzUHFm
	 PAvSfvX9xvbleAODbkVmGFobxkpmKUfqy97B0hZl+4/fC4orNqurkmcgEdsMhsAKuZ
	 4nxX46ickVy9rAgciGoB4FS8wGdV5XmGYlTOEBcypd2f2SFOlRHAn6zGU3dC5AIIRa
	 I2Ptl21fNrtRJEDH8YwBYUjxVDbgok5KI9906XwLxmZJaPaTc1zEceS8eG71ROl4q2
	 gy5S7GvMykVNQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0344E405DD;
	Fri,  1 Jan 2027 01:46:12 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id DE910E95
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 19:23:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id CFDDB402BA
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 19:23:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Yvwkkj3pqjl5 for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 19:23:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 0F90F4029F
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org;
 envelope-from=devnull+petr.hodina.protonmail.com@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=fPbEzmWP
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0F90F4029F
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 19:23:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A6BF560F8C;
 Thu, 31 Dec 2026 19:23:13 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id DA9B51F000D1;
 Thu, 31 Dec 2026 19:23:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798744993;
 bh=u3fN9wXmEggVbT9qNwSmE9GI8JfkQdor1OsU79iCzR4=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=fPbEzmWPcdkV/bx0tvb/LmFvJuOSbsGz1aeYJGdGcjYZZRG/zIuUx70DoozqVvFCz
 xD4zo1p6UpRNdlkP7c7W5Umj/VhjXDzI90LP7Y5tJBx5vSEsNDg6d4yrfvoUB9ipw2
 KMD0yeafjSszxz9aAYkoQxRBFzIX/HaYnfBpkiXWyCKbNLivfyzkyg8vNK5WABC3kP
 rsiaQZLP6nHB6+pW4r5aRE3+g6Ts3B/eopDPt+z7bGnhxqEa/2mGs5Nh6t57U+yj7f
 No1Fs9L96YOr0ygTxaIR/tQIoZJCnvGY5C72AtXF59acqXAr9L/DT5VC7vwoepY56l
 tRCT9v5O6CVaA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 6DDE654E92;
 Thu, 31 Dec 2026 19:23:12 +0000 (UTC)
From: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>
Date: Thu, 31 Dec 2026 20:23:09 +0100
Subject: [PATCH v3 04/14] video: rockchip: dw_mipi_dsi: tolerate -ENOENT
 for the optional dphy
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261231-b4-pinephone-pro-defconfig-v3-4-6695bcd44f80@protonmail.com>
References: <20261231-b4-pinephone-pro-defconfig-v3-0-6695bcd44f80@protonmail.com>
In-Reply-To: <20261231-b4-pinephone-pro-defconfig-v3-0-6695bcd44f80@protonmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Simon Glass <sjg@chromium.org>, 
 Philipp Tomsich <philipp.tomsich@vrull.eu>, 
 Kever Yang <kever.yang@rock-chips.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, 
 Peter Robinson <pbrobinson@gmail.com>, Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, Ondrej Jirman <megi@xff.cz>, 
 Petr Hodina <petr.hodina@protonmail.com>, 
 Anatolij Gustschin <ag.dev.uboot@gmail.com>, 
 David Heidelberg <david@ixit.cz>, Rudraksha Gupta <guptarud@gmail.com>, 
 Lukasz Majewski <lukma@nabladev.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798744990; l=1063;
 i=petr.hodina@protonmail.com; s=20260107; h=from:subject:message-id;
 bh=kFYr5WFBsOn65HHjhdGApJlU9ykZDYi9pQ5EpovLfuw=;
 b=fxbfeyOtjnE+Wuqm5kqfbBbNPaD3cKoX9YIhkNmj2r4l8R9keEP72Eha9sjJS81uTlpXBYUjW
 J5LLlBjw59MBknM2FEWuqDIPDF8m8kvTmi1psruxLYYuRFGpO7IHTjX
X-Developer-Key: i=petr.hodina@protonmail.com; a=ed25519;
 pk=3QaVc6AaAu1IsyyH86+LIOOFhD7kCws8Xhe+wwyE7Bg=
X-Endpoint-Received: by B4 Relay for petr.hodina@protonmail.com/20260107
 with auth_id=594
X-Original-From: Petr Hodina <petr.hodina@protonmail.com>
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Fri, 01 Jan 2027 01:46:08 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: petr.hodina@protonmail.com
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Petr Hodina <petr.hodina@protonmail.com>

generic_phy_get_by_name() returns -ENOENT rather than -ENODATA for a
missing phy-names property when CONFIG_OF_LIVE is enabled. Treat both
as "no external D-PHY" as is already done for the flat tree.

Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
---
 drivers/video/rockchip/dw_mipi_dsi_rockchip.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/video/rockchip/dw_mipi_dsi_rockchip.c b/drivers/video/rockchip/dw_mipi_dsi_rockchip.c
index c47992dfb13..49835587aaf 100644
--- a/drivers/video/rockchip/dw_mipi_dsi_rockchip.c
+++ b/drivers/video/rockchip/dw_mipi_dsi_rockchip.c
@@ -839,7 +839,10 @@ static int dw_mipi_dsi_rockchip_probe(struct udevice *dev)
 	 * NULL if it's not initialized.
 	 */
 	ret = generic_phy_get_by_name(dev, "dphy", &priv->phy);
-	if (ret && ret != -ENODATA) {
+	/*
+	 * "No dphy specified" is optional and should be tolerated
+	 */
+	if (ret && ret != -ENODATA && ret != -ENOENT) {
 		dev_err(dev, "failed to get mipi dphy: %d\n", ret);
 		return ret;
 	}

-- 
2.56.1


