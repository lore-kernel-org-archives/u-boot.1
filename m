Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF6D7606A6A5
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 08:36:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=nMRot2PW;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FStSg1oX
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A4ABD60EBA;
	Thu, 17 Dec 2026 08:36:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Q1sOdR1RvqED; Thu, 17 Dec 2026 08:36:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C988C60B6C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797496608;
	b=oFuzD1jixL2slxVouQTwwG0zqjnY7DzGzcJtezKWoF+lhwAo9Gwc9ZDSANPCnFXKszJ+
	 3RakfqmlB4XTZ86uxB0YJG0DIyijTetLOl5JUupcMVyS0hFZeY8bP398xAz/AUc4tYWFa
	 M+vNaznr5ENXsYdL0S5WEbLHkF/ERYYnNfeTReaRfWBYp8THqC3LKXM64uX3uIEYqd3UQ
	 xHE9+PNMo7ruvWAZw7prsK7ZiTwZnbTjPWXcd44wzmW6w1ppkzYnJmD1czSnRpgA3PrS5
	 G+zOjL6p1qeNPWXEbBJCv6wgAMxRuKks+PZ2Vwt8JmUIXmUMzdsRxsabNukkBHfbHrQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797496608;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=jVz7NAfFF8Z8+k4Ze/oxIG4n+byJT9Uh/uaieH7Y0Po=;
	b=e9vEoJL/yPsUgz8r/oT48bCU7KrDDSGubKlO8l127UeIr/O4CUCtdCpfoJbjhfaoDkT2
	 rO2D7FAKfoR9+iuxjQGhv5V604EaAZdarmCK6xvRN6962aqNFzqqUeSLME3MYKE+BaQCp
	 c/rW8lK/pO5HZKzrYJYAK2uvMQXhmzW0hrxqc60GqMJrLh6wOSW7kSAa3G++WtoIHV/8A
	 jNQ2NcATH5gccXxrPXMpBSGsig+PmZej6GLjuA2rf/2FolYc6ug1Fjb9NeQtJ3iSMZM9b
	 GKh4WVIxUBi2mblPphyIMDAKg4M+kRKdLlXRj7zlnuxK96BdjjRmAE/FWhVqTpUseeA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797496608;
	bh=jVz7NAfFF8Z8+k4Ze/oxIG4n+byJT9Uh/uaieH7Y0Po=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=nMRot2PWMnFPuq/2OgWyq2aKUoKyOIj8zB1+UQnfHloYKjGXloa4Yc8+CM6JKLV8z
	 tinyqlCTzRn9Cg+yKhh+vuZXjEoVHf2kEVHd0U4QF65kzT09e4Kjn8Xt69LDVDDyUz
	 wvf9ZkWIuREOp1tNvwSNlX+luUha+Kn5aPII0sVViLpOeC2PV1ibI2NTwU2u+NNEWR
	 JGUDIC3dxRMpj5rhUZKtbpE1fqm+mS7T3cjMZddeyuop3L8NJ8gMk4Gq/GKwTHlHEA
	 ttxU3EfgZQ/RVHF/sXzRF7yYS+5xaJ2/0SrRM4lx5nFYe+2T5VAH8Y512aPFiKLsXP
	 bQzaUZpDoMsmA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C988C60B6C;
	Thu, 17 Dec 2026 08:36:47 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id BB070111
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:36:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B868540CEB
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:36:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JXi1NpLlG26X for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 08:36:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0189040B60
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sumit.garg@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=FStSg1oX
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 0189040B60
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:36:44 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 690D7418A0;
 Thu, 17 Dec 2026 08:36:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E7FA1F00936;
 Thu, 17 Dec 2026 08:36:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797496604;
 bh=jVz7NAfFF8Z8+k4Ze/oxIG4n+byJT9Uh/uaieH7Y0Po=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=FStSg1oX1OrQkxsOvcx/zV4Ux9wHu8YWghDdRM1tihInZOufb0JiU02838mM81k6k
 yRBnQhQnP1TaU1frc3up38nrNtbuCwk27gQ925VfyFh8voKnExAgDFu1cFzSz+IfYh
 kvDAtsM+KdXnhPGZRUKwiYeabRK/uTMuNWHP31Z5Fyx4kUq2YQOQv1ZbzqN8TUyseP
 u3nb6K9uPyuHihciwySIJDlwBAYo0vfhGSm4+RuhusKbOSCTY1F5CoFZx9M351peKP
 Dh4I+H8lEokZiWvxPJ1l8dZeMXZMT0CzXwCH+JTCx24GbcLAS6f2wb/CV42c9wjws3
 Eihkcn8ED7Z0Q==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH RESEND v5 2/7] misc: qcom: Add Qualcomm SPMI SDAM NVMEM
 driver
From: Sumit Garg <sumit.garg@kernel.org>
To: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
Cc: sjg@chromium.org, trini@konsulko.com, casey.connolly@linaro.org, 
 neil.armstrong@linaro.org, sumit.garg@kernel.org, seanga2@gmail.com, 
 alchark@flipper.net, lucienzx159@gmail.com, daniel@makrotopia.org, 
 michal.simek@amd.com, nathbappai@gmail.com, Michael.Srba@seznam.cz, 
 jbx6244@gmail.com, marcello.bauer@9elements.com, anshuld@ti.com, 
 tan.siewert@9elements.com, james.hilliard1@gmail.com, 
 u-boot@lists.u-boot-project.org, u-boot-qcom@groups.io
In-Reply-To: <20261009181252.2334254-3-aswin.murugan@oss.qualcomm.com>
References: <20261009181252.2334254-1-aswin.murugan@oss.qualcomm.com>
 <20261009181252.2334254-3-aswin.murugan@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 14:06:26 +0530
Message-Id: <179749658690.26825.7948643209686707443.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3053;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=T61h+/Q0M7hTRvESvluFqT9Bp0kKvBKXeGHPcj8rucA=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKV5/Pl7du3Kvhka7lQyf0W/79T2X2aL4h25bQ+83VpP
 xC7w2t7RykLgxgXg6yYIkvq12/Ttgn9qw21OsEDM4eVCWQIAxenAExkRwTDXznTx3LMbecWTfy+
 kWG+bvf2mIJfh1snrDn+t/t22ktmxhiGv6LO1wP/JM6XmRzwM76q1MCLRVZOYlvl4sK4l12mhnH
 6nAA=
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

> Qualcomm PMICs include SDAM (Shared Direct Access Memory) regions which
> are used to store persistent data like reboot reasons that must survive
> across reboots.
> 
> Without this driver, U-Boot cannot access PMIC storage, preventing
> reboot-to-bootloader functionality and other features that rely on
> persistent state.
> 
> Add qcom-spmi-sdam driver that:
> - Probes SDAM regions from device tree compatible "qcom,spmi-sdam"
> - Implements NVMEM provider interface for standard cell-based access
> - Uses SPMI register read/write operations for data access
> 
> This enables reboot-mode and other subsystems to access PMIC storage
> through standard NVMEM APIs.
> 
> Signed-off-by: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
>
> diff --git a/drivers/misc/Kconfig b/drivers/misc/Kconfig
> index 5f22bcb330e..a7e86c2ee5a 100644
> --- a/drivers/misc/Kconfig
> +++ b/drivers/misc/Kconfig
> @@ -102,6 +102,14 @@ config QCOM_GENI
>  	  for providing a common interface for various peripherals like UART, I2C, SPI,
>  	  etc.
>  
> +config QCOM_SPMI_SDAM
> +	bool "Qualcomm SPMI SDAM NVMEM driver"
> +	depends on MISC && NVMEM && SPMI
> +	help
> +	  Enable support for Qualcomm SPMI SDAM (Shared Direct Access Memory) blocks
> +	  as NVMEM providers. This driver support accessing SDAM blocks in PMICs
> +	  for reboot reason functionality and other NVMEM use cases.
> +
>  config ROCKCHIP_EFUSE
>  	bool "Rockchip e-fuse support"
>  	depends on MISC
> diff --git a/drivers/misc/Makefile b/drivers/misc/Makefile
> index 9ddbe9cd114..e920b8637eb 100644
> --- a/drivers/misc/Makefile
> +++ b/drivers/misc/Makefile
> @@ -67,6 +67,7 @@ obj-$(CONFIG_QFW_SMBIOS) += qfw_smbios.o
>  obj-$(CONFIG_SANDBOX) += qfw_sandbox.o
>  endif
>  obj-$(CONFIG_QCOM_GENI) += qcom_geni.o
> +obj-$(CONFIG_QCOM_SPMI_SDAM) += qcom-spmi-sdam.o
>  obj-$(CONFIG_$(PHASE_)ROCKCHIP_EFUSE) += rockchip-efuse.o
>  obj-$(CONFIG_$(PHASE_)ROCKCHIP_OTP) += rockchip-otp.o
>  obj-$(CONFIG_$(PHASE_)ROCKCHIP_IODOMAIN) += rockchip-io-domain.o
> diff --git a/drivers/misc/qcom-spmi-sdam.c b/drivers/misc/qcom-spmi-sdam.c
> new file mode 100644
> index 00000000000..f987c19deb4
> --- /dev/null
> +++ b/drivers/misc/qcom-spmi-sdam.c
> @@ -0,0 +1,202 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * Qualcomm SPMI SDAM NVMEM driver
> + *
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + */
> +
> +#include <dm.h>
> +#include <misc.h>
> +#include <dm/device_compat.h>
> +#include <dm/uclass.h>
> +#include <spmi/spmi.h>
> +
> +#define PID_SHIFT 8
> +#define PID_MASK (0xFF << PID_SHIFT)
> +#define REG_MASK 0xFF
> +#define SDAM_SIZE 0x100

Linux rather reads the SDAM size from the SDAM_SIZE register (0x44) and also prevents
writes to the read-only registers (sdam_is_ro()). Please keep it consistent with Linux
instead of hardcoding the size here, especially since it reuses the same macro name with
a different meaning.

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
