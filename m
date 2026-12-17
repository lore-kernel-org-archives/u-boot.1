Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A38F3606A329
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 07:08:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=hDQuxhUe;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D6uEqTxC
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 774F860802;
	Thu, 17 Dec 2026 07:08:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7joeILBhJL80; Thu, 17 Dec 2026 07:08:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C16DA60B2D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797491319;
	b=DDIgiTNGeKPLCGNhrlBchE+HQRRhZYLD10tVrktowXDMDNFJc4G7QCCEkwyNwpWnLiOr
	 7uUXHBq09/92X7ekh11zvlUSziAtgA1/8xS+amTNnUrQYoIz4/mykJD0OG8/kAmY7LtSY
	 Y4JreFKYHceBiloy7z4wjhF7wt7UNGRjt6dYEnlC1IFBto1bf5zmfwirTGW9X25aCwHQQ
	 lHvLRmjb4UrKVUHDNyzzLOZe37E3Xq00yaPnApTHpNJO0FYo6AHKvaU4xth/AhVSsKt8O
	 wxLqjxPu26g1PtzdvnSCDN+oeDA3OhanbApxjF7DONWgdg55+6PnPuL69vSQWhsLPYw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797491319;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=kkTNsTdGU69hUEIziTmzwD3dRubKqvp2XzXageKf3nM=;
	b=HdJ/iXOnNRCQI8kpxc0H6knsN28b8D+XR7tBv4DJuRmFj8ITFMUKm6PgKLLAhfTBspOJ
	 JBMjTIF7+bjHmJVEPePac6YxSVr3mB1dQ3OVTFpMFdUohBUmEZECL03JODVROy8KIeWXj
	 YPyhr3ABuQvWeaGno7xXDRsyctL6a56teI3/KRyE+yBC2QO9OPxml/1BC7m8HcOBqsFEu
	 BC1bgmZtOnS48XYtCbE7x4QMpD/TY4wWNBCn2rKbJfSzbYPz68U5bPCT7Uhu8lOqY4scE
	 BCArIDyxJMhQGIHM6Hu1NFPYeCNU3BR+YG6L4Lr6s/UAhIRyrJXoY9pILVM4/zib5IQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797491319;
	bh=kkTNsTdGU69hUEIziTmzwD3dRubKqvp2XzXageKf3nM=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=hDQuxhUe1024+q84rbVznTg8JAnmcSzFV4It3jnxdOCq9dACVdED6mGZgXtztxEzP
	 FDX//TammU2U6eaGEVGarz8dunfjeo/gzS90n4as53j/qxdyxP7iVaaQ7kbl0/2SmL
	 ZYAoiVgoOr2n6TE6p+G3OTVE2Qaa5+akgQLrKYNGSFinO8xHz4jhI2/T2bs2nuQIrs
	 RLSOoB3ABoY3qusKLqMrOKxT5mAGb/GX9DixvFI1YhbN95uzwjufqptiB95Kcby2fh
	 pM+oA4bkpJ+k3LK4cWK3ZDWiQ67jD9ZJr8gKDhjvICWFeGFSeBCjxaZi8rFEY3co2Z
	 0s8MhfjfpVXhA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C16DA60B2D;
	Thu, 17 Dec 2026 07:08:39 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id E35B9105
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:08:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E066F8206C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:08:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BFNOn0Tq31fQ for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 07:08:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2F14782064
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sumit.garg@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=D6uEqTxC
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2F14782064
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:08:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 642A360CE6;
 Thu, 17 Dec 2026 07:08:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C21121F00936;
 Thu, 17 Dec 2026 07:08:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797491315;
 bh=kkTNsTdGU69hUEIziTmzwD3dRubKqvp2XzXageKf3nM=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=D6uEqTxCJsnIW58MfWgcN1sXAFyFEYaEeh2bMXBZ6WCe/yXr/I/mDyEZvS/+PisG7
 SIBgY13eVJ0fEawGfkYXBnCovqbvYkSU+30EJyZ5vpOdCt9GCatSV6F5vnPOVOBgUe
 KNXf4HK5gTfRx8D8D9biSc2Bv9LyecBTLz9JU8lESvaEhVSNJde9UZC9e6kfILEdPm
 XPahygDUQWGOZ0u9n1FSBUBwk4f+/CL6Lohonh91iwCQKrB7LTO2P6kBF09z1JGl0p
 qT/P2/58TK37DLxcXxxV+isnKPzcVQ37/LxPd2p0+qXdRbS2r0I/epBL/5doJ/q1Yl
 O5mNL9uWo9B/A==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] dts: monaco-evk-u-boot: keep vreg_l8a always-on
From: Sumit Garg <sumit.garg@kernel.org>
To: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Cc: u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
In-Reply-To: <20261021-rpmh-regulator-refcount-v1-1-c9cbcc71d6a8@oss.qualcomm.com>
References: <20261021-rpmh-regulator-refcount-v1-1-c9cbcc71d6a8@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:38:29 +0530
Message-Id: <179749130964.26825.7315733431711097041.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1598;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=a8L2DYrDBIeSRhBPDvkntkqjUh2ic2aea0STqA93ZAY=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVuwoDZ95cXM5jr/7JsWy12Nqtv+Y9m5yb0NHONK+8w
 G9j3cS2jlIWBjEuBlkxRZbUr9+mbRP6VxtqdYIHZg4rE8gQBi5OAZiIAgcjw/r1ml9vv/n8pOm4
 6OTjr59oqchYrmL4yLxcMSb91sLHWkyMDK/frPzGYFd2JdbQ2Kqu+OWWdym3MngYKzNPFXluKON
 nZQIA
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

> vreg_l8a supplies both UFS (ufs_mem_hc vcc-supply) and eMMC (sdhc_1
> vmmc-supply) in Monaco-evk. mmc_power_cycle() calls mmc_power_off()
> before mmc_power_on(), so the first thing eMMC init does is a disable
> that was never paired with an enable from the eMMC. Even with UFS
> holding its own vote on the rail, that disable takes the RPMh
> regulator use count from one to zero and the rail drops while the UFS
> link is up. Every UFS command after that fails with OCS errors and
> UTP timeouts.
> 
> A use count cannot tell which consumer a disable belongs to, so it does
> not help here. Mark the rail always-on in the U-Boot dtsi instead, so
> regulator_set_enable() rejects the disable.
> 
> Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
>
> diff --git a/arch/arm/dts/monaco-evk-u-boot.dtsi b/arch/arm/dts/monaco-evk-u-boot.dtsi
> new file mode 100644
> index 00000000000..e2b636f46a0
> --- /dev/null
> +++ b/arch/arm/dts/monaco-evk-u-boot.dtsi
> @@ -0,0 +1,8 @@
> +// SPDX-License-Identifier: BSD-3-Clause
> +/*
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + */
> +
> +&vreg_l8a {
> +	regulator-always-on;

This rather looks like a generic problem: any board with a rail shared between eMMC and
another consumer would hit the same, since mmc_power_cycle() disables a regulator it never
enabled. Shouldn't we rather fix that in the MMC core or by adding enable counting in the
regulator uclass, instead of working around it per board in DT?

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
