Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 862BD606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 14:05:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=JFZaYT0L;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dN9O+GKl
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5F87182179;
	Wed, 16 Dec 2026 14:05:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6yI__ZYLj1tb; Wed, 16 Dec 2026 14:05:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A9D98821B0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797429909;
	b=M2Tq9287i5c8c5Ne9gOMGwNBhyv/VS5nrgRUZZ88ETa9vHX9YVxWeuFC7cBqtroHvBQI
	 +L7F8I+FHaj/KnStE7hiZwsd5kTpdeVADQwJcMKyuwuPmfnbpkRB0js5HVe4ItNpStRxR
	 xLcaTcNfIj+AgLI1dBcz50c6Sm/edPUhe9LWQT0iN2KH0LmLYqKFr+rGWuEP1DIMdSSsA
	 zn7AlP56zrIQAFLcn720jLqBEaXA6tgFJqY1wH9NkxPnGfFi9wrcTsq6FQlFTTdOl0xWt
	 9jHSCwFfOPaQ5teJ8B8FIosBLImvG1PsqSSBjCLH2y2L5PTAhktySTqOynbnYNf1o/Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797429909;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=BgVq3uuyy0qjdElZC+UzSo2WdyfpBWFAEu/Urv9UZY4=;
	b=EH1cQa0msWvBbGEGWizchlq7Ly2AuLP+qO/6L925jt/ZbS/vdrwCQ0gQVpEGoTsou+lB
	 8W3zJ+JJ1KKrQQDlUnTJZZG777GrEdHX5xEUoQEUC3JWdb21gc/DHQlj2/GGHLNIZ6MsW
	 HXcPUkK3dPJKTAfaA5UrstTdPBtpXeozzw2VZuRFUZzulCGB09IRdmQ0BnjuLlToNrpNo
	 r87QxPnYWENPbRQzhjsSo2kDU4xMx3FL3dJCa6p9vUI7VlmSeOad5LVefUOjflyB9q58n
	 X35P9Jg0lrVJ+iwJDyDdJBBP8OAYZoyr4lNh47EJZ4JWxncWSRK68c5OKmOkQqH/4fw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797429909;
	bh=BgVq3uuyy0qjdElZC+UzSo2WdyfpBWFAEu/Urv9UZY4=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JFZaYT0LEw08N32p5Okfp6Ul2dOr90UuKBo3i+TYxoOga1eO2lH8XpV2CSlF1YAxX
	 FMTcKeqv3bW/tRll/BRU2NkQdM105gbWYSlCBPU7roKqJXlwF68spV3t5xeMpaGSDC
	 8deNL62cdUkRPXlmVM+aozniamauwBYKxIw81DDJ5/dvcoxJYiHa7bVaq/s79ly/iV
	 OlpATqWY4ycGgvdsEK79DLS6ZobZhbly+12vdbqBCuPSBttSCpQK6wL0xuxrlz0kZK
	 dpcW8bqK2D3ozgaWQc6Xo2vFM47+scHo2My8aLZXu//DqzJP4k7pexS8/72ywmM+ht
	 2Dvc3vC8ftb4Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A9D98821B0;
	Wed, 16 Dec 2026 14:05:09 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 1ACF01A6
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:05:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 061D240602
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:05:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6SZYhQAELdal for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 14:05:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 50A7C40150
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=sumit.garg@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=dN9O+GKl
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 50A7C40150
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:05:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A8A76627F0;
 Wed, 16 Dec 2026 14:05:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2E9D1F00936;
 Wed, 16 Dec 2026 14:05:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797429905;
 bh=BgVq3uuyy0qjdElZC+UzSo2WdyfpBWFAEu/Urv9UZY4=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=dN9O+GKlzI8asxTC0lS8NbxE34JyRZoUdctVJR+rIhXDUzViza042EZDS4jdhI0Uw
 YFVjFl5RvijodlTIWKKFbXrlYgu1ph21DYbhfz65SDSE39u2Xs/XcDaqhFuOjkapTz
 ydjy7LgNin+kAFTSya9CwTZsLoJ9u3kzyEAvjKw7IS4E1ODx+64ftpCjudpmnRz2Yd
 f6vywV143rDV7ivWVttkXaMopLvop/TgfVC9fxE5XOQN2jDPceT8Ud5lyjBfkGlcDc
 q2+Qq53kN2HVNTICt/kZS9rM0TpGgGUeSX7c1Nd3/2Yrs/lUk7gHjEh4p1q/p26GPc
 OncmZ5fJbshXQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v7 3/9] phy: qcom: qusb2: add Shikra PHY configuration
From: Sumit Garg <sumit.garg@kernel.org>
To: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
Cc: casey.connolly@linaro.org, neil.armstrong@linaro.org, 
 sumit.garg@kernel.org, trini@konsulko.com, lukma@nabladev.com, 
 marek.vasut+usb@mailbox.org, balaji.selvanathan@oss.qualcomm.com, 
 Michael.Srba@seznam.cz, quentin.schulz@cherry.de, nikroks@mainlining.org, 
 jbx6244@gmail.com, u-boot-qcom@groups.io, u-boot@lists.u-boot-project.org
In-Reply-To: <20261207120226.3658324-4-aswin.murugan@oss.qualcomm.com>
References: <20261207120226.3658324-1-aswin.murugan@oss.qualcomm.com>
 <20261207120226.3658324-4-aswin.murugan@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 19:34:35 +0530
Message-Id: <179742987545.2855751.10964639217724936790.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1028;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=Q3ucP1CHOiSOqq+X5GZPkY3p/2jkxpiW3ijyx/OZ8FI=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVZtX/+cr2qC54pcHrC7fvHZ+p4qoo77PA5JGm+vGz7
 u8CA2P+dZSyMIhxMciKKbKkfv02bZvQv9pQqxM8MHNYmUCGMHBxCsBE3qky/LOpOtEiEuggZ3S7
 MUs1Syhkts/MDkGbHbdYTN40uHY/LWH473FLss/M0Gpr9fSiapW0MNn3yTviFyq2PHadeVrn9bJ
 IZgA=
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Add support for the "qcom,shikra-qusb2-phy" compatible by introducing
> the required PHY configuration data and binding it to the QUSB2 PHY
> driver.
> 
> This allows USB2 PHY initialization on Qualcomm Shikra platforms.
> 
> Signed-off-by: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
>
> diff --git a/drivers/phy/qcom/phy-qcom-qusb2.c b/drivers/phy/qcom/phy-qcom-qusb2.c
> index 6278171b100..f5214bffc52 100644
> --- a/drivers/phy/qcom/phy-qcom-qusb2.c
> +++ b/drivers/phy/qcom/phy-qcom-qusb2.c
> @@ -310,6 +310,18 @@ static const struct qusb2_phy_cfg qusb2_v2_phy_cfg = {
>  	.update_tune1_with_efuse = true,
>  };
>  
> +static const struct qusb2_phy_cfg shikra_phy_cfg = {
> +	.tbl = qcs615_init_tbl,
> +	.tbl_num = ARRAY_SIZE(qcs615_init_tbl),
> +	.regs = ipq6018_regs_layout,

Linux uses msm8996_regs_layout for Shikra (PORT_TEST1 at 0xb8 rather than 0x98) and doesn't
set autoresume_en at all. Please keep this consistent with Linux.

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
