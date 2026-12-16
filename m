Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 896D2606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 13:08:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=jhCCWGWz;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SAphF9kD
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 622F660E79;
	Wed, 16 Dec 2026 13:08:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id buBV3y7Md__G; Wed, 16 Dec 2026 13:08:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3143460A8E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797426485;
	b=mBsQ5NziMA1P4hW/LRgn+7Dux7pG2g8+sHhxk5fRX5G5Qo/1xrIzEcVJvn735mhV+xQL
	 7ZXp2OKTm8GBQ5LW6o0lXSRyklTGcVT59ly1E+UQGA6I0hKzcL9hGD4/abZey6tPoDmil
	 s0c9bfybM/OA/rvicBwQdCz6nDladN8zj4Fh7KLtm5duNA3TkznIEBJPLP9QAYvPVwZqQ
	 Sc8XPufFmFhuct7p0gm88B/wcpBsZ89pu5GlNlUT6fKo0p7WdKgMXo9XmF11UyDpmYvJx
	 5ghlj9u1GgJhv/Yrov1jkJiSek6ecBz0pxxCcS1G4x5pd3ZgVjZBM/NZKJ3WqHGjtrg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797426485;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=3hXXOY1LivnHB+Wj3VQ9xTPakhVLz538z9QOk0so3Fo=;
	b=Q+9JPQ/lcCwAvXeU5SnO3QW/QEqLsq7GvIVb/JYD49ptYk0VRpaqQiCw8bX41PVuPimK
	 +u054fOq/1I/GvjxRHMD0ykI2lvdw9CUGo9a4ltt+094Q0IBm/rORFh/ZUFd9o24XNpFx
	 IGiqWujqQGfxbQsEqK6ood/hmmyXBKX399mO1zRk20/jYCvtOR0mF7llk1/oN92m0d7vr
	 9aHsMZHGwtxUcWTPM/JUjNC13iAdnXh5SDqZ4Q50TcvSjps+LQhcfxclgm9lkLK1Jb7k7
	 sK9mLIdr6z8gS5i3P7iOBMGXWkmbCqVc0dE94g/GP71Q174HnR0Q6TlGh/nG4sVTiwQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797426485;
	bh=3hXXOY1LivnHB+Wj3VQ9xTPakhVLz538z9QOk0so3Fo=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jhCCWGWzDiq/t3dQbN/vkvoh0ns+y5Ov1/4055/vE2OYGpuD2CPHq09T8iQ11eb+i
	 f5qsNXrsTTFGz066ErSbAaTxIQ1WkToWQGwP82epC1ykQnrbGuF2z2TpZurHGKp1Tu
	 XJK1PGVeE8bLs21MMH3LlQNgjnJJcL7pyDxM4O7Zld+fuiI4WdmmJLL10GflRli+d0
	 hzX3wefoggnWu0yWXkuiJLqIyKk4KxfdGEOB8vhuj72cgqA7e4AAMk1LJ2IDTDuzI7
	 G+x2Z8OL2IyBYJjfwd7o8zhnvPN2dZ2H7E50j0kZehzmKJDyIYLmch5pRZUcXqmoyB
	 yqXxYnEC7C/pQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3143460A8E;
	Wed, 16 Dec 2026 13:08:05 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 03C8B1BF
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 13:08:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id DDD6D40FFF
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 13:08:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JtSUV0KW75Yo for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 13:08:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C40C140FDD
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sumit.garg@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=SAphF9kD
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C40C140FDD
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 13:08:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1C2DD447E8;
 Wed, 16 Dec 2026 13:08:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BD141F00936;
 Wed, 16 Dec 2026 13:07:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797426482;
 bh=3hXXOY1LivnHB+Wj3VQ9xTPakhVLz538z9QOk0so3Fo=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=SAphF9kD3QCsvA2zRUmK3eLVpNUdRr3MF1g2eA9rLGwNhpGKu9b6ynzfpAcdb0Uas
 fB2Z40iuRuVpWHsSDK+ZMpnEpi+sjZ7iMr8Aofkttco8+2NwADyPk9ijkE6uf+u7G/
 u1gkSuKNMImbtvYz3pBJvV+DO6mzxc+oSl8GnlOq4WXutz4sZd+IO7+O49knDFnJB6
 Q2XqNWKPc09cpf7sB+9nB9UvsuotK3uU8LHla0u0RKUm53FmVxPoHwC9Eg1pvVrmZL
 LGrRIkFbvnLdNQgPm4xeA2z4K0+x2SVl2DKoYTNPhy9puaaunamnd0ckJCSKnsxuSJ
 hu38kWyUfzx8w==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 4/5] net: dwc_eth_qos: qcom: add SA8775P support
From: Sumit Garg <sumit.garg@kernel.org>
To: Manikanta Mylavarapu <manikanta.mylavarapu@oss.qualcomm.com>
Cc: trini@konsulko.com, lukma@nabladev.com, jerome.forissier@arm.com, 
 casey.connolly@linaro.org, neil.armstrong@linaro.org, sumit.garg@kernel.org, 
 varadarajan.narayanan@oss.qualcomm.com, balaji.selvanathan@oss.qualcomm.com, 
 aswin.murugan@oss.qualcomm.com, royzah@gmail.com, 
 deepak.g10@oss.qualcomm.com, dlechner@baylibre.com, 3305708832@qq.com, 
 macpaul.lin@mediatek.com, jstephan@baylibre.com, jbx6244@gmail.com, 
 dlan@kernel.org, anshuld@ti.com, u-boot@lists.u-boot-project.org, 
 u-boot-qcom@groups.io, kelam@qti.qualcomm.com, gpotnuru@qti.qualcomm.com
In-Reply-To: <20261124090210.2560500-5-mmanikan@qti.qualcomm.com>
References: <20261124090210.2560500-1-mmanikan@qti.qualcomm.com>
 <20261124090210.2560500-5-mmanikan@qti.qualcomm.com>
Date: Wed, 16 Dec 2026 18:37:51 +0530
Message-Id: <179742647151.2855751.5117088506223081232.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=12743;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=fAz1UrcwtAxjTdnzLBlvjBQkVfoMfUJzvY6Hjukl5ok=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVejUTttkEzGl6wakj9PMw37PAQ9fXrzt8OzEx99O+O
 VwidyO3d5SyMIhxMciKKbKkfv02bZvQv9pQqxM8MHNYmUCGMHBxCsBEerczMqzKZWhlr1+hvPlE
 3eP+V6WLeLdsu+JuWP1mu0Bo8LJz31IZGTrWajy/uiqguUr+TtI+mZT2i89z0mc6ffz+8nbc09i
 zfcwA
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

On 2026-11-24 14:32 +0530, Manikanta Mylavarapu wrote:
> From: Manikanta Mylavarapu <manikanta.mylavarapu@oss.qualcomm.com>
> 
> SA8775P uses the Qualcomm EQOS wrapper with an external SGMII SerDes and
> relocates the MTL and DMA channel register blocks to offsets 0x8000 and
> 0x8100 respectively.
> 
> Add SA8775P platform data and resource handling. Bring up the SerDes with
> the Qualcomm clocks, use the wrapper loopback during initialization and
> configure the MAC, wrapper divider, PCS in-band negotiation and SerDes
> mode for 10, 100, 1000 and 2500 Mbps links.
> 
> Enable PCS in-band negotiation for SGMII and keep it disabled for
> 2500BASE-X operation.
> 
> Signed-off-by: Manikanta Mylavarapu <manikanta.mylavarapu@oss.qualcomm.com>
> ---
> Changes in v3:
> - No code changes.
> 
>  drivers/net/dwc_eth_qos.c      |   4 +
>  drivers/net/dwc_eth_qos.h      |   6 +
>  drivers/net/dwc_eth_qos_qcom.c | 276 +++++++++++++++++++++++++++++++++
>  3 files changed, 286 insertions(+)
> 
> diff --git a/drivers/net/dwc_eth_qos.c b/drivers/net/dwc_eth_qos.c
> index 09c6c2e30e5..4781a853229 100644
> --- a/drivers/net/dwc_eth_qos.c
> +++ b/drivers/net/dwc_eth_qos.c
> @@ -1659,6 +1659,10 @@ static const struct udevice_id eqos_ids[] = {
>  		.compatible = "qcom,qcs404-ethqos",
>  		.data = (ulong)&eqos_qcom_config
>  	},
> +	{
> +		.compatible = "qcom,sa8775p-ethqos",
> +		.data = (ulong)&eqos_sa8775p_config
> +	},
>  #endif
>  #if IS_ENABLED(CONFIG_DWC_ETH_QOS_STARFIVE)
>  	{
> diff --git a/drivers/net/dwc_eth_qos.h b/drivers/net/dwc_eth_qos.h
> index b2e35c72423..7f353a8e174 100644
> --- a/drivers/net/dwc_eth_qos.h
> +++ b/drivers/net/dwc_eth_qos.h
> @@ -5,6 +5,7 @@
>  
>  #include <asm/gpio.h>
>  #include <clk.h>
> +#include <generic-phy.h>
>  #include <linux/bitops.h>
>  #include <phy_interface.h>
>  #include <reset.h>
> @@ -289,6 +290,10 @@ struct eqos_priv {
>  	struct clk clk_tx;
>  	struct clk clk_ck;
>  	struct clk clk_slave_bus;
> +	struct phy serdes_phy;
> +	phy_interface_t serdes_interface;
> +	bool serdes_inited;
> +	bool serdes_powered;
>  	struct mii_dev *mii;
>  	struct phy_device *phy;
>  	ofnode phy_of_node;
> @@ -319,6 +324,7 @@ void *eqos_get_driver_data(struct udevice *dev);
>  extern struct eqos_config eqos_imx_config;
>  extern struct eqos_config eqos_rockchip_config;
>  extern struct eqos_config eqos_qcom_config;
> +extern struct eqos_config eqos_sa8775p_config;

Keep the eqos_qcom_ prefix here for consistency.

-Sumit

>  extern struct eqos_config eqos_stm32mp13_config;
>  extern struct eqos_config eqos_stm32mp15_config;
>  extern struct eqos_config eqos_stm32mp25_config;
> diff --git a/drivers/net/dwc_eth_qos_qcom.c b/drivers/net/dwc_eth_qos_qcom.c
> index de0ae090c5d..ab4b088e459 100644
> --- a/drivers/net/dwc_eth_qos_qcom.c
> +++ b/drivers/net/dwc_eth_qos_qcom.c
> @@ -11,9 +11,11 @@
>  #include <clk.h>
>  #include <dm.h>
>  #include <dm/device_compat.h>
> +#include <generic-phy.h>
>  #include <phy.h>
>  #include <reset.h>
>  #include <syscon.h>
> +#include <linux/bitfield.h>
>  #include <linux/bitops.h>
>  #include <linux/delay.h>
>  
> @@ -70,6 +72,23 @@
>  #define RGMII_CONFIG2_DATA_DIVIDE_CLK_SEL	BIT(6)
>  #define RGMII_CONFIG2_TX_CLK_PHASE_SHIFT_EN	BIT(5)
>  
> +/* RGMII_IO_MACRO_CONFIG field used by SGMII (same register as above) */
> +#define RGMII_CONFIG_SGMII_CLK_DVDR		GENMASK(18, 10)
> +#define SGMII_10M_RX_CLK_DVDR			0x31
> +
> +/* EMAC_WRAPPER_SGMII_PHY_CNTRL1, offset 0xf4 in the "rgmii" wrapper region */
> +#define EMAC_WRAPPER_SGMII_PHY_CNTRL1		0xf4
> +#define SGMII_PHY_CNTRL1_SGMII_TX_TO_RX_LOOPBACK_EN	BIT(3)
> +
> +/* MAC_CTRL_REG bits -- same register as mac_regs->configuration */
> +#define ETHQOS_MAC_CTRL_SPEED_MODE		EQOS_MAC_CONFIGURATION_FES
> +#define ETHQOS_MAC_CTRL_PORT_SEL		EQOS_MAC_CONFIGURATION_PS
> +
> +/* DWMAC4 integrated PCS auto-negotiation control register */
> +#define ETHQOS_MAC_PCS_AN_CTRL			0xe0
> +#define ETHQOS_MAC_PCS_AN_RESTART		BIT(9)
> +#define ETHQOS_MAC_PCS_AN_ENABLE		BIT(12)
> +
>  struct dwmac_rgmii_regs {
>  	u32 io_macro_config;		/* 0x00 */
>  	u32 sdcc_hc_dll_config;		/* 0x04 */
> @@ -614,3 +633,260 @@ struct eqos_config __maybe_unused eqos_qcom_config = {
>  	.interface = dev_read_phy_mode,
>  	.ops = &eqos_qcom_ops
>  };
> +
> +static void eqos_sgmii_set_loopback(struct dwmac_rgmii_regs *regs, bool enable)
> +{
> +	clrsetbits_le32((void *)regs + EMAC_WRAPPER_SGMII_PHY_CNTRL1,
> +			SGMII_PHY_CNTRL1_SGMII_TX_TO_RX_LOOPBACK_EN,
> +			enable ? SGMII_PHY_CNTRL1_SGMII_TX_TO_RX_LOOPBACK_EN : 0);
> +}
> +
> +static void eqos_sgmii_set_inband_an(struct eqos_priv *eqos, bool enable)
> +{
> +	void __iomem *an_ctrl = (void __iomem *)eqos->mac_regs +
> +			       ETHQOS_MAC_PCS_AN_CTRL;
> +
> +	if (enable)
> +		setbits_le32(an_ctrl, ETHQOS_MAC_PCS_AN_ENABLE |
> +			     ETHQOS_MAC_PCS_AN_RESTART);
> +	else
> +		clrbits_le32(an_ctrl, ETHQOS_MAC_PCS_AN_ENABLE |
> +			     ETHQOS_MAC_PCS_AN_RESTART);
> +}
> +
> +static int eqos_start_clks_sa8775p(struct udevice *dev)
> +{
> +	struct eqos_priv *eqos = dev_get_priv(dev);
> +	int ret;
> +
> +	ret = eqos_start_clks_qcom(dev);
> +	if (ret)
> +		return ret;
> +
> +	eqos_sgmii_set_loopback(eqos->eqos_qcom_rgmii_regs, true);
> +	ethqos_set_func_clk_en(eqos->eqos_qcom_rgmii_regs);
> +
> +	ret = generic_phy_init(&eqos->serdes_phy);
> +	if (ret) {
> +		pr_err("generic_phy_init(serdes) failed: %d\n", ret);
> +		eqos_stop_clks_qcom(dev);
> +		return ret;
> +	}
> +	eqos->serdes_inited = true;
> +
> +	ret = generic_phy_set_mode(&eqos->serdes_phy, PHY_MODE_ETHERNET,
> +				   PHY_INTERFACE_MODE_SGMII);
> +	if (ret) {
> +		pr_err("generic_phy_set_mode(serdes) failed: %d\n", ret);
> +		generic_phy_exit(&eqos->serdes_phy);
> +		eqos->serdes_inited = false;
> +		eqos_stop_clks_qcom(dev);
> +		return ret;
> +	}
> +	eqos->serdes_interface = PHY_INTERFACE_MODE_SGMII;
> +
> +	ret = generic_phy_power_on(&eqos->serdes_phy);
> +	if (ret) {
> +		pr_err("generic_phy_power_on(serdes) failed: %d\n", ret);
> +		generic_phy_exit(&eqos->serdes_phy);
> +		eqos->serdes_inited = false;
> +		eqos_stop_clks_qcom(dev);
> +		return ret;
> +	}
> +	eqos->serdes_powered = true;
> +
> +	return 0;
> +}
> +
> +static int eqos_stop_clks_sa8775p(struct udevice *dev)
> +{
> +	struct eqos_priv *eqos = dev_get_priv(dev);
> +
> +	if (eqos->serdes_powered) {
> +		generic_phy_power_off(&eqos->serdes_phy);
> +		eqos->serdes_powered = false;
> +	}
> +	if (eqos->serdes_inited) {
> +		generic_phy_exit(&eqos->serdes_phy);
> +		eqos->serdes_inited = false;
> +	}
> +
> +	return eqos_stop_clks_qcom(dev);
> +}
> +
> +static int eqos_probe_resources_sa8775p(struct udevice *dev)
> +{
> +	struct eqos_priv *eqos = dev_get_priv(dev);
> +	phy_interface_t interface;
> +	int ret;
> +
> +	debug("%s(dev=%p):\n", __func__, dev);
> +
> +	ret = eqos_get_base_addr_dt(dev);
> +	if (ret) {
> +		pr_err("eqos_get_base_addr_dt failed: %d\n", ret);
> +		return ret;
> +	}
> +
> +	interface = eqos->config->interface(dev);
> +	if (interface == PHY_INTERFACE_MODE_NA) {
> +		pr_err("Invalid PHY interface\n");
> +		return -EINVAL;
> +	}
> +
> +	eqos->max_speed = dev_read_u32_default(dev, "max-speed", 0);
> +	eqos->tx_fifo_sz = dev_read_u32_default(dev, "tx-fifo-depth", 0);
> +	eqos->rx_fifo_sz = dev_read_u32_default(dev, "rx-fifo-depth", 0);
> +
> +	eqos->eqos_qcom_rgmii_regs = (void *)dev_read_addr_name(dev, "rgmii");
> +	if ((fdt_addr_t)eqos->eqos_qcom_rgmii_regs == FDT_ADDR_T_NONE) {
> +		pr_err("Invalid RGMII/wrapper address\n");
> +		return -EINVAL;
> +	}
> +
> +	ret = generic_phy_get_by_name(dev, "serdes", &eqos->serdes_phy);
> +	if (ret) {
> +		pr_err("generic_phy_get_by_name(serdes) failed: %d\n", ret);
> +		return ret;
> +	}
> +
> +	debug("%s: OK\n", __func__);
> +	return 0;
> +}
> +
> +static int eqos_remove_resources_sa8775p(struct udevice *dev)
> +{
> +	struct eqos_priv *eqos = dev_get_priv(dev);
> +
> +	debug("%s(dev=%p):\n", __func__, dev);
> +
> +	if (eqos->serdes_powered) {
> +		generic_phy_power_off(&eqos->serdes_phy);
> +		eqos->serdes_powered = false;
> +	}
> +	if (eqos->serdes_inited) {
> +		generic_phy_exit(&eqos->serdes_phy);
> +		eqos->serdes_inited = false;
> +	}
> +
> +	debug("%s: OK\n", __func__);
> +	return 0;
> +}
> +
> +static int eqos_set_sgmii_speed_qcom(struct udevice *dev)
> +{
> +	struct eqos_priv *eqos = dev_get_priv(dev);
> +	struct dwmac_rgmii_regs *rgmii_regs = eqos->eqos_qcom_rgmii_regs;
> +	phy_interface_t interface = eqos->phy->interface;
> +	int ret;
> +
> +	debug("%s(dev=%p): interface=%d speed=%d\n", __func__, dev,
> +	      interface, eqos->phy->speed);
> +
> +	if (interface != PHY_INTERFACE_MODE_SGMII &&
> +	    interface != PHY_INTERFACE_MODE_2500BASEX) {
> +		pr_err("unsupported interface %d for speed %d\n",
> +		       interface, eqos->phy->speed);
> +		return -EINVAL;
> +	}
> +
> +	eqos_sgmii_set_loopback(rgmii_regs, false);
> +	eqos_sgmii_set_inband_an(eqos, false);
> +
> +	if (eqos->serdes_interface != interface) {
> +		ret = generic_phy_set_mode(&eqos->serdes_phy, PHY_MODE_ETHERNET,
> +					   interface);
> +		if (ret) {
> +			pr_err("generic_phy_set_mode(serdes) failed: %d\n", ret);
> +			return ret;
> +		}
> +		eqos->serdes_interface = interface;
> +	}
> +
> +	switch (eqos->phy->speed) {
> +	case SPEED_2500:
> +		if (interface != PHY_INTERFACE_MODE_2500BASEX)
> +			return -EINVAL;
> +		clrbits_le32(&eqos->mac_regs->configuration,
> +			     ETHQOS_MAC_CTRL_PORT_SEL |
> +			     ETHQOS_MAC_CTRL_SPEED_MODE);
> +		setbits_le32(&rgmii_regs->io_macro_config2,
> +			     RGMII_CONFIG2_RGMII_CLK_SEL_CFG);
> +		clrbits_le32(&rgmii_regs->io_macro_config,
> +			     RGMII_CONFIG_SGMII_CLK_DVDR);
> +		break;
> +	case SPEED_1000:
> +		if (interface != PHY_INTERFACE_MODE_SGMII)
> +			return -EINVAL;
> +		clrbits_le32(&eqos->mac_regs->configuration,
> +			     ETHQOS_MAC_CTRL_PORT_SEL |
> +			     ETHQOS_MAC_CTRL_SPEED_MODE);
> +		setbits_le32(&rgmii_regs->io_macro_config2,
> +			     RGMII_CONFIG2_RGMII_CLK_SEL_CFG);
> +		clrbits_le32(&rgmii_regs->io_macro_config,
> +			     RGMII_CONFIG_SGMII_CLK_DVDR);
> +		break;
> +	case SPEED_100:
> +		if (interface != PHY_INTERFACE_MODE_SGMII)
> +			return -EINVAL;
> +		setbits_le32(&eqos->mac_regs->configuration,
> +			     ETHQOS_MAC_CTRL_PORT_SEL | ETHQOS_MAC_CTRL_SPEED_MODE);
> +		clrbits_le32(&rgmii_regs->io_macro_config2,
> +			     RGMII_CONFIG2_RGMII_CLK_SEL_CFG);
> +		clrbits_le32(&rgmii_regs->io_macro_config,
> +			     RGMII_CONFIG_SGMII_CLK_DVDR);
> +		break;
> +	case SPEED_10:
> +		if (interface != PHY_INTERFACE_MODE_SGMII)
> +			return -EINVAL;
> +		clrsetbits_le32(&eqos->mac_regs->configuration,
> +				ETHQOS_MAC_CTRL_PORT_SEL |
> +				ETHQOS_MAC_CTRL_SPEED_MODE,
> +				ETHQOS_MAC_CTRL_PORT_SEL);
> +		clrbits_le32(&rgmii_regs->io_macro_config2,
> +			     RGMII_CONFIG2_RGMII_CLK_SEL_CFG);
> +		clrsetbits_le32(&rgmii_regs->io_macro_config,
> +				RGMII_CONFIG_SGMII_CLK_DVDR,
> +				FIELD_PREP(RGMII_CONFIG_SGMII_CLK_DVDR,
> +					   SGMII_10M_RX_CLK_DVDR));
> +		break;
> +	default:
> +		pr_err("invalid speed %d\n", eqos->phy->speed);
> +		return -EINVAL;
> +	}
> +
> +	eqos_sgmii_set_inband_an(eqos,
> +				 interface == PHY_INTERFACE_MODE_SGMII);
> +
> +	return 0;
> +}
> +
> +static struct eqos_ops eqos_sa8775p_ops = {
> +	.eqos_inval_desc = eqos_inval_desc_generic,
> +	.eqos_flush_desc = eqos_flush_desc_generic,
> +	.eqos_inval_buffer = eqos_inval_buffer_generic,
> +	.eqos_flush_buffer = eqos_flush_buffer_generic,
> +	.eqos_probe_resources = eqos_probe_resources_sa8775p,
> +	.eqos_remove_resources = eqos_remove_resources_sa8775p,
> +	.eqos_stop_resets = eqos_null_ops,
> +	.eqos_start_resets = eqos_null_ops,
> +	.eqos_stop_clks = eqos_stop_clks_sa8775p,
> +	.eqos_start_clks = eqos_start_clks_sa8775p,
> +	.eqos_calibrate_pads = eqos_null_ops,
> +	.eqos_disable_calibration = eqos_null_ops,
> +	.eqos_set_tx_clk_speed = eqos_set_sgmii_speed_qcom,
> +	.eqos_get_enetaddr = eqos_null_ops,
> +};
> +
> +struct eqos_config __maybe_unused eqos_sa8775p_config = {
> +	.reg_access_always_ok = false,
> +	.mdio_wait = 10,
> +	.swr_wait = 50,
> +	.config_mac = EQOS_MAC_RXQ_CTRL0_RXQ0EN_ENABLED_DCB,
> +	.config_mac_mdio = EQOS_MAC_MDIO_ADDRESS_CR_250_300,
> +	.axi_bus_width = EQOS_AXI_WIDTH_64,
> +	.dma_ch_regs_base = 0x8100,
> +	.mtl_regs_base = 0x8000,
> +	.interface = dev_read_phy_mode,
> +	.ops = &eqos_sa8775p_ops
> +};
> -- 
> 2.34.1
> 


