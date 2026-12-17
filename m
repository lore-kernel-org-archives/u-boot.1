Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9091606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 07:31:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=P/d3IqWY;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mqv19Xs6
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id AEEED60AE3;
	Thu, 17 Dec 2026 07:31:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2RdwNT3Id2BX; Thu, 17 Dec 2026 07:31:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org F1EB260B2D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797492683;
	b=ciPJRdBUqkH0j7bKa57VqsrjzRCW5z1ebjhWsXeF1HPMB7tdx+g7K5Q6puFTuTxzOjXf
	 pFhTSf+2XoiBkcPE/PAxiwNebOkxjk1nTlvxDm4OW3f9UR+B1dujxZuzA/pxFVlhF2Qn9
	 ufM9BE3FQ4PIccWf5NwnQJLQX2Rp1DvjEm9X/WXKTG3xa4N3KC79uQin0XSjwclfXrb9A
	 JmZbJvOphK6YG+JRSNXLMtgGlcVswwQQXnv8oGoJM/lfeKfDnvBC3JZ0DSRjGUkQXk0bs
	 GCvUQNFr6HdLKXVspTAwSEOre2/T+ETKoCgHmPH2CAdryZny57KikriJWNMfIP8Qd9Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797492683;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=p/NbezG0poXpbQtRjjY8mLpt3wCtyejzocequ0cpPp8=;
	b=BtlqGWwksKtzYotcQzvlRpecG5owVF/unEGdGqXBW6ZwPX9zpiOhwS0dxrmK7yEgxhWP
	 yf/pBDRJRFRFhlkjTj2SMPPkkd8ftrvlZCMlJOixdmTiT3l2t9rNUir7zVN55SCFF24yz
	 ZoI7tGSz2TyGg8mD0ZKsxqdaQ1rqA8rYzc/n+K0JM7YmvQXrxiVKh4SXVHVS+PSWeMXPr
	 YIGC+dtD9WVrTuzA42FT1SOYhM38EYkOjJAQ+GbStBccgzaVjGkItSRwakwPRKJwA0M7b
	 MENuWzN7uvoFG2XrY7nxJOKy26zPoV64UBspkC/RQa+HBxvI78GAwF4880knr94Swqw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mqv19Xs6;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797492683;
	bh=p/NbezG0poXpbQtRjjY8mLpt3wCtyejzocequ0cpPp8=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=P/d3IqWY+yFhO8+8DVpI7voiweIzaF0SfqsBfjfsYdiMX7rdGn3JBGpzIrILLNPFR
	 CyPkLdr0txig3PJS4pLSoysUi7AHDTuZHsUO7IJ9Cz8me0CCh1yGEQvH7phEow2O9c
	 OETWO/bTzdNpfAYt6d+JSVUUWkPPyORrNSN3Du5fPkU11ytJ+nDCRK5kopNMzZZn3p
	 QcMoug8CgfshJemafklILyl/Jf3zkSCIPSQCAEvfQMaa+QmPV0OufSb3pMG6xA1aoK
	 aUAsejqrj/rtMiLGKoygphPZTOxKsf6b4k6b2AWwzABtajkHLlooulFmRYrQzKze3n
	 fvNwB79mXnoEw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id F1EB260B2D;
	Thu, 17 Dec 2026 07:31:22 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 67BCA105
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:31:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 5A06060B2D
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:31:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2OX18WFqC05m for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 07:31:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org AA01560AE3
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=sumit.garg@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=Mqv19Xs6
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id AA01560AE3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:31:20 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C061142EAC;
 Thu, 17 Dec 2026 07:31:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A033A1F00936;
 Thu, 17 Dec 2026 07:31:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797492679;
 bh=p/NbezG0poXpbQtRjjY8mLpt3wCtyejzocequ0cpPp8=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=Mqv19Xs696r90gPYqbx8LPDlVdSDQ9fmbZUYuC4jEfHHS0gFTitLSf4sNQL0d0jIw
 WZnakc3nhAfcOyf0fiXSgz0ODPjUunhM9Olus/mo7bDQNiAFcoSF3MaBoiSw3ztd2J
 mQQXyWe2DA4UQ/EY3f4ePp4nflVnuDt2ghO13Gz+MyJ7Id8by/++BNGi8stKlgpnMD
 P1GDMfR28AQgwRBYPDQztvIELXZHnghlOuWydNQR7OiJl1XhSt2mT9ufPJ/oLGu/ae
 erz+Hf7pWCgD8GywUYwITfUyY18J1+jxgb+R0SBIMGYlz2gTVbD/y1i0Dhj9Fkl1T8
 KTvYIN4lNfBbw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v1] pci: pcie_dw_qcom: fix clock/power-domain bring-up
 ordering
From: Sumit Garg <sumit.garg@kernel.org>
To: Sumit Singh Dhami <sumit.dhami@oss.qualcomm.com>
Cc: neil.armstrong@linaro.org, casey.connolly@linaro.org, 
 sumit.garg@kernel.org, trini@konsulko.com, senthilkumar.l@oss.qualcomm.com, 
 marek.vasut+renesas@mailbox.org, u-boot-qcom@groups.io, 
 u-boot@lists.u-boot-project.org
In-Reply-To: <20261104162626.1244225-1-sumit.dhami@oss.qualcomm.com>
References: <20261104162626.1244225-1-sumit.dhami@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 13:01:08 +0530
Message-Id: <179749266801.26825.16591318360432290358.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2324;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=ps2S64OVVmgiCGfPe9DQj+Y9gxJwGyFnOaVr8sODywg=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKV+/fH8Z1Yp3dRaU2l3dajyxgXVQssa28V1Hh/I2uZ5
 ZKK6s7DHaUsDGJcDLJiiiypX79N2yb0rzbU6gQPzBxWJpAhDFycAjCR6fcZ/tcek7v8ZWXGx+DL
 x6+xnA5kW//Sy/VIgbfVvTNecoI9ywQY/ulsMl0pXfDtYc7zGylaCUluVs5lb3xf7ao2Kb+3sK1
 +LRsA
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

> Two probe-ordering issues in qcom_pcie_parse_dt():
> 
> 	- clk_get_bulk() aborts and releases everything already
> 	  fetched as soon as one clock (e.g. a not-yet-registered
> 	  PHY pipe clock) fails to resolve, even clocks needed earlier
> 	  such as ones gating PARF access.
> 
> 	- The power domain may not be enabled yet via driver model
> 	  auto-enable, and PARF access while it is off aborts.

Remove the redundant commit message indentation here.

> 
> Instead, fetch each clock individually, tolerating -ENODEV/-ENOENT
> for clocks enabled later by their own provider, and explicitly turn
> the power domain on before any PARF access.
> 
> Signed-off-by: Senthilkumar <senthilkumar.l@oss.qualcomm.com>
> Signed-off-by: Sumit Singh Dhami <sumit.dhami@oss.qualcomm.com>
>
> diff --git a/drivers/pci/pcie_dw_qcom.c b/drivers/pci/pcie_dw_qcom.c
> index ce6b4d97d1d..863bc601f49 100644
> --- a/drivers/pci/pcie_dw_qcom.c
> +++ b/drivers/pci/pcie_dw_qcom.c
> @@ -13,6 +13,7 @@
>  #include <asm/io.h>
>  #include <asm-generic/gpio.h>
>  #include <dm/device_compat.h>
> +#include <dm/devres.h>
>  #include <linux/iopoll.h>
>  #include <linux/delay.h>
>  #include <linux/log2.h>
> @@ -415,6 +416,7 @@ static const char *qcom_pcie_vregs[NUM_SUPPLIES] = {
>  static int qcom_pcie_parse_dt(struct udevice *dev)
>  {
>  	struct qcom_pcie *priv = dev_get_priv(dev);
> +	struct power_domain pd;
>  	int vreg, ret;
>  
>  	priv->dw.dbi_base = dev_read_addr_name_ptr(dev, "dbi");
> @@ -448,10 +450,43 @@ static int qcom_pcie_parse_dt(struct udevice *dev)
>  		return ret;
>  	}
>  
> -	ret = clk_get_bulk(dev, &priv->clks);
> -	if (ret) {
> -		dev_err(dev, "failed to get clocks (%d)\n", ret);
> -		return ret;
> +	/*
> +	 * clk_get_bulk() aborts on the first unresolved clock (e.g.
> +	 * a not-yet-registered PHY pipe clock), dropping clocks
> +	 * fetched earlier too. Instead, fetch one clock at a time,
> +	 * skipping ones not yet available (-ENODEV/-ENOENT), which
> +	 * are expected to be enabled by their own provider later.
> +	 */
> +	int count = dev_count_phandle_with_args(dev, "clocks",
> +						"#clock-cells", 0);
> +	int idx;

Move the variables declaration to the beginning of the function.

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
