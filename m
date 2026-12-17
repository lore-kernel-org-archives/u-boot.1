Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FECD606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 07:20:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=IVQxlKAZ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cWkO52MZ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D5DC481E92;
	Thu, 17 Dec 2026 07:20:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mo0Zko_3LiOw; Thu, 17 Dec 2026 07:20:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 30A8C82053
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797492020;
	b=FMEOZfgT9nCyUYDm+PJCnsecbqQfX6SANR0PDACLFpQYTR8FuM9Pi7OIQ3bYY71xs3Q8
	 2BkgYwBSZQn51GEPR+l8PZVmoNBXOXc1LgnyzUS6jXOb+tzn9xnCc+K0yRfu16B6rw6K2
	 2dOIANXpbU4zmG9gpessi5c2/CFzrTBOFW0HeC1gSP2vJs4DY0rhJ973GqU5+KSXAVui0
	 cy6xigo9XLm5ERJzRes1Noj+ab5s7LVAj0Itm7I6ZfwRnfiDU3yIJIj//TpiTdz5PsOCA
	 bZOO/k/gIGLaAKlG9iRlzmH7hzOktMiHOo5II1hv2A+UD/SLsRSM1xlGbByWTDtWU6Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797492020;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=H6b6QenaDzqKsat6QblIYWRCxogYPczIWbG2FC0Vdqk=;
	b=LzY2JY3vFpHzJLoW4w9YcL8mgJfQtmWd1b6YSD8xV7LUYXm7tPN4w7KS1KGj1s0cbShH
	 C8yAsc5DYEDS8eE8oxdVG/Ub6IlhcW8eja0mf+QPAt75C+F66iU2kY5orNeaLBOMghRC3
	 23kdMnnoDsIqw67e0c3RHHYx+H/0LzH1yZnwMEHTzd0Hj4i7+UT4M1SB1tqeq8D2mfs+b
	 WMWdS3zY0yAvG9PNz3ppwEcRwY7a50J8Wz5vCTwwqheGUbB6SHnZP/c6V1vDO/11wRo3a
	 eBa3aGrSKIYlt77/Nqcueff7aSsIsPaD1seJjIG4OO4RZKa2r5dCgf2ph3SXyTBZJNg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797492020;
	bh=H6b6QenaDzqKsat6QblIYWRCxogYPczIWbG2FC0Vdqk=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=IVQxlKAZp8yuPSG4qS+Hba134np7xVU8D3/zOZiMclZGGxFQ6CIzXhT7c3wRLH2uu
	 RnF0JOrlF11YjjziOB96tkjK++kKJmF9AcJNVTxwuwQQeOvGj9D4X22nv2QcRzBNuU
	 SNC0busyRwtcJmNvyrBJygvbaZLfM0RT9KtrTPjegNMy5aV03OiBm5S9ozxFw9vFZp
	 GpX82EiPsWZUlyo4ilMS2D8/c7cLwXpFJe9N1LFMBWYNmHMt1IGTeAA0clGwHSQLyh
	 M3dISB2gdoujqv2ue5JLyAaPCkljbqUdXpZIgeTkKd81HbhWkWLodyANpuonigqU5l
	 KCUqseBTGkK1w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 30A8C82053;
	Thu, 17 Dec 2026 07:20:20 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 2DA2F75E
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:20:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 2B13B40CE7
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:20:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rdMHPVZ5HeBI for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 07:20:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8002C40CAC
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=sumit.garg@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=cWkO52MZ
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8002C40CAC
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:20:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2AF7B605CE;
 Thu, 17 Dec 2026 07:20:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C06661F00936;
 Thu, 17 Dec 2026 07:20:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797492016;
 bh=H6b6QenaDzqKsat6QblIYWRCxogYPczIWbG2FC0Vdqk=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=cWkO52MZDVU21HZTblGFhABuW5ZICeZ78HzY+lXYEHH3z0Lveq4eFu+1O3b9UPpqM
 O4wUW4j+Gf4QVwqH8IH/6zNzr71AAdk3q/kVlXfq4+2xG3yTJaCyOETHzx/GBtt4Yf
 97gEDiaHDvlCOBOnhl/fndVL9fZIcOarDp9N9GH1D2TrV3TAd4w5qUynQzNju1DD6g
 mAYMLUM6/5Ew4hiFV7A6CZ6DuBPWmgvI1mSLJzVAUAL0GA/J6J5g1fW9y/uHLDzkBf
 xvTNIgZB7YBre0BLIKpSTZH1bCpIq/yseDbVGV4K2eAraMQ1HQQZ0ttay9ihMFjEZo
 9AL0PkNUa8/5g==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] interconnect: qcom: Add SA8775P driver
From: Sumit Garg <sumit.garg@kernel.org>
To: Deepak G <deepak.g10@oss.qualcomm.com>
Cc: Sumit Garg <sumit.garg@kernel.org>, u-boot-qcom@groups.io, 
 u-boot@lists.u-boot-project.org, Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Tom Rini <trini@konsulko.com>, 
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>, 
 Biswapriyo Nath <nathbappai@gmail.com>, 
 Michael Srba <Michael.Srba@seznam.cz>
In-Reply-To: <20261103-lemans-ethernet-v1-1-cb7c648e5c78@oss.qualcomm.com>
References: <20261103-lemans-ethernet-v1-1-cb7c648e5c78@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:50:09 +0530
Message-Id: <179749200969.26825.7086207633155392951.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1552;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=SlyIHKaL1Ep49/cW1qLtHFRad9gBLC/NZnK20FLA0oo=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVe3XZ2Tvv2j/0sWTZVxaatm2R7+fVO9abtFhHasX86
 mtNmifYUcrCIMbFICumyJL69du0bUL/akOtTvDAzGFlAhnCwMUpABM5nMHI8HmPOXt84rtLjeyz
 T9zr87qmdEPXceVrEXZh7/ApM9deK2P4X8tv+ERG+EvwsYvf1vVpn7yx2rb9hYTarksdu3y3ZZh
 UswIA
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

> Add the interconnect driver for the SA8775P SoC along with the
> Kconfig option and Makefile to build it and enable it in qcom_defconfig.
> 
> Taken from 3655a63f9661 ("interconnect: qcom: add a driver for sa8775p")
> 
> Signed-off-by: Deepak G <deepak.g10@oss.qualcomm.com>
>
> diff --git a/configs/qcom_defconfig b/configs/qcom_defconfig
> index e5291750aa7..38fa1fc519d 100644
> --- a/configs/qcom_defconfig
> +++ b/configs/qcom_defconfig
> @@ -94,6 +94,7 @@ CONFIG_INTERCONNECT=y
>  CONFIG_INTERCONNECT_QCOM_RPMH=y
>  CONFIG_INTERCONNECT_QCOM_SC7280=y
>  CONFIG_INTERCONNECT_QCOM_SM8650=y
> +CONFIG_INTERCONNECT_QCOM_SA8775P=y
>  CONFIG_IOMMU=y
>  CONFIG_QCOM_HYP_SMMU=y
>  CONFIG_MISC=y
> diff --git a/drivers/interconnect/qcom/Kconfig b/drivers/interconnect/qcom/Kconfig
> index 4123a1d2247..6f3f67ff1b9 100644
> --- a/drivers/interconnect/qcom/Kconfig
> +++ b/drivers/interconnect/qcom/Kconfig
> @@ -22,3 +22,9 @@ config INTERCONNECT_QCOM_SM8650
>  	depends on INTERCONNECT_QCOM_RPMH
>  	help
>  	  Enable support for the interconnect driver for the SM8650 SoC.
> +
> +config INTERCONNECT_QCOM_SA8775P

Apart from the node indexing issue reported by Vandhiadevan (the qcs8300 driver indexes
the arrays by the DT binding IDs, this one doesn't), do we really need the complete NoC
description in U-Boot? The qcs8300 driver only describes the paths U-Boot actually uses,
please trim this one likewise rather than carrying 2300+ lines of untested nodes.

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
