Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88873606A31A
	for <u-boot@archiver.kernel.org>; Sat, 12 Dec 2026 07:02:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=sjSIxSCG;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UAPHL//+
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2E3FA40CFA;
	Sat, 12 Dec 2026 07:02:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YNFdMWGEtthn; Sat, 12 Dec 2026 07:02:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DBCA840C4C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797058967;
	b=HmqoaTUHbfaD9IXC5qBjFpHecwcrfQnjXiEMsUeHgV8uK4UsGqA1G3hDMz+1YzsVgCne
	 Diq0YLEJ/fudV2niBOkF7c/esTeCjlsa8KNZrQtgP1JRLrRVn/dZbkOd7bc3ZVbEWdaxo
	 E+DbZxmcfIR9/cnZ5Y2HAvsRIgHtWoD9oSiwMpmGrxQ6Uv6f19+vP/0UHuJ7l4aH3xJyd
	 Lwa71Nz3mZNagww6fPXWgXRHiMweOt5vb9hVkS0En+8BU+1LJdvUhwskW1K5Yya2JQYvv
	 4yaq7w0cr5kgraYgSVBX42pdev3hQbB4a0JfyXFzbQTqfvBbFIfLuEFNfo++MBm010w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797058967;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=h6CVqm6HU0Hd8elXyPu5iKctlE//1b6NKeu9elpUae4=;
	b=TZzEtBtt/GwfdDIddMFhpvE4b5HDJBrjm5CYD3FjldxIRLjCxeGGXmGnUS2/llSlQG/N
	 HwNMLixAMy7qEwM4W44ldXoaEn/YGAkZgrJgYXQowE5sUw8hDkOt+Iqc+nExQyPaN5qmj
	 O/oJvlMOZsvTxb4zcyiBuF0aBiWBrZXoRkfBxhsEZ3HmAQCESOgxSWzZ4FlryuJBOuOhp
	 wtFVSS1lh/dOlGj/l/M57/Peaaicd9AQEqCGiXkfs6jfiPIXal+4H3eyOIxEKoKC5vAQF
	 /O6eE4v4XVEB5UWGRH0cAiKqN18j03Tchdz1OLqnbHFeYiVuE5kosbrG7DoHJWEUAUg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797058967;
	bh=h6CVqm6HU0Hd8elXyPu5iKctlE//1b6NKeu9elpUae4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=sjSIxSCGuIE8rBfzSZxrCLc4OWvKoiFgms7jp3RFweROEkSzxIf3B0msEQc/TkU//
	 HDK7xXXu7I8g3RQtyAQNp2WxzYyMfftB6fVaugppBeVX32R09gJsd3U8SzaonqBEat
	 qab2spKzylQIzqg3wpIV7gF2g2v0b9Flc4ZPIFO6SAWcpZWUzBxHNiokef3Mhzyvti
	 XaRNd+jZdwjXuK8PtBvGAjCytm7q2mOE24Zmbz7ppnvl3ePsEV8EIeIBu4NdyJt4jh
	 wlwj+6i2FNqXAMO7nyH/Uuo4TipO4Qil5+aCW/HgkCpJ4rPQoodFK1RSoOxa5/qOmg
	 1GuZyyR6wxgyA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id DBCA840C4C;
	Sat, 12 Dec 2026 07:02:46 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 14925372
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 03:35:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0574940173
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 03:35:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ij-AJ5JzPIO9 for <u-boot@lists.u-boot-project.org>;
 Sat, 12 Dec 2026 03:35:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 3D5484007C
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=devnull+guptarud.gmail.com@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=UAPHL//+
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 3D5484007C
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 03:35:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A7447436BA;
 Sat, 12 Dec 2026 03:35:12 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id E30C01F01566;
 Sat, 12 Dec 2026 03:35:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797046512;
 bh=h6CVqm6HU0Hd8elXyPu5iKctlE//1b6NKeu9elpUae4=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=UAPHL//+BOAjaIR2C66WtissjZMb4h40/eAiuqo82UTpFs/YME3Oj2IwjBdk6Qysm
 NKGF91QgZ7vSjstjKRzeV1IWvZo0IwfpYMQHKS3A/qMM+UjiEERgcPI99HGjspWmx8
 dO6TtaVmKLGpecKQMWakm9bUui1Ie3xq8UtoVRVoSVa9Zy4fSuCbiFWZGEkEyvo5K6
 tp1r1/q9cRDROCOeTbHfVSUj98vbqld+iCaf6KuXmFx+7Rd3A2EARZwId1Hxdywmkp
 ihuMp3fkgdjHTJBO1TGCt4OwSwaw3za4H6tHm+2a4BmtKeG3CmHagvg66rhL1bi/Qm
 yMw2gDnBEQhDg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 6A5A752C37;
 Sat, 12 Dec 2026 03:35:11 +0000 (UTC)
From: Rudraksha Gupta via B4 Relay <devnull+guptarud.gmail.com@kernel.org>
Date: Fri, 11 Dec 2026 19:35:10 -0800
Subject: [PATCH 04/10] video: rockchip: dw_mipi_dsi: Fix optional D-PHY
 lookup with OF_LIVE
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-ppp-v1-4-5752d3cc0ed1@gmail.com>
References: <20261211-ppp-v1-0-5752d3cc0ed1@gmail.com>
In-Reply-To: <20261211-ppp-v1-0-5752d3cc0ed1@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Lukasz Majewski <lukma@nabladev.com>, Quentin Schulz <u-boot@0leil.net>, 
 Tom Rini <trini@konsulko.com>, Anatolij Gustschin <ag.dev.uboot@gmail.com>,
 Johan Jonker <jbx6244@gmail.com>, 
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, 
 =?utf-8?q?J=C3=A9r=C3=A9mie_Dautheribes_=28Schneider_Electric=29?=
 <jeremie.dautheribes@bootlin.com>, Marek Vasut <marex@nabladev.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Peter Robinson <pbrobinson@gmail.com>, Rudraksha Gupta <guptarud@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797046507; l=972;
 i=guptarud@gmail.com; s=20240916; h=from:subject:message-id;
 bh=FOhdISPSgFR7j8kwJhQpkg6t126++9jLseoFppoBhZ8=;
 b=SjXBqv+jA2h5Oo44qJ6ThOjc15TNh6TE9H+YQM18ZzXK7otQYTiohKSdW9YmU8DEWp64NqReW
 ECAm49P9CAYCrTexk6i0jhGd9v8orXAYV8/Mcuns4n3oWhxOiuCUr7w
X-Developer-Key: i=guptarud@gmail.com; a=ed25519;
 pk=ETrudRugWAtOpr0OhRiheQ1lXM4Kk4KGFnBySlKDi2I=
X-Endpoint-Received: by B4 Relay for guptarud@gmail.com/20240916 with
 auth_id=211
X-Original-From: Rudraksha Gupta <guptarud@gmail.com>
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Sat, 12 Dec 2026 07:02:22 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: guptarud@gmail.com
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Rudraksha Gupta <guptarud@gmail.com>

The external D-PHY is optional, but probe fails when there is none:
with OF_LIVE, generic_phy_get_by_name() returns -ENOENT, not -ENODATA,
when the node has no phy-names property. Accept both.

Signed-off-by: Rudraksha Gupta <guptarud@gmail.com>
---
 drivers/video/rockchip/dw_mipi_dsi_rockchip.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/video/rockchip/dw_mipi_dsi_rockchip.c b/drivers/video/rockchip/dw_mipi_dsi_rockchip.c
index fa512173510..b1fbfb1d689 100644
--- a/drivers/video/rockchip/dw_mipi_dsi_rockchip.c
+++ b/drivers/video/rockchip/dw_mipi_dsi_rockchip.c
@@ -843,7 +843,7 @@ static int dw_mipi_dsi_rockchip_probe(struct udevice *dev)
 	 * NULL if it's not initialized.
 	 */
 	ret = generic_phy_get_by_name(dev, "dphy", &priv->phy);
-	if (ret && ret != -ENODATA) {
+	if (ret && ret != -ENODATA && ret != -ENOENT) {
 		dev_err(dev, "failed to get mipi dphy: %d\n", ret);
 		return ret;
 	}

-- 
2.56.1


