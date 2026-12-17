Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0724606A337
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 07:33:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=bsRkeXlb;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G9LmMg6Y
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9EBDF813F5;
	Thu, 17 Dec 2026 07:33:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jp5Fj3CJIeeB; Thu, 17 Dec 2026 07:33:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E55DE8129D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797492808;
	b=V4UWf3JSIA4/upcal3nck4z/EyWqyaU1p8TXD6bF2ieLZhwahE3dSVC27cVzRSuEkFh9
	 U06EZbyrQPamgFKNbD+3MI3zoSUhFudWbbjB2s8h2DKqKTQjm4zndYAwl3DXknDOnNWhE
	 WAdP9HI0edjSczofltfZrIy0Ofu/UdZUGKBEWylXnwuCspvbBzjN9f0d0Q2sa0qLrFE4b
	 u7XGx3QfW3KgbvHLNaXEnY+V+qQL8aCLqkOSCmpQ1G3+Ipo6xPpvJkz1pQiZjmRUanreS
	 sNRWGSvE27SKcJPYcb18snnOfGCHXdr8hum2d18xkJ7JWaJMSxCCpbr06vpdEfqIdsQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797492808;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=mdbcw79Uu+2yYBuLR/v0L/6kFQsuqSoEtF+GCzULtEs=;
	b=qcxiOSABxm1X0Bc+jFXCM1HI7L5llPx7dbidSdgUYDP8JjsYHfToPLoamb0Fgdtl0SqF
	 7w3ZrxD8U+Tg0JUFrZDrZBuVhyjHzEC3DpG9atpurpJ6oQzsTie2nECIZ3yK7wHB1q4oK
	 WxLoECayzLvEvuSXZm4G2eSugzf4tdkZNMfGpKYjkznG2/OGYvV0Jhdq0wRh02D+mmfP5
	 1jIrE6R5qOty17tFBSX5ACJiE++M4eINkkpzX6gqV21V3IrUVcoLm3venAVLOPVvPVDFy
	 Pa9/2TeGsb9P333o4oOa9FyHAgEh4bwHAmFnupOKCGvsN14Det05rpny/nufK+dxr4g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797492808;
	bh=mdbcw79Uu+2yYBuLR/v0L/6kFQsuqSoEtF+GCzULtEs=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=bsRkeXlbLbmPeMAp858yE4vLIhPmvImjb+cqjPsQZJ2t971IKFENalKNHK5ApSGS3
	 VhJXhah9gqFq9gnOJCECJaRZRQsHJrdtM4F/hpXceb42rZgfzweHRlddyPZqshyZir
	 PyxXfzt2rM+yCZqYF1D3ebN1Q3YBwlSPd1gCZvc06lhoG2K3xpM89/XRpYGPC0oS6P
	 i38+7EGpk/3B56DRap8t7FiOnfF5oLCEL/pDoXWH03sP3YgW40PX9tPv7pVS4Z5oqI
	 z76Ri4CHKC/dvWQhaAtR4P9ndj6zgOFA+JrvMSqLFiGxuOrOHKzHPvUAV1W4odrG7B
	 c/upTG5ZESt6g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E55DE8129D;
	Thu, 17 Dec 2026 07:33:27 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 4270F25C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:33:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 2901240201
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:33:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ahpZQl4WO-nZ for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 07:33:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 4E148400BA
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=sumit.garg@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=G9LmMg6Y
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 4E148400BA
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:33:24 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9C8A243F20;
 Thu, 17 Dec 2026 07:33:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C0AFD1F00936;
 Thu, 17 Dec 2026 07:33:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797492804;
 bh=mdbcw79Uu+2yYBuLR/v0L/6kFQsuqSoEtF+GCzULtEs=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=G9LmMg6YSN+vtWgCtD4WYXKc3PzEDo8C0/9wcXd9KlhmUSYgT8axajwHUwXYxxG0Z
 UgJF4NWBvP+HweLY21ja0rICUaLSj5cifSy3iDNLmznje4XALeQSm4Mwks0Eu4G6v4
 ik/p8lPa7w989Vebp0utqqrr2UER1fbZZo0ao3Js5Xvvvp2H+ANoHbA8h6AFtvsIzQ
 QilR6wjKD+2rUNd2cUjTWvw0rwO2I/6iJ8CMln63g66kigieRL55zVJQGdlLtxvJO1
 GB65qCcVtbryrFvWQ0VYxr7MbBHNqD30cG4IropFT1QwBtW2pn3VZ5CwyfMq/HnvmK
 Pa7OwPYNiEZUw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v1] pci: pcie_dw_qcom: fix BDF-to-SID table never
 getting programmed
From: Sumit Garg <sumit.garg@kernel.org>
To: Sumit Singh Dhami <sumit.dhami@oss.qualcomm.com>
Cc: neil.armstrong@linaro.org, casey.connolly@linaro.org, 
 sumit.garg@kernel.org, trini@konsulko.com, senthilkumar.l@oss.qualcomm.com, 
 marek.vasut+renesas@mailbox.org, u-boot-qcom@groups.io, 
 u-boot@lists.u-boot-project.org
In-Reply-To: <20261104162419.1243471-1-sumit.dhami@oss.qualcomm.com>
References: <20261104162419.1243471-1-sumit.dhami@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 13:03:17 +0530
Message-Id: <179749279792.26825.9619939984895434594.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1412;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=TX3RjlQbVIx2wGUTkxkfY2lxi/YlZUU4xeAgo5wCFxY=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVJzh8j0vsnfny2n2rmvNpFdK2XLfmbxd5e5rjmnUTr
 zyLssmqjlIWBjEuBlkxRZbUr9+mbRP6VxtqdYIHZg4rE8gQBi5OAbjIX4Z/quwfl/i+8/tavPxs
 aeaGo33nTNKnJ9a8vv5qUtY/4/RtBxkZVi7eZ/Eutrqcda7m5MrdHVvP1yzemdh06fib7d/1LN9
 7cAAA
X-Developer-Key: i=sumit.garg@oss.qualcomm.com; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> qcom_pcie_probe() does not set priv->ops, so the of_match table's
> per-SoC config_sid() callback is not invoked by qcom_pcie_init_port().
> As a result, the RC's BDF-to-SID table remains unprogrammed and every
> endpoint's DMA is tagged with SID 0 instead of the SID from its own
> iommu-map entry, causing intermittent DMA failures on SMMU configs
> that fault unmatched streams (USFCFG=1).
> 
> Set priv->ops from the of_match .data via dev_get_driver_data(), as
> the qcom_pcie_ids[] table already intends.
> 
> Signed-off-by: Senthilkumar <senthilkumar.l@oss.qualcomm.com>
> Signed-off-by: Sumit Singh Dhami <sumit.dhami@oss.qualcomm.com>
>
> diff --git a/drivers/pci/pcie_dw_qcom.c b/drivers/pci/pcie_dw_qcom.c
> index ce6b4d97d1d..dd69d8b99da 100644
> --- a/drivers/pci/pcie_dw_qcom.c
> +++ b/drivers/pci/pcie_dw_qcom.c
> @@ -489,6 +489,9 @@ static int qcom_pcie_probe(struct udevice *dev)
>  	priv->dw.first_busno = dev_seq(dev);
>  	priv->dw.dev = dev;
>  
> +	/* Wire up the per-SoC ops so qcom_pcie_init_port() can call config_sid() */
> +	priv->ops = (struct qcom_pcie_ops *)dev_get_driver_data(dev);

The ops tables are const, so rather make priv->ops a const pointer instead of casting the
const away here.

Also this needs a Fixes tag:

Fixes: 5b7ec7fb443 ("pci: Add support for Qualcomm PCIe controller")

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
