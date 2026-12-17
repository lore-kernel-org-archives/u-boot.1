Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E366606A33E
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 08:55:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ZSMCENaE;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lgQDfuKR
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5A3AC60884;
	Thu, 17 Dec 2026 08:55:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EfKuwWqA7Sn6; Thu, 17 Dec 2026 08:55:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A7D4060B72
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797497726;
	b=DQIkG+kWZI4wcQ1/7HhYVq57so+AeAdwBXAMrCXXZWFzikfcI2g0lFivt/HJEva3N7er
	 CT6GSeG+IdFNzdd7Z8oInCaJgKK0DjSddb4Gq2zYurX8vh7oE/CJA0KcXwHMhLbXg5oH1
	 oskXsCCJP6C+ruw42vQuKHHr5uCMrBW+CbVpUJGgCSFKFtKDuDEvg+1NmmvgoU/7H1Qea
	 uBqaysE30MC6pKKKR1flE7LAdRXR8UZLfvbFpSR40kbl6S+ckAmFwojUKvjdlt1xGT+gS
	 YdiyINh9pR0UqFpGleWu6aPrVybCxREf+GqQA3EviUStgUjfqijbojPmCKmcrKOJiQQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797497726;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=dzsIRrxcpZOEPcGWyaRQznQhJNImAajHFg8ynuzjhus=;
	b=TjOhVW1uCgmvaQdMzpV4U4C5hd9RgVz15iBuVEWH8GYVifyCfnEatxswx9BSnGdwbOPP
	 GEmb9EkswdjLHSAs6hpwN+eE5NcJQYXV64bzrVxQbtgnVivUrc2VQL/XUhNzo09oW1Kpf
	 0wX0FIVf4qaXBzxmhSneymhFzAVpH+P5e8heKfHPmzS0Vu5RnsIV+qcU8VOFw38jqv4sB
	 +7z7HPFwROBPGgIopEoQhwYNPjaKKuRxWFGOzKfqhU1X7RyKtUkPDv3jk1UEhaEZ0R+CG
	 OcER2t354bo6Wb1zLLsCcXWcXWp+isi8rZlNFZh5/StVV5JJb66Y39gg3KOZJ3qCbFw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797497726;
	bh=dzsIRrxcpZOEPcGWyaRQznQhJNImAajHFg8ynuzjhus=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZSMCENaEnFEJc4KUHO/ZKCPvz1t+HeX/hWfretmkbWMA+evjhRqx/QIvKKqKJsK1r
	 WxUOy40PBZP8J0kxFncM/msZpoXicZ5wGgSgKl5Z3stPIDostsl8TKBoWIqpNqQ+O2
	 ud9m31t39Ng0/R0imzYS9eEE6k/nBkNLgFAvpcWCe2F1Y5d61c9WAQpP29xu4YFD5k
	 h28PiR01oPYAEfJOT1gqgI6yvnf/sG7f9vgBBAmlIbxtWP42V1nBy8eLKnYexhAH5w
	 QTi9Oxo0uGZI0t1oIa2P/4iIOysSZsvWDUg4Riyo19LFc6S/XYjtPq3E0NZQUDMBau
	 rOhKJbr/KWiJA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A7D4060B72;
	Thu, 17 Dec 2026 08:55:26 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 159AF1A6
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:55:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id EF8DE406E7
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:55:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7bY3Us6yFYqS for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 08:55:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 1BFFA4067E
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=sumit.garg@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=lgQDfuKR
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1BFFA4067E
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:55:23 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1065F61562;
 Thu, 17 Dec 2026 08:55:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 262DF1F01564;
 Thu, 17 Dec 2026 08:55:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797497722;
 bh=dzsIRrxcpZOEPcGWyaRQznQhJNImAajHFg8ynuzjhus=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=lgQDfuKRw7XTuvheJvUR6CReJ0FPXNDpdOFsEX/1LYLp6Ca6craez71FfaijtmdsC
 +Dq6O5IVYulkwi0kuasWt7JF/ebZzrmcYHM/SmLZzEEvPikuN45XQfpv40SSywZYKE
 3CxsKDBe5pB6WJDO+e3oc+isl58eiok9wPsK/6gMrbXAmi6eeauFDcyrCS2owGlVZg
 2FeCfmTjGF/+wLDEyY3DkpfiuoP4iJdfHrbiREldXH1Cl+kl1cPf0uXINRUhe1moQF
 h2TbRHViOzaF+fcbs5qYg7EYs8Zmk+Xy9clTlrrFBFTIimbqRHSyRkIlR59MzsSOxB
 gGqra2IqMx9eQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 09/14] mach-snapdragon: use the EDL USB IDs for
 Firehose
From: Sumit Garg <sumit.garg@kernel.org>
To: Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>
Cc: u-boot@lists.u-boot-project.org, Sumit Garg <sumit.garg@kernel.org>, 
 u-boot-qcom@groups.io, Tom Rini <trini@konsulko.com>, 
 Lukasz Majewski <lukma@nabladev.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 Marek Vasut <marek.vasut+usb@mailbox.org>, Johan Jonker <jbx6244@gmail.com>, 
 Vitor Sato Eschholz <vsatoes@baylibre.com>, 
 Carlo Caione <ccaione@baylibre.com>, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Jerome Forissier <jerome.forissier@arm.com>, Simon Glass <sjg@chromium.org>, 
 Mehmet Fide <mehmet.fide@screeningeagle.com>, 
 Vincent Jardin <vjardin@free.fr>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Michael Srba <Michael.Srba@seznam.cz>, 
 Biswapriyo Nath <nathbappai@gmail.com>, 
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>, 
 Daniel Golle <daniel@makrotopia.org>, 
 Rasmus Villemoes <rv@rasmusvillemoes.dk>, 
 Dario Binacchi <dario.binacchi@amarulasolutions.com>
In-Reply-To: <20261106-firehose-v1-v1-9-e7591c12fc65@oss.qualcomm.com>
References: <20261106-firehose-v1-v1-0-e7591c12fc65@oss.qualcomm.com>
 <20261106-firehose-v1-v1-9-e7591c12fc65@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 14:25:11 +0530
Message-Id: <179749771127.26825.1102454389786932162.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1435;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=jzFvQcMr1PiJVQoukulYvlS8kvN+Y6xzwnRMYwW2fKg=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVFxfVpkexG37cvqjkxjuvm9omj9c/3NgxYc9v13VX+
 B9OvKu7vKOUhUGMi0FWTJEl9eu3aduE/tWGWp3ggZnDygQyhIGLUwAm8nAqw38nrryOe80X7I6v
 1HdeqhTtyjxrlsCFOHGniUmsUyZ+K3vE8D/k2vpnB4r/LWtqn6HMsewT5zT+jZLN2e+2yJfenRX
 Jas8JAA==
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

> qdl only probes Qualcomm device VID:PID. Enumerate the Firehose gadget as
> 05c6:9008, the EDL ID, and keep the configured IDs for the others.
> 
> Signed-off-by: Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>
>
> diff --git a/arch/arm/mach-snapdragon/board.c b/arch/arm/mach-snapdragon/board.c
> index 2569f875a8a..99c8ae112da 100644
> --- a/arch/arm/mach-snapdragon/board.c
> +++ b/arch/arm/mach-snapdragon/board.c
> @@ -11,9 +11,11 @@
>  #define pr_fmt(fmt) "QCOM: " fmt
>  
>  #include <asm/psci.h>
> +#include <asm/unaligned.h>
>  #include <dm/ofnode.h>
>  #include <env.h>
>  #include <fdt_support.h>
> +#include <g_dnl.h>
>  #include <init.h>
>  #include <linux/arm-smccc.h>
>  #include <linux/errno.h>
> @@ -224,6 +226,27 @@ void qcom_set_serialno(void)
>  		env_set("serial#", serial);
>  }
>  
> +#if IS_ENABLED(CONFIG_USB_FUNCTION_FIREHOSE)
> +/* Firehose host tools look for the Emergency Download (EDL) device IDs */
> +#define QCOM_EDL_VENDOR_NUM	0x05c6
> +#define QCOM_EDL_PRODUCT_NUM	0x9008
> +
> +int g_dnl_bind_fixup(struct usb_device_descriptor *dev, const char *name)

Since the host tools only probe the EDL IDs anyway, shouldn't the Firehose function
rather set these itself? That would avoid overriding the weak g_dnl_bind_fixup() for
every Snapdragon board here and would work for other platforms using Firehose too.

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
