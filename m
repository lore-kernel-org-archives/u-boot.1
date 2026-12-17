Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78719606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 08:03:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=P9SaYbP2;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cKj6EUMP
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4727660B51;
	Thu, 17 Dec 2026 08:03:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id W5zQ93vmY6Lb; Thu, 17 Dec 2026 08:03:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 621F760B36
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797494636;
	b=rHerkd6svqt0cbDhR1673eu9t7Rlt6+fdQv2dbCwcl1blGzS1JoWQA/OWJWkSjiBxecW
	 It2dHHtChUysS5HSNrwUidfMqm7ak8uRpNu7pWt2ZlS2sYGuuClf3ZYcstubh7a1OzMFc
	 gi+I2SCRIS/Fn63iLN3XS2UyB8N7GittsGhYK/dC91K0wz7vk3cWGP+H69tV0JYVInzDD
	 mi9GMc5jeaNGcxjiQfjuH5ddbonG0q/47V0KLdBtdxEYeUIIsk0RnbMEWP76T77Pdeg9k
	 phF4rxbknFQ56/47RUcglJGdWd56sIpmHzj4GNuhQl2XpWt9jOgTQhL9tJ2xqHFIhpg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797494636;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=jd2CZgW3jS4KUkIr2GU7kn839GhtshWebJXCCq+UQUc=;
	b=Jib1KlOlNCCmemwpt6rN69L1M9H9MKIfQXdRog1U4Ea7apYNoHPFzaPYJpW2GPIye1OI
	 NVkTkwMSGGw2XEisxeCxaT5dO2oLRW1R/t2VoJ//d/Eesid1H8edNL2rXA0/SoPQqppwT
	 vwp3BbI14tcb753jstbW2lRUKG73iGMdSTFOZdGXeq70b68j+VV2sPXoVd3MYqiSEaMLp
	 zNfnwJsPapYSquDyrqpt3hzT7Y8lUcVAB+0W8aa82BfalzYWFyOeGACZALQdc9VVjbwSy
	 quf5pdhzCaeHeY5rhTRM4kx+1R/ZFHiuGh31Bx+YHpKJJ29NuUOAVhWn8jTU+KFkVow==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cKj6EUMP;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797494636;
	bh=jd2CZgW3jS4KUkIr2GU7kn839GhtshWebJXCCq+UQUc=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=P9SaYbP22mwi459P3TE/NF9JALKNjaBIRTDMfNz7eED03Z4GcpTuBd0EdTxmvpC6S
	 HwSdTTST2lGs7DC0GbPxkHmGOh1sF0GFHZa/p6hcMLrgx7b87J4APZhk2fZhWN9Min
	 3AVOV3yLVRhLoDDUoBAkFiQ39OVP5osWwIR0DI6AomMWOS3NOjYmSJXx8dMlYDjud8
	 uhREYMfk5qPIIY/G1TQA8W9VdJu4wdCDaWgdY8j2cuEdM50IZLSWULgJaEiCod2Mbq
	 tBphREDg5BNrmZ1lW0t+tXUgumky2ysf3+b2L8NHEXjkmXsZJ1i3EIca8kqYxlO84+
	 Dmr8emoPS4uNQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 621F760B36;
	Thu, 17 Dec 2026 08:03:56 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 65C49F3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:03:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 57BBE60B36
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:03:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RE41GNddcRhG for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 08:03:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7FBDC606C6
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sumit.garg@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=cKj6EUMP
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 7FBDC606C6
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:03:52 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B4D7B44944;
 Thu, 17 Dec 2026 08:03:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 370531F01564;
 Thu, 17 Dec 2026 08:03:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797494632;
 bh=jd2CZgW3jS4KUkIr2GU7kn839GhtshWebJXCCq+UQUc=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=cKj6EUMPUn93Ewha5AmOxIyBMcRya+XPPtUt9R98vaTvVkgId8nS7fFz97zhHlUpo
 PP6fJdjIMZSBA4nBH5a6betf5WKNfui7EaxI7B3+BVTEB/OUXpAZKNAMxDWH2jIdk6
 kJmyPSs9wzKClGSfkVfp+ldyTee8poYu9n+ZQyNoUa+dgd2vXoAfhd83t8tkx2IKkm
 X4s35Ta/PC7F2uJXuw8QShAQEuVgfrFChrw9rQReFGbxua9hjWAqJxsCCQSTOeNEZ6
 hatpNAHrhMCn1HuaXrC1op/+lqI6LoCZ72LyCYODZ6bIHW4g9C4hVJraA9fhzlhJ7s
 7Oiuesclfjhtw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v10 2/3] pinctrl: qcom: Add ipq9650 pinctrl driver
From: Sumit Garg <sumit.garg@kernel.org>
To: Badhrinath S <badhrinath.s@oss.qualcomm.com>
Cc: Sumit Garg <sumit.garg@kernel.org>, u-boot@lists.u-boot-project.org, 
 u-boot-qcom@groups.io, Tanmay Kathpalia <tanmay.kathpalia@altera.com>, 
 Tom Rini <trini@konsulko.com>, Lukasz Majewski <lukma@nabladev.com>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>, 
 Biswapriyo Nath <nathbappai@gmail.com>, 
 Vitalii Skorkin <nikroks@mainlining.org>, Johan Jonker <jbx6244@gmail.com>, 
 Peng Fan <peng.fan@nxp.com>, Jaehoon Chung <jh80.chung@samsung.com>, 
 Michael Srba <Michael.Srba@seznam.cz>, 
 Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>, 
 Erikas Bitovtas <xerikasxx@gmail.com>
In-Reply-To: <20261207-ipq9650-v8-v10-2-29f1e63cb1d7@oss.qualcomm.com>
References: <20261207-ipq9650-v8-v10-0-29f1e63cb1d7@oss.qualcomm.com>
 <20261207-ipq9650-v8-v10-2-29f1e63cb1d7@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 13:33:36 +0530
Message-Id: <179749461690.26825.10217545771698251758.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6453;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=VrPCFSLXLId3dYBTo0I4avJuYwaQRPyV2F31YIcJOCs=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVp8cEV+xx2q2098V5+V9S9f+uzfg3yZCdsXpR89nfS
 W61M39GdpSyMIhxMciKKbKkfv02bZvQv9pQqxM8MHNYmUCGMHBxCsBEqvUYGeZM/Sv0SqtxhnXx
 gRTD60UGQV+XVP48/mLmBsuHuWG+PsIM/1RLl6yWX8S0QMf6j+9b8aRdRf4+CScs6/4vffDe+8p
 2Vm4A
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Add pinctrl driver for TLMM block found in the Qualcomm IPQ9650 SoC.
> 
> This driver supports 54 GPIO pins with various pin functions including
> UART, SPI, I2C, SDCC, PCIe, and other peripherals.
> 
> Signed-off-by: Badhrinath S <badhrinath.s@oss.qualcomm.com>
> Reviewed-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
>
> diff --git a/drivers/pinctrl/qcom/Kconfig b/drivers/pinctrl/qcom/Kconfig
> index fa0385f159a..dfc7801f49d 100644
> --- a/drivers/pinctrl/qcom/Kconfig
> +++ b/drivers/pinctrl/qcom/Kconfig
> @@ -54,6 +54,14 @@ config PINCTRL_QCOM_IPQ9574
>  	  Say Y here to enable support for pinctrl on the IPQ9574 SoC,
>  	  as well as the associated GPIO driver.
>  
> +config PINCTRL_QCOM_IPQ9650
> +	bool "Qualcomm IPQ9650 Pinctrl"
> +	default y if PINCTRL_QCOM_GENERIC
> +	select PINCTRL_QCOM
> +	help
> +	  Say Y here to enable support for pinctrl on the IPQ9650 SoC,
> +	  as well as the associated GPIO driver.
> +
>  config PINCTRL_QCOM_MILOS
>  	bool "Qualcomm Milos Pinctrl"
>  	default y if PINCTRL_QCOM_GENERIC
> diff --git a/drivers/pinctrl/qcom/Makefile b/drivers/pinctrl/qcom/Makefile
> index 97d59f5eac0..1301d7742ce 100644
> --- a/drivers/pinctrl/qcom/Makefile
> +++ b/drivers/pinctrl/qcom/Makefile
> @@ -7,6 +7,7 @@ obj-$(CONFIG_PINCTRL_QCOM_APQ8016) += pinctrl-apq8016.o
>  obj-$(CONFIG_PINCTRL_QCOM_IPQ4019) += pinctrl-ipq4019.o
>  obj-$(CONFIG_PINCTRL_QCOM_IPQ5424) += pinctrl-ipq5424.o
>  obj-$(CONFIG_PINCTRL_QCOM_IPQ9574) += pinctrl-ipq9574.o
> +obj-$(CONFIG_PINCTRL_QCOM_IPQ9650) += pinctrl-ipq9650.o
>  obj-$(CONFIG_PINCTRL_QCOM_APQ8096) += pinctrl-apq8096.o
>  obj-$(CONFIG_PINCTRL_QCOM_MILOS) += pinctrl-milos.o
>  obj-$(CONFIG_PINCTRL_QCOM_QCM2290) += pinctrl-qcm2290.o
> diff --git a/drivers/pinctrl/qcom/pinctrl-ipq9650.c b/drivers/pinctrl/qcom/pinctrl-ipq9650.c
> new file mode 100644
> index 00000000000..6496405ae32
> --- /dev/null
> +++ b/drivers/pinctrl/qcom/pinctrl-ipq9650.c
> @@ -0,0 +1,430 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + */
> +
> +#include <dm.h>
> +
> +#include "pinctrl-qcom.h"
> +
> +#define MAX_PIN_NAME_LEN 32
> +static char pin_name[MAX_PIN_NAME_LEN] __section(".data");
> +
> +enum ipq9650_functions {
> +	msm_mux_gpio,
> +	msm_mux_atest_char_start,
> +	msm_mux_atest_char_status0,
> +	msm_mux_atest_char_status1,
> +	msm_mux_atest_char_status2,
> +	msm_mux_atest_char_status3,
> +	msm_mux_atest_tic_en,
> +	msm_mux_audio_pri0,
> +	msm_mux_audio_pri1,
> +	msm_mux_audio_pri_d0,
> +	msm_mux_audio_pri_d1,
> +	msm_mux_audio_pri_fsync,
> +	msm_mux_audio_pri_pclk,
> +	msm_mux_audio_sec0,
> +	msm_mux_audio_sec1,
> +	msm_mux_audio_sec_d0,
> +	msm_mux_audio_sec_d1,
> +	msm_mux_audio_sec_fsync,
> +	msm_mux_audio_sec_pclk,
> +	msm_mux_core_voltage_0,
> +	msm_mux_core_voltage_1,
> +	msm_mux_core_voltage_2,
> +	msm_mux_core_voltage_3,
> +	msm_mux_core_voltage_4,
> +	msm_mux_cri_rng0,
> +	msm_mux_cri_rng1,
> +	msm_mux_cri_rng2,
> +	msm_mux_dbg_out_clk,
> +	msm_mux_gcc_plltest_bypassnl,
> +	msm_mux_gcc_plltest_resetn,
> +	msm_mux_gcc_tlmm,
> +	msm_mux_mdc_mst,
> +	msm_mux_mdc_slv0,
> +	msm_mux_mdc_slv1,
> +	msm_mux_mdio_mst,
> +	msm_mux_mdio_slv,
> +	msm_mux_mdio_slv0,
> +	msm_mux_mdio_slv1,
> +	msm_mux_pcie0_clk_req_n,
> +	msm_mux_pcie0_wake,
> +	msm_mux_pcie1_clk_req_n,
> +	msm_mux_pcie1_wake,
> +	msm_mux_pcie2_clk_req_n,
> +	msm_mux_pcie2_wake,
> +	msm_mux_pcie3_clk_req_n,
> +	msm_mux_pcie3_wake,
> +	msm_mux_pcie4_clk_req_n,
> +	msm_mux_pcie4_wake,
> +	msm_mux_pll_bist_sync,
> +	msm_mux_pll_test,
> +	msm_mux_pwm_out00,
> +	msm_mux_pwm_out01,
> +	msm_mux_pwm_out02,
> +	msm_mux_pwm_out10,
> +	msm_mux_pwm_out11,
> +	msm_mux_pwm_out12,
> +	msm_mux_pwm_out20,
> +	msm_mux_pwm_out21,
> +	msm_mux_pwm_out22,
> +	msm_mux_pwm_out30,
> +	msm_mux_pwm_out31,
> +	msm_mux_pwm_out32,
> +	msm_mux_pwm_out40,
> +	msm_mux_pwm_out41,
> +	msm_mux_pwm_out42,
> +	msm_mux_pwm_out50,
> +	msm_mux_pwm_out51,
> +	msm_mux_qdss_cti_trig_in_a0,
> +	msm_mux_qdss_cti_trig_in_a1,
> +	msm_mux_qdss_cti_trig_in_b0,
> +	msm_mux_qdss_cti_trig_in_b1,
> +	msm_mux_qdss_cti_trig_out_a0,
> +	msm_mux_qdss_cti_trig_out_a1,
> +	msm_mux_qdss_cti_trig_out_b0,
> +	msm_mux_qdss_cti_trig_out_b1,
> +	msm_mux_qdss_traceclk_a,
> +	msm_mux_qdss_tracectl_a,
> +	msm_mux_qdss_tracedata_a,
> +	msm_mux_qspi_data,
> +	msm_mux_qspi_clk,
> +	msm_mux_qspi_cs,
> +	msm_mux_qup_se0_l0,
> +	msm_mux_qup_se0_l1,
> +	msm_mux_qup_se0_l2,
> +	msm_mux_qup_se0_l3,
> +	msm_mux_qup_se0_l4,
> +	msm_mux_qup_se0_l5,
> +	msm_mux_qup_se1_l0,
> +	msm_mux_qup_se1_l1,
> +	msm_mux_qup_se1_l2,
> +	msm_mux_qup_se1_l3,
> +	msm_mux_qup_se1_l4,
> +	msm_mux_qup_se1_l5,
> +	msm_mux_qup_se2_l0,
> +	msm_mux_qup_se2_l1,
> +	msm_mux_qup_se2_l2,
> +	msm_mux_qup_se2_l3,
> +	msm_mux_qup_se3_l0,
> +	msm_mux_qup_se3_l1,
> +	msm_mux_qup_se3_l2,
> +	msm_mux_qup_se3_l3,
> +	msm_mux_qup_se4_l0,
> +	msm_mux_qup_se4_l1,
> +	msm_mux_qup_se4_l2,
> +	msm_mux_qup_se4_l3,
> +	msm_mux_qup_se4_l4,
> +	msm_mux_qup_se4_l5,
> +	msm_mux_qup_se5_l0,
> +	msm_mux_qup_se5_l1,
> +	msm_mux_qup_se5_l2,
> +	msm_mux_qup_se5_l3,
> +	msm_mux_qup_se5_l4,
> +	msm_mux_qup_se5_l5,
> +	msm_mux_qup_se6,
> +	msm_mux_qup_se6_l0,
> +	msm_mux_qup_se6_l1,
> +	msm_mux_qup_se6_l2,
> +	msm_mux_qup_se6_l3,
> +	msm_mux_qup_se7_l0,
> +	msm_mux_qup_se7_l1,
> +	msm_mux_qup_se7_l2,
> +	msm_mux_qup_se7_l3,
> +	msm_mux_resout,
> +	msm_mux_rx_los00,
> +	msm_mux_rx_los01,
> +	msm_mux_rx_los02,
> +	msm_mux_rx_los10,
> +	msm_mux_rx_los11,
> +	msm_mux_rx_los20,
> +	msm_mux_rx_los21,
> +	msm_mux_sdc_clk,
> +	msm_mux_sdc_cmd,
> +	msm_mux_sdc_data,
> +	msm_mux_tsens_max,
> +	msm_mux_tsn,
> +
> +	msm_mux_NA,
> +};
> +
> +#define MSM_PIN_FUNCTION(fname)				\
> +	[msm_mux_##fname] = {#fname, msm_mux_##fname}
> +
> +static const struct pinctrl_function msm_pinctrl_functions[] = {

The function names here don't match the upstream Linux driver, 35 of the 54 pin groups
differ (e.g. qup_se0_l2 vs qup_se0, pwm_out51 vs pwm, qspi_cs vs qspi_cs_n). Since U-Boot
uses the upstream DT, please rather port the function table from the Linux driver as is,
otherwise pinmux will fail as soon as the DT uses any of these functions.

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
