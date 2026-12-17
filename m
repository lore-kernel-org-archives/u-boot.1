Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FCC4606A32E
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 08:18:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=dXHi3upY;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hl82pQJi
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 681AD40B96;
	Thu, 17 Dec 2026 08:18:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Scgjd04XHymX; Thu, 17 Dec 2026 08:18:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AB3E740B97
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797495534;
	b=TSQviZPmLG7P42GSh+tKeDk2xGPtklFDiDZJxA0f7W/VTVMRsU15NlqdeKYT2htnwV+s
	 7Xo18RBHIj76YuDImm5ryidMBReJmfkO6eSxGLWF3XXyVcOoLl8CAoINQ0XnodXHr9sfc
	 c35Ih55fuHl4+59YNwA/u0ILf6rmZ2SjKfC/s/Ic2Wpq7z4xwxaGwqioQunbtwmJwzLHA
	 5NcyymiYFKc3byI+o0xpgfSt3lINwLMxEQV+3n/y/abuDTvAwc2D98IMNXgTzaBOaGNBU
	 VHfPQDRrntUF/9p2yFijTTPOA6VncfXFbsUA0oiu43sAfjlvpUFE3AN+OdeZvCk3+HA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797495534;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=lqP0v0SWQpf+PzAVVW1dkhiHhaAr+JoUJBa9/uZ1d3s=;
	b=nK47YnBQlr4W+3MVVvco5IgMVoo36BDCcRUo8A9BDnDphXoTTCNmTAEbR+XK2BQLq0bj
	 8KdcV+lLFBX4j7+gPIRiLoti+a71dI2PXUsCJ+oba1VHQw55Fiyu/xlHsVK4PUFAlcXu6
	 oyopkcnfQRep1c9RLDKp8ajY9St1Xi8zArt52bP3baff1tJMJH4cJPP0NaWgU4SjnFV8X
	 JyrsMZvVvRQxzmCT3cWSAP62QtyCVadKH1/doZj2MU/hUvT/vFbp+FeTYDvq7ovjKoZWM
	 +N9thmUoa/LQ4METFC7iogsrHK5kLNCCvrjqEIMI5hZRCXSGhunu5dMJ0bvW99nVd9A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hl82pQJi;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797495534;
	bh=lqP0v0SWQpf+PzAVVW1dkhiHhaAr+JoUJBa9/uZ1d3s=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=dXHi3upYdgHYq9EjGyH8912GNy8RuPcaeGJN0xb6/HU1rJHRtuqXzhezac4/n6Lvm
	 mychsQ90nMfEWjb0UkQRPhmiIgi1lxzp6fHIwYndDD1FdX8Fqmt1kKVLjgMbrpmiIc
	 7MDX6lWxCrVln9BV3elZ+OhdApBZTiKfmJqRkcvSOfS7NtMOOnxHHbdn9bzJ1MbS8r
	 NiTxNG3TqFOmXKWi+l5yMniJJmfaZNBBhaUyKnT8zzLaJFyfh1wOTgwuoAsGEhPoqi
	 x9D9igIgwROe/icY+/hHUCzq9cUOWndsCPQ2epIqzrM5gR4pag1E6J703zTva3DYzN
	 O3ojMNG+QHnxg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id AB3E740B97;
	Thu, 17 Dec 2026 08:18:54 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 2C66C1A6
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:18:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 124CC40B97
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:18:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vlYfcIK4k0uI for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 08:18:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5DE4940B96
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sumit.garg@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=hl82pQJi
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5DE4940B96
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:18:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 89402453EC;
 Thu, 17 Dec 2026 08:18:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A1521F01566;
 Thu, 17 Dec 2026 08:18:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797495530;
 bh=lqP0v0SWQpf+PzAVVW1dkhiHhaAr+JoUJBa9/uZ1d3s=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=hl82pQJiP4X3n3rHjdhUnFD10QTrTwhD9l5gsE6XplZ0GiPeDRhpnF/z02ood5OL3
 Vnv97aX7KitaJpQqi7P8e8Vq0DKkny0iEf21xGXX2Byza3pZShItwJFo5j7eP+NfhL
 pQVc/RlUXSSBDWPE7+vtjavb7siVqSNboCvtrDjm11ITjfR4/5WlBHIjvUJ9aVoFg3
 ldXl1WKEM/CAsdLWI+JDAnnp+6DK+bxEzX+5OxUoM9jIigAKCPwZmvBzDdeCJFXYyL
 x2qd79SrQwpFABXaoe6XE8HCN/TZYPN55X1AF7JgfWg8sy3rU8Wrhb5j1DG1TUIHxq
 EyVliGTmyiwKw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 2/6] pinctrl: qcom: add SM8750 TLMM driver
From: Sumit Garg <sumit.garg@kernel.org>
To: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Cc: Sumit Garg <sumit.garg@kernel.org>, u-boot@lists.u-boot-project.org, 
 u-boot-qcom@groups.io, Tom Rini <trini@konsulko.com>, 
 Lukasz Majewski <lukma@nabladev.com>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Marek Vasut <marek.vasut+usb@mailbox.org>
In-Reply-To: <20261206-qcom-sm8750-support-v1-2-097c8842f1c5@gmail.com>
References: <20261206-qcom-sm8750-support-v1-0-097c8842f1c5@gmail.com>
 <20261206-qcom-sm8750-support-v1-2-097c8842f1c5@gmail.com>
Date: Thu, 17 Dec 2026 13:48:39 +0530
Message-Id: <179749551947.26825.2365602411323109632.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2084;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=mQh9netjJUFs8HAH1j0eDLTD9nVdQF19zHud4TEjarA=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVZz3akr/6P7vnhGMBUv4dtyR6F/56ue5FtUpvkcEjJ
 Yc2da1bHaUsDGJcDLJiiiypX79N2yb0rzbU6gQPzBxWJpAhDFycAjARJ3+G/7VSRbK6B42td+nM
 kNy6PuRibZN8Qd7fFx4ZnBUnL4bf2MPIMDV1/oJ1VyVlcsu0Cs64KE6857eM413AK7/CN/8ljDm
 esQEA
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

> Add the Qualcomm SM8750 TLMM pinctrl driver supporting 215 GPIOs plus
> the 4 special pins (ufs_reset, sdc2_clk, sdc2_cmd, sdc2_data) and
> console/PCIe pinmux functions.
> 
> Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
>
> diff --git a/drivers/pinctrl/qcom/Kconfig b/drivers/pinctrl/qcom/Kconfig
> index fa0385f159a..cefff90e8cf 100644
> --- a/drivers/pinctrl/qcom/Kconfig
> +++ b/drivers/pinctrl/qcom/Kconfig
> @@ -203,6 +203,14 @@ config PINCTRL_QCOM_SM8650
>  	  Say Y here to enable support for pinctrl on the Snapdragon SM8650 SoC,
>  	  as well as the associated GPIO driver.
>  
> +config PINCTRL_QCOM_SM8750
> +	bool "Qualcomm SM8750 Pinctrl"
> +	default y if PINCTRL_QCOM_GENERIC
> +	select PINCTRL_QCOM
> +	help
> +	  Say Y here to enable support for pinctrl on the Snapdragon SM8750 SoC,
> +	  as well as the associated GPIO driver.
> +
>  config PINCTRL_QCOM_X1E80100
>  	bool "Qualcomm X1E80100 Pinctrl"
>  	default y if PINCTRL_QCOM_GENERIC
> diff --git a/drivers/pinctrl/qcom/Makefile b/drivers/pinctrl/qcom/Makefile
> index 97d59f5eac0..4c94803c7d7 100644
> --- a/drivers/pinctrl/qcom/Makefile
> +++ b/drivers/pinctrl/qcom/Makefile
> @@ -27,4 +27,5 @@ obj-$(CONFIG_PINCTRL_QCOM_SM8150) += pinctrl-sm8150.o
>  obj-$(CONFIG_PINCTRL_QCOM_SM8250) += pinctrl-sm8250.o
>  obj-$(CONFIG_PINCTRL_QCOM_SM8550) += pinctrl-sm8550.o
>  obj-$(CONFIG_PINCTRL_QCOM_SM8650) += pinctrl-sm8650.o
> +obj-$(CONFIG_PINCTRL_QCOM_SM8750) += pinctrl-sm8750.o
>  obj-$(CONFIG_PINCTRL_QCOM_X1E80100) += pinctrl-x1e80100.o
> diff --git a/drivers/pinctrl/qcom/pinctrl-sm8750.c b/drivers/pinctrl/qcom/pinctrl-sm8750.c
> new file mode 100644
> index 00000000000..639d746cd0e
> --- /dev/null
> +++ b/drivers/pinctrl/qcom/pinctrl-sm8750.c
> @@ -0,0 +1,101 @@
> +// SPDX-License-Identifier: GPL-2.0+

The Linux driver this is derived from is GPL-2.0-only, so this can't be GPL-2.0+.

With that fixed, feel free to add:

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
