Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2D9A606A337
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 08:18:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=wI13nD0G;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nbK9xL6K
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 89E4160B62;
	Thu, 17 Dec 2026 08:18:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Q1sdCcIIONDh; Thu, 17 Dec 2026 08:18:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B447760802
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797495529;
	b=TnbE52IfmgRjlZxYWL5kuEfNlMu/0bVjuTAXvn0IH1H0GUsrJX5JrwnD26Dcj89AFqk+
	 RFdA8aNBubYzx9ffox53EQahmoXM2LY4o+n20JqPm/X3fmyW4HKpglrSHayKnu8VfEbtt
	 4y0P0/3AXRp91MOeQkX7nkgzTcV6026UMjMEU2V1W7BGjSBJO+NCfWh7xuaN+OCsy++PC
	 IuAkeT9xTmzfTPeBydw2LETJnA4g2VjtGmh290ZmljHqhp2oFonmFzU8aonT3hA2PEg+P
	 IeSDmPoMOScUigbSF1rMgrKNvB0L1UjOpWg4AyNatMfY4WhPPVRzjwb9Katke6pMl7Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797495529;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=XyzlA5uew4AiA504bzDk8JXPkSZatrFPQogvGZ72Ys8=;
	b=tby9D5fJnbWmp5yS+tguaUWaLmsfnxfs69NOSVx4yvjPc5uDDI/+ZrKfmTPy/5MinM2Q
	 5B34hUwhpT3RCB4UHtSqmZ3srytrNLJ5+8uiw3arOQ1Y1XlKWMFM3D4RdNTNbaJPrrQT9
	 q79u55N9C34guguk+mus5wMKpWvATQGsWJkp2fl53ufOwSEIpJ08AK0Mo29X42gAoCsPV
	 /PQyqqpcNf8alMMfkPzYFhcDeW+vxV2MGOmG08HR6J9VtURKLRyws/LoDfQGjSNROXeXn
	 06DefsVv7uxJEvwI2+NZOgAidGxKuOIV85A+71M+5tQR+9W12ZNB7mFd83O+NONc4wg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nbK9xL6K;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797495529;
	bh=XyzlA5uew4AiA504bzDk8JXPkSZatrFPQogvGZ72Ys8=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=wI13nD0G67gr0/0u/EG93sDigQD5d85tuYxSDMXWm0itw+b4CRV9voqLHjjp0nRj2
	 fJ3Me3tdH+96+hddXWyklvy42ddeOG/NAJ/qOnfhwHzDysSZl9kLo9twvIfn+kg9AG
	 45b0u/dNcPJlmZoVyOOOWwijNm03f8nbUDfSBXek1HEsOJHjtqKwMBC6KaoDJcEnuj
	 DlCbrBbav9qURUgmzczTrfO4sYmsFsPTLrYmMsc7sjt4m71ri7P9VtYQ4FxbmcwM0/
	 0KLX7XsIiCYpyQaFFZsmFNkjGxExkG92gT5YV7cdZ1lNS3D9MAFVcptOViI0FVHjDY
	 SxTt5iv2lfZ5Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B447760802;
	Thu, 17 Dec 2026 08:18:49 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 4C281111
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:18:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3D9D760802
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:18:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0oBozvHI3kZC for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 08:18:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 677F360650
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=sumit.garg@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=nbK9xL6K
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 677F360650
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:18:47 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 033E3403AF;
 Thu, 17 Dec 2026 08:18:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 022B91F01564;
 Thu, 17 Dec 2026 08:18:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797495526;
 bh=XyzlA5uew4AiA504bzDk8JXPkSZatrFPQogvGZ72Ys8=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=nbK9xL6Kgtzno2RkjpXLzfaVpImiYDV9YgUlShYreqqYLRsDz/TPBHTiZMLU1ua2M
 zptlz2YF1mWHnciqfmV1fxp8jtGoDkamBHh0GNxMr90rRcvA/YVz+rYobC6TQzxxDp
 SHiyD4yKqok8Nw/MxSpD/gwH/4kX1SIciWO1t+32TrNEteqJBJWWvicjJEy8qu8fGe
 X1Q6N/nQ/o+vzXO98xZmvoBYtl70Egvq95jNXlWylZN9r9vCsiLoMR3JhAE8H8kUk4
 +R+H7FUPuWspMIe2Di1LhDSIC2XznI4Z327mDeSt272DrH5hKAtvJeCwqtVzTT3F3m
 Fcc0j2aGKqNmg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 1/6] clk: qcom: add SM8750 GCC, TCSR, and RPMh clock
 support
From: Sumit Garg <sumit.garg@kernel.org>
To: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Cc: Sumit Garg <sumit.garg@kernel.org>, u-boot@lists.u-boot-project.org, 
 u-boot-qcom@groups.io, Tom Rini <trini@konsulko.com>, 
 Lukasz Majewski <lukma@nabladev.com>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Marek Vasut <marek.vasut+usb@mailbox.org>
In-Reply-To: <20261206-qcom-sm8750-support-v1-1-097c8842f1c5@gmail.com>
References: <20261206-qcom-sm8750-support-v1-0-097c8842f1c5@gmail.com>
 <20261206-qcom-sm8750-support-v1-1-097c8842f1c5@gmail.com>
Date: Thu, 17 Dec 2026 13:48:39 +0530
Message-Id: <179749551947.26825.488908647461816293.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2855;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=pOSFkFwZLvqMxvavgDQ5XgaQf/t6djZwKoBH5Ehbt8A=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVZz3qflpsNjVZRZL7m53ZzQ18Sa5bbn/zMWUL+q1ow
 fXrwYonHaUsDGJcDLJiiiypX79N2yb0rzbU6gQPzBxWJpAhDFycAjARzwuMDAdWWLrnNnuGJO74
 o7W5LD3+sjaTKG/U0YtTL60xfB2s68HI8FD9TuyzjRcNLp/aUjBFpPWkVLy7Ulpcp3fJ3js8lY8
 bGAE=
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

> Add Qualcomm SM8750 GCC, TCSRCC, and RPMh clock support using the
> register offsets and frequency tables from mainline Linux
> drivers/clk/qcom/gcc-sm8750.c, tcsrcc-sm8750.c, and clk-rpmh.c.
> 
> This covers USB3, UFS, QUPv3, SDCC2, and PCIe branches, resets, GDSCs,
> TCSR clock reference gates, and the divided-by-2 RPMh CXO clock.
> 
> Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
>
> diff --git a/drivers/clk/qcom/Kconfig b/drivers/clk/qcom/Kconfig
> index 0d8f5028a4e..739ccda87d2 100644
> --- a/drivers/clk/qcom/Kconfig
> +++ b/drivers/clk/qcom/Kconfig
> @@ -178,6 +178,15 @@ config CLK_QCOM_SM8650
>  	  on the Snapdragon SM8650 SoC. This driver supports the clocks
>  	  and resets exposed by the GCC hardware block.
>  
> +config CLK_QCOM_SM8750
> +	bool "Qualcomm SM8750 GCC"
> +	select CLK_QCOM
> +	select CLK_QCOM_RPMH
> +	help
> +	  Say Y here to enable support for the Global Clock Controller
> +	  on the Snapdragon SM8750 SoC. This driver supports the clocks
> +	  and resets exposed by the GCC hardware block.
> +
>  config CLK_QCOM_SC7180
>  	bool "Qualcomm SC7180 GCC"
>  	select CLK_QCOM
> diff --git a/drivers/clk/qcom/Makefile b/drivers/clk/qcom/Makefile
> index 73cafc3f938..0771781a191 100644
> --- a/drivers/clk/qcom/Makefile
> +++ b/drivers/clk/qcom/Makefile
> @@ -26,4 +26,5 @@ obj-$(CONFIG_CLK_QCOM_SM8150) += clock-sm8150.o
>  obj-$(CONFIG_CLK_QCOM_SM8250) += clock-sm8250.o
>  obj-$(CONFIG_CLK_QCOM_SM8550) += clock-sm8550.o
>  obj-$(CONFIG_CLK_QCOM_SM8650) += clock-sm8650.o
> +obj-$(CONFIG_CLK_QCOM_SM8750) += clock-sm8750.o
>  obj-$(CONFIG_CLK_QCOM_X1E80100) += clock-x1e80100.o
> diff --git a/drivers/clk/qcom/clock-rpmh.c b/drivers/clk/qcom/clock-rpmh.c
> index 5d01b482fc3..d27b08079be 100644
> --- a/drivers/clk/qcom/clock-rpmh.c
> +++ b/drivers/clk/qcom/clock-rpmh.c
> @@ -50,6 +50,7 @@ static const struct udevice_id qcom_rpmh_clk_ids[] = {
>  	{ .compatible = "qcom,sc7280-rpmh-clk", .data = TCXO_DIV2_RATE },
>  	{ .compatible = "qcom,sm8550-rpmh-clk", .data = TCXO_DIV2_RATE },
>  	{ .compatible = "qcom,sm8650-rpmh-clk", .data = TCXO_DIV2_RATE },
> +	{ .compatible = "qcom,sm8750-rpmh-clk", .data = TCXO_DIV2_RATE },
>  	{ }
>  };
>  
> diff --git a/drivers/clk/qcom/clock-sm8750.c b/drivers/clk/qcom/clock-sm8750.c
> new file mode 100644
> index 00000000000..f329c3523bf
> --- /dev/null
> +++ b/drivers/clk/qcom/clock-sm8750.c
> @@ -0,0 +1,361 @@
> +// SPDX-License-Identifier: BSD-3-Clause

The Linux gcc-sm8750.c driver this is ported from is licensed as (GPL-2.0-only OR
BSD-2-Clause), so please keep the same license here rather than BSD-3-Clause.

Also, please use GATE_CLK_POLLED() for the branches which have a CBCR halt bit, as done
for the other recent SoCs.

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
