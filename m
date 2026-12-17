Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B8A2606A681
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 08:53:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=CupwVkdL;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M9+RfoEc
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2232160884;
	Thu, 17 Dec 2026 08:53:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0qAZtKZUgpmL; Thu, 17 Dec 2026 08:53:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 72C5160EFB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797497601;
	b=rwotbYKnkpU+JYp9ugBn8WNFCav1hs4rC3ofqN1Vtsu1EOp3jU81d8E9ssNmyHYtGKPc
	 iyZboHlEKEU7RZjg8kwqaJ9bNDgf+F0Qba9ehK2r8T3oqGzeZiT34eqR3/fnILMfQSXfU
	 J0PcLNsFtv30Uh5Zg0vsb4tMeAmSBM4inD58G6D+GdB02Sj06FyflJTpcmSPhy8R8yM2B
	 SyOOhVl9Bq5FHgUPuU/+BRINLBCzGT86MaYGNASYLwoYY8hCz9H0yi4IVdVSmcz+EHQVh
	 OLUJHmKMLDnJ5dOjIMVFdJ8fxZ114/PmpaASYDHFRH2fTtiNjPWP0jm17Lj8MxwlkFA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797497601;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=c8tvvTv5cwEMk27b7BQi3FSRTkuN+5PFZxMoRJgWSq0=;
	b=jHC5MdbGwgF8lB3V1SjWvgn3yNTrwT4b71KKkgiivMG7SycWgEvDhtJTZrOMNabQhpgm
	 bdiX8anvpylyBBXifqsBsMmUgXNnpfCst10sWavVomwSoqkbXxrsImx4h4e4otrfGpjuQ
	 iIEobYx4SCGIrE4RJC9zwr+0tfU30LkbB6ZRJarbLGGckPHipfhy4oaKuv7ag9yLcvvSe
	 pDwCjIcExBWdcX3Eieri5pBxiv4CSrdKkpcmtgvGVlCducwui3mBOyHlu8tMgejVHxEZk
	 bZaQ9iZ4qc1jfWCdukRWAb/bb5XAYnC8qLzxIYJHbsGe/xjGmYvmlVhgyN10LPUwr8Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797497601;
	bh=c8tvvTv5cwEMk27b7BQi3FSRTkuN+5PFZxMoRJgWSq0=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=CupwVkdLSJ2+yTYRvlZ/rim39En9D6Ky+ZNR/2J6s4bzo/nfe1nJQWzjKdA6Jz0+8
	 7sU3+a9E5ppA3StzdxZhGJhuRaGusBYB6Xr4qrql+CQ/XgmiaolWv9m3B0wEiTY6Gu
	 laPaeS3Hk1ktshJgQ2dvI/AkWAeruiwSLy//UWiGxiRM6LrY45ou5LNAobqKap2TJI
	 oJrk9XcdRf/fF8TwXJzHcb3t4k2qv6JVBdxeYGeKTR3tNy10BjyPVG+pnCWzuApr0q
	 Lef/efmn3Cz1jxkSYYHB8zgZ5cUU/iImOF4iuyoy1Uejjc5ip0olxDvG7SukB7ZkZz
	 1HIlbzPNIZrFQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 72C5160EFB;
	Thu, 17 Dec 2026 08:53:21 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 75E0A169
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:53:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5967A40F9D
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:53:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KVw9JQXW_Jy4 for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 08:53:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5E50540F8C
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sumit.garg@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=M9+RfoEc
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5E50540F8C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:53:17 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B8BE040408;
 Thu, 17 Dec 2026 08:53:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CB5C1F00936;
 Thu, 17 Dec 2026 08:53:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797497597;
 bh=c8tvvTv5cwEMk27b7BQi3FSRTkuN+5PFZxMoRJgWSq0=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=M9+RfoEcFZIPeyTNq/SLEEhjSflRzz0ONt4fo1dUWfEW3Apq5C7NHZ+KqEUJ2b+US
 Rlefidc6/Oos/seTDMLASPAhFPtpCFBPSZmAdLwXjKZRPlskRjrHklTNh0mM7+4aWk
 oaS6VKy4eG0d3eQlI+CverWRC++2+4v7iSmZMlmCl++SJpJjeMbxzmHv3qUewyfaFv
 n7Rw0Q3QNVJTHZ5MFuLe9EnDb9RCOxWPm0zIjQ+L5HeCmU+lilwRTCTpAjQT1+WziD
 zJnktdWU67pHd0Ci4U+2lD4VlHFK6q+xzwBnRXw8Mq0rS7RaV0LD0zPiBYDw8GLB4A
 mUdl6tWQymQNw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v1 9/9] configs: qcom_defconfig: enable PCIe1 RC/PHY
 and qcom_board_init override for QCS6490
From: Sumit Garg <sumit.garg@kernel.org>
To: Sumit Singh Dhami <sumit.dhami@oss.qualcomm.com>
Cc: trini@konsulko.com, ilias.apalodimas@linaro.org, 
 casey.connolly@linaro.org, neil.armstrong@linaro.org, sumit.garg@kernel.org, 
 lukma@nabladev.com, sjg@chromium.org, Michael.Srba@seznam.cz, 
 senthilkumar.l@oss.qualcomm.com, manivannan.sadhasivam@oss.qualcomm.com, 
 nathbappai@gmail.com, balaji.selvanathan@oss.qualcomm.com, 
 petr.hodina@protonmail.com, marek.vasut+renesas@mailbox.org, 
 u-boot-qcom@groups.io, u-boot@lists.u-boot-project.org
In-Reply-To: <20261104163408.1250410-10-sumit.dhami@oss.qualcomm.com>
References: <20261104163408.1250410-1-sumit.dhami@oss.qualcomm.com>
 <20261104163408.1250410-10-sumit.dhami@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 14:22:55 +0530
Message-Id: <179749757585.26825.17687715495650830140.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1703;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=GTOkvh0t0Ve6XizdFdVKfBXwsiUrv8321q7kupx9Ieo=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVF73xd253Olpn3rQ2+rl5zsb1E1445mSqBqp5Hslc3
 vedjS2so5SFQYyLQVZMkSX167dp24T+1YZaneCBmcPKBDKEgYtTACZyXJuR4fetP36fFp6XtH/a
 udBwmUxKqoq0hZ1+W/TVxBm3g74HiTD8j5h0rjTmnMViLePPzx46Ce6R7PyQvVty478JE940hdx
 15gYA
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

> Enable the generic PCI subsystem, the PCI command, and the Qualcomm
> DesignWare PCIe controller and QMP PCIe PHY drivers needed to bring up
> PCIe1 (RC1), which on RB3 Gen2 connects to a QPS615 PCIe switch.
> 
> Also, enable QCS6490_PCIE_INIT to override the __weak
> qcom_board_init() in mach-snapdragon/board.c for
> QCS6490 / RB3 Gen2 platform.
> 
> Signed-off-by: Senthilkumar <senthilkumar.l@oss.qualcomm.com>
> Signed-off-by: Sumit Singh Dhami <sumit.dhami@oss.qualcomm.com>
>
> diff --git a/configs/qcm6490_defconfig b/configs/qcm6490_defconfig
> index 7e7739c9d73..a8afd2ccced 100644
> --- a/configs/qcm6490_defconfig
> +++ b/configs/qcm6490_defconfig
> @@ -16,6 +16,7 @@ CONFIG_DEFAULT_DEVICE_TREE="qcom/qcs6490-rb3gen2"
>  
>  CONFIG_FASTBOOT_BUF_ADDR=0xd8800000
>  CONFIG_PHY_QCOM_QMP_COMBO=y
> +CONFIG_QCS6490_PCIE_INIT=y
>  
>  CONFIG_FASTBOOT_FLASH_BLOCK=y
>  CONFIG_FASTBOOT_FLASH_BLOCK_INTERFACE_NAME="scsi"
> diff --git a/configs/qcom_defconfig b/configs/qcom_defconfig
> index e5291750aa7..387ce2492cf 100644
> --- a/configs/qcom_defconfig
> +++ b/configs/qcom_defconfig
> @@ -111,7 +111,12 @@ CONFIG_DWC_ETH_QOS_QCOM=y
>  CONFIG_RGMII=y
>  CONFIG_PHY_MICREL=y
>  CONFIG_PHY_MICREL_KSZ90X1=y
> +CONFIG_PCI=y
> +CONFIG_PCI_PNP=y
> +CONFIG_CMD_PCI=y
> +CONFIG_PCIE_DW_QCOM=y

With PCIE_DW_QCOM enabled in qcom_defconfig, the existing "useless storage class
specifier" warning in pcie_dw_qcom.c (the static const on the struct qcom_pcie_ops
definition) now shows up in every build. Please fix that first. Also QCS6490_PCIE_INIT
should be dropped along with the board code from patch 7.

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
