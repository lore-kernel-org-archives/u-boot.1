Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BEBE606A320
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 12:45:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=YWwmAMTE;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aqLGItBQ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4FFA28223B;
	Wed, 16 Dec 2026 12:45:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zkEu2CM4n5Gp; Wed, 16 Dec 2026 12:45:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 74A238221B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797425123;
	b=tZYLa8K90u/69SjJxAKZLz8K8fcr2FNQBBf5wnB/tbW/76lBfYRZ4j+OYAfoFkr+PUtO
	 YrawUlFrwtN9r1A52fE82+bjEUbYY6MRhfuwSP9Kn+VtplpBfZvu0ot5uxW8yL4dVlNPY
	 KgPUO6lTKhiri7gU4SAaUUa87f53hsRZw9u4vtU27qW2/YLiDyeNBawMxCGzyceoloZrH
	 82OrpD43n8/OL6ZKZvVUbtRbapXXbx9VpwlRqWFvc6mtpFEb82lDHT0Hs+tA0IgCUgLn2
	 aCinZSHKqIe6ZHpgNWPMRxI8E3ewe30KgUXDr+YtprPZoPuiGMdWKRlKOu600UsVKiw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797425123;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=W0PflwZNR+5UbN+y3dp0Kctnbt+PgctbPnfDypaD2Mg=;
	b=JSFQv/LT/0Fsbu7CKGW7z15SlC8+3sWW8hdYVMKd5ZAXm5JTO9qNQDBHn0g7599et5oO
	 yFmIp0D/aqjvOh4Yzfp/nCxREeMC2hHtqnAQDKzKXO1Zu2pSxD+SWZf11ZgL/QHoCMkLr
	 XhjLOLvEE/GXApACJjTgHoxjcvxjSWox1eRHrOGQ0EEo7kdASU4t/RpJ+LU5Utq6tPABG
	 isMIEUPzAqglX9MpQvGr1ia7UmItGSzXoSTTrndl3l83JXRBWtaHj4Srirh/vkGTXX/9R
	 8w8hkR14xyUVAhXzcAgMzr+Nq244ek3TDZx9eh1d68C7QL+LLl8WPwuRK1l/wrDLiBA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797425123;
	bh=W0PflwZNR+5UbN+y3dp0Kctnbt+PgctbPnfDypaD2Mg=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YWwmAMTEd3c9i7huAxeruXJMffxgYPtK6Y7hmNl/OD8+4oJ5t3FU0310QRUb8L+oo
	 lCa7ZDDB9DovE08oPrbKVDpRCAhF0fP+jC1BB+aINEuYCa8DzmxMTi7CpdkuWU+wnT
	 i6L+nRrNtFhrOkheKys8MuJfUSvX9jiSfGylCXpoER2QUgEghzrosiXn2JxSROJU30
	 5goM/FcUoILZUU3PGQSTeoqd2wG5KYgduBM1jNYuH4iPzDURCVk3M4FxgSymGpy32I
	 UixwTLnvbHPjDu8vVPDe2y6RrJvlLKAA/ijzv0hUwjAPtmV50kz9JpI8O3p3xfBX6c
	 SPw4ur0BWpM+w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 74A238221B;
	Wed, 16 Dec 2026 12:45:23 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id F32981BF
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:45:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D8E1140F91
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:45:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3e46ZSr94qWH for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 12:45:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org F12E940F70
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sumit.garg@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=aqLGItBQ
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp4.osuosl.org (Postfix) with ESMTPS id F12E940F70
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 12:45:20 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 02C8060108;
 Wed, 16 Dec 2026 12:45:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B6EC1F00936;
 Wed, 16 Dec 2026 12:45:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797425119;
 bh=W0PflwZNR+5UbN+y3dp0Kctnbt+PgctbPnfDypaD2Mg=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=aqLGItBQnMDENlffw2oJa9/esOdFfWTaJ3AW/9t6kiONWTQ6gn3wnzXquHqCLVFeN
 4frwRFl+p7em2MtpUy4f9jqWcPrAReLFGumC7ybzfx0SEjbCJmJyJvCm4DvIfhDMoZ
 MzYciKL9hmxD1SpweaxY0fct08+DdBde4XDSkwPHend6dP6RVNwOiCDAsV2trxN16X
 Ufqxy5OPe+ybLO/0E/kBchxYVF2oFCPAEGxRqF3p6uQ5W0x7T3/YdKX+/+n3cX/sca
 qYnp3yFKIhe0mNuGGgbcOHNnfjSjIyU++ik2pZU2L61V6FGK6y28Es8g7IcqkQ3U+y
 /qXpFXyH0tclg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v1] PCI: qcom: support PHY and reset GPIO in Root Port node
From: Sumit Garg <sumit.garg@kernel.org>
To: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
Cc: casey.connolly@linaro.org, neil.armstrong@linaro.org, 
 sumit.garg@kernel.org, trini@konsulko.com, u-boot-qcom@groups.io, 
 u-boot@lists.u-boot-project.org
In-Reply-To: <20261123084937.3936584-1-aswin.murugan@oss.qualcomm.com>
References: <20261123084937.3936584-1-aswin.murugan@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 18:15:14 +0530
Message-Id: <179742511415.2855751.9562670726939312621.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4649;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=AEmFfGmovupHKItrhPmRPMe8R3mz2l0xMH9llFpIOp8=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKV2u9M2SzyYevmD5+sJkeY32fPKl16/8ilTZOiFPRnf
 D32S0nxZEcpC4MYF4OsmCJL6tdv07YJ/asNtTrBAzOHlQlkCAMXpwBMxFea4a+oTv8Fi6tiPzpf
 z3dml7n3/lvOJM7KbGeWG4qn7ykvXBLB8E9zA4fQrp7M3lt1d9yCJqi5Nr6Uypu/IL3a6IV066f
 sRiYA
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-23 14:19 +0530, Aswin Murugan wrote:
> The Qualcomm PCIe DT binding moved the PHY and PERST# definitions
> from the controller node to the Root Port child node, renaming
> perst-gpios to reset-gpios.
> 
> Look for phys and reset-gpios in the Root Port node
> (device_type = "pci") and fall back to the legacy controller-node
> properties when they are not present.
> 
> Also add a remove() callback to release the PHY and reset GPIO
> resources acquired during probe, allowing the controller to be
> cleanly removed and re-probed.
> 
> Based on Linux commit a2fbecdbbb9d7 ("PCI: qcom: Add support for
> parsing the new Root Port binding") in drivers/pci/controller/
> dwc/pcie-qcom.c.
> 
> Signed-off-by: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
> ---
>  drivers/pci/pcie_dw_qcom.c | 74 +++++++++++++++++++++++++++++++++-----
>  1 file changed, 66 insertions(+), 8 deletions(-)

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

> 
> diff --git a/drivers/pci/pcie_dw_qcom.c b/drivers/pci/pcie_dw_qcom.c
> index ce6b4d97d1d..b6546d43164 100644
> --- a/drivers/pci/pcie_dw_qcom.c
> +++ b/drivers/pci/pcie_dw_qcom.c
> @@ -415,6 +415,7 @@ static const char *qcom_pcie_vregs[NUM_SUPPLIES] = {
>  static int qcom_pcie_parse_dt(struct udevice *dev)
>  {
>  	struct qcom_pcie *priv = dev_get_priv(dev);
> +	ofnode port_node;
>  	int vreg, ret;
>  
>  	priv->dw.dbi_base = dev_read_addr_name_ptr(dev, "dbi");
> @@ -435,11 +436,43 @@ static int qcom_pcie_parse_dt(struct udevice *dev)
>  
>  	dev_dbg(dev, "PARF address is 0x%p\n", priv->parf);
>  
> -	ret = gpio_request_by_name(dev, "perst-gpios", 0,
> -				   &priv->rst_gpio, GPIOD_IS_OUT);
> +	/*
> +	 * Newer DTs carry 'reset-gpios'/'phys' on the Root Port child node
> +	 * rather than on the controller node. Only -ENOENT means the DT uses
> +	 * the legacy layout; any other error is real and must not fall back.
> +	 */
> +	ret = -ENOENT;
> +	ofnode_for_each_subnode(port_node, dev_ofnode(dev)) {
> +		const char *type = ofnode_read_string(port_node, "device_type");
> +
> +		if (!type || strcmp(type, "pci"))
> +			continue;
> +
> +		ret = gpio_request_by_name_nodev(port_node, "reset-gpios", 0,
> +						 &priv->rst_gpio, GPIOD_IS_OUT);
> +		if (!ret) {
> +			ret = generic_phy_get_by_index_nodev(port_node, 0,
> +							     &priv->phy);
> +			if (ret)
> +				dm_gpio_free(dev, &priv->rst_gpio);
> +		}
> +
> +		break;
> +	}
> +
>  	if (ret) {
> -		dev_err(dev, "failed to find reset-gpios property\n");
> -		return ret;
> +		if (ret != -ENOENT) {
> +			dev_err(dev, "failed to parse root port binding (%d)\n",
> +				ret);
> +			return ret;
> +		}
> +
> +		ret = gpio_request_by_name(dev, "perst-gpios", 0,
> +					   &priv->rst_gpio, GPIOD_IS_OUT);
> +		if (ret) {
> +			dev_err(dev, "failed to find reset-gpios property\n");
> +			return ret;
> +		}
>  	}
>  
>  	ret = reset_get_bulk(dev, &priv->rsts);
> @@ -454,10 +487,12 @@ static int qcom_pcie_parse_dt(struct udevice *dev)
>  		return ret;
>  	}
>  
> -	ret = generic_phy_get_by_index(dev, 0, &priv->phy);
> -	if (ret) {
> -		dev_err(dev, "failed to get pcie phy (%d)\n", ret);
> -		return ret;
> +	if (!generic_phy_valid(&priv->phy)) {
> +		ret = generic_phy_get_by_index(dev, 0, &priv->phy);
> +		if (ret) {
> +			dev_err(dev, "failed to get pcie phy (%d)\n", ret);
> +			return ret;
> +		}
>  	}
>  
>  	for (vreg = 0; vreg < NUM_SUPPLIES; ++vreg) {
> @@ -515,6 +550,28 @@ static int qcom_pcie_probe(struct udevice *dev)
>  						priv->dw.mem.size);
>  }
>  
> +/**
> + * qcom_pcie_remove() - Release the resources acquired by qcom_pcie_probe()
> + *
> + * @dev: A pointer to the device being operated on
> + *
> + * The GPIO and PHY would otherwise stay held across a device_remove() and
> + * make a later re-probe fail to re-request them.
> + *
> + * Return: 0 on success
> + */
> +static int qcom_pcie_remove(struct udevice *dev)
> +{
> +	struct qcom_pcie *priv = dev_get_priv(dev);
> +
> +	dm_gpio_set_value(&priv->rst_gpio, 1);
> +	generic_phy_power_off(&priv->phy);
> +	generic_phy_exit(&priv->phy);
> +	dm_gpio_free(dev, &priv->rst_gpio);
> +
> +	return 0;
> +}
> +
>  static const struct dm_pci_ops qcom_pcie_ops = {
>  	.read_config	= pcie_dw_read_config,
>  	.write_config	= pcie_dw_write_config,
> @@ -547,5 +604,6 @@ U_BOOT_DRIVER(qcom_dw_pcie) = {
>  	.of_match		= qcom_pcie_ids,
>  	.ops			= &qcom_pcie_ops,
>  	.probe			= qcom_pcie_probe,
> +	.remove			= qcom_pcie_remove,
>  	.priv_auto		= sizeof(struct qcom_pcie),
>  };
> -- 
> 2.34.1
> 
> 


