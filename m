Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25A95606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 08:14:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Oeq/J4yp;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SC36C8TP
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id F1A0B6087E;
	Thu, 17 Dec 2026 08:14:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qEX8kfR4Rkbl; Thu, 17 Dec 2026 08:14:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 50B4460B3C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797495273;
	b=eMMMZOYRuClFS/cvgvkl/EUeD8ypDRqmWRSXDK54oZd2WlkUew8GLvwZocRTaKYq2d0A
	 8g4d3nXcJg6uShSMJv3CTMqZA/Ft7yIXWSUn2Oytj1o/b5gLhVX3rigYvPQIMUMbAx1dn
	 dkMBTPKUe9NwJlZ8lnCPImPF/UP0lQR/sGr6tRfOvb3BqPdAb09Dm9fGu9b2FCnhl4KtD
	 YhujmFLYa5ykeRgyUkT5RCk2zdUQyeG4QynoV89UxjHEQQtBpEw678B5bDRxR/NylLHDH
	 aEI478cnsATnvsOyG59v0hFTZp+1AnP84cJeH/M/BXwOi5oMqeyXQ77ZBqYEDi5lAcw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797495273;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=uagykx6p/TcQhbPm6L+IE5dvNO7tS1JiMIbCGm46z+k=;
	b=f0t+w2KyFKB4f/EQ2XPTzBNU6U7wjKuN36yQFGLDNDjgHX93MvCjd7cUI1XYAKM4DE48
	 cLFVuy0YJHNmWor//iLGOs+OJ771+Ixy3/S/Ooh0dAmAYEB7TFKPCZdsc8aYon/88A0oN
	 BwKX/yh7IE69eVbKldroL/jL5IZJtmTTPzworev5LSl27vQuYf9ur/S/K10B4rI5cxHyD
	 XW5hoE/mVrbPoUaX6wVkqzVYodfS5WAJ3YVovDS2lFlZldmXZMLY0J+fae2nH6hEYGQ0H
	 86WxVwySK8u4dCh1yqEQrZ42TuvCtl96SCvuinTQ7ej5TdM/tOl4xLStdAX1WilataA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797495273;
	bh=uagykx6p/TcQhbPm6L+IE5dvNO7tS1JiMIbCGm46z+k=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Oeq/J4ypV04HCq8VLdKzwihvw0ZNHYQsT8ti3zv1CftZaZq6YwrCYOOE8KW/+9bTB
	 LF372JgTOt/KHOCcKm38c9Hby8sZN6gCzOHBlmwZeru1Tc4WbW58rb9AbIfqV11Xb0
	 81/MH1sijoYMchGpyeQ4itTy4tFpMjue6HMK63HLGLN/6cEHpIBqTwenOBF80QjGGR
	 Gdk9AHCLqseRg/czG7ef54Y7IFw4NJb2mxKHyEyDt17XEQPiLfM7TAkq9DEPPok3li
	 4Ik5Uc4YaD6fJFJ9fe4W+xQYzhWfTGhivOmkJMynmh/fDo4+WQt/H5ziWS9PFrteUa
	 wYcNujfWksOnQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 50B4460B3C;
	Thu, 17 Dec 2026 08:14:33 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 8B4D475E
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:14:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7D1F140CDE
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:14:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZpzWn0EC6OGb for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 08:14:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CB4BC40CDC
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sumit.garg@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=SC36C8TP
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp4.osuosl.org (Postfix) with ESMTPS id CB4BC40CDC
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:14:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1E8AB45952;
 Thu, 17 Dec 2026 08:14:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D64D1F00936;
 Thu, 17 Dec 2026 08:14:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797495271;
 bh=uagykx6p/TcQhbPm6L+IE5dvNO7tS1JiMIbCGm46z+k=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=SC36C8TPm95C8afBdZIx6ecXZKQAaXU6c3l3q/s/NxucsJFsZ98T6KoxgK2YG1Qk/
 8SFVp88LE8L5xnMDZqR3P0Jc3fbCEaKuz8XZNtj3Vgs6fd0Kbcb/c+XDu2rWaSOSDe
 lWA2gOYbfqeP1xjgR4g77D2uWAW+2zZ9Ucwec0OTpsn+4A4RbgBXDbo0OgYvstE/AZ
 p65kCHcloVo50czkALFftCBHNqrETvyoRb5qnjQ8NYbx2pFXhglnV+0XqeRiIaerHy
 5znkti5LDDdhY2Jf1ESuKpQeJw4n79gvyRBTgdRBEgZFEWn3nvE0T0iFoUl+BncbWe
 ndLNqMwcJLPzg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 4/5] usb: dwc3-generic: Start the Type-C port in host mode
From: Sumit Garg <sumit.garg@kernel.org>
To: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Cc: u-boot@lists.u-boot-project.org, Sumit Garg <sumit.garg@kernel.org>, 
 u-boot-qcom@groups.io, Sebastian Reichel <sebastian.reichel@collabora.com>, 
 Marek Vasut <marek.vasut+usb@mailbox.org>, Tom Rini <trini@konsulko.com>, 
 Peng Fan <peng.fan@nxp.com>, Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Neha Malcom Francis <n-francis@ti.com>, 
 Siddharth Vadapalli <s-vadapalli@ti.com>, Anshul Dalal <anshuld@ti.com>, 
 Yixun Lan <dlan@kernel.org>, 
 Stefan Eichenberger <stefan.eichenberger@toradex.com>, 
 Michael Srba <Michael.Srba@seznam.cz>, 
 Quentin Schulz <quentin.schulz@cherry.de>, 
 Dave Klotz <DaveWK225@protonmail.com>
In-Reply-To: <20261119-qcom-pmic-typec-v1-4-d197e6d7da5a@oss.qualcomm.com>
References: <20261119-qcom-pmic-typec-v1-0-d197e6d7da5a@oss.qualcomm.com>
 <20261119-qcom-pmic-typec-v1-4-d197e6d7da5a@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 13:44:13 +0530
Message-Id: <179749525382.26825.4658679864421912946.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1697;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=/dZXJOdq+VzTv1S58XYkgZdhvQgjLKj1B5NF707LroA=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVZ96ac7K7bb3n+kXJWlpVi6XPdMqHKjE9XPPq923Oa
 QseFSpbdZSyMIhxMciKKbKkfv02bZvQv9pQqxM8MHNYmUCGMHBxCsBEJjgyMty+e3azYehRaZWM
 w7L+vwW9S2M/T4lpmsj14W+t9pG29y0M/zRvGT/5ckLdX+S4ies1xqTG0jZBp9j4acnhF7eVfrU
 wZQEA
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

> When the controller is linked to a Type-C connector through the OF
> graph, run the port before registering the xHCI controller. For a dual
> role or source port this turns VBUS on when a device is attached, so
> it is found by the first bus scan.
> 
> Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
>
> diff --git a/drivers/usb/dwc3/dwc3-generic.c b/drivers/usb/dwc3/dwc3-generic.c
> index 2406f844617..96f01d24d7a 100644
> --- a/drivers/usb/dwc3/dwc3-generic.c
> +++ b/drivers/usb/dwc3/dwc3-generic.c
> @@ -16,6 +16,7 @@
>  #include <linux/string.h>
>  #include <linux/usb/gadget.h>
>  #include <power/regulator.h>
> +#include <usb/tcpm.h>
>  #include <usb/xhci.h>
>  #include "core.h"
>  #include "dwc3-generic.h"
> @@ -253,6 +254,25 @@ U_BOOT_DRIVER(dwc3_generic_peripheral) = {
>  #endif
>  
>  #if CONFIG_IS_ENABLED(USB_HOST)
> +/*
> + * If the controller is connected to a Type-C port, run the port until a
> + * connected device is attached, so that VBUS is on before the bus is scanned.
> + */
> +static void dwc3_generic_host_start_typec(struct udevice *dev)
> +{
> +	struct udevice *tcpm;
> +	int rc;
> +
> +	rc = tcpm_get_by_usb_controller(dev, &tcpm);
> +	if (rc) {
> +		if (rc != -ENODEV)
> +			dev_warn(dev, "failed to get Type-C port: %d\n", rc);
> +		return;
> +	}
> +
> +	tcpm_poll_until_settled(tcpm);

What's the boot time impact here? IIUC, this would block every host probe for at least
TCPM_ATTACH_DETECT_TIME_MS (500 ms), and up to 2 s if the port doesn't settle, even when
nothing is connected. Also, the error returned here is just ignored.

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
