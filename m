Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BBC7606A326
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 06:45:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=WSMDUXp4;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mCT4KSUp
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2198840C80;
	Thu, 17 Dec 2026 06:45:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cp9vpPlNYNoF; Thu, 17 Dec 2026 06:45:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 78E7240C87
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797489902;
	b=WeB3zbEnaIqJjGVERl5mJmoMiZIXZRHoC71P/SMOFpX7yplCZKEuPy5r3ygUy3llSB3K
	 Sm7A4utkUYUhKDSYx7n2USJaVQbA12AESE8sxcMN0gIABQps327uEpMiKbitFuxAzAoQT
	 4HjATRQYC9Bjd7zyOMWrYwsCZtGOOQHrwHt4aicBvWr3E7ob8KDrikSgqeI0Cj+2+dMhE
	 GthBg02pGG+eJ8EfwqAVgLwjwBJ6kSB20nrbhZbvItgodN7ZNuOaYKQZrzmCWctFllFAi
	 lpasLmZI9KhP0RJp6iS7m13QFdQZQXa8xyFbPAsdyO1ksRqErI2ogLFprAEDHaYkQSA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797489902;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=B3/JkXCWIcjk8Sd3234WMbyDGg3jjJfSd9pN3RRKK/c=;
	b=nmGe3l3N3AgB9g2S8SWKwyNcwocNDAO0tvFi8GVtYbbiMcit1smsw+a7BrfG5CsRCmYM
	 I0YZFqg5cVwr80zj2CThA/4fc9BwQb7q9U3EajlWX0BaO4dJUgul5kQVxuE6lbcWCjDWv
	 hTHIZO/sK3U6QR+5U/M2bG9oYzBoXx/kL0M4/Sjfvhb5kkim55AoAvHn1/Eozf20TVxJH
	 1cuNFPiJZ7YK1SBXTIbHI5ebcHHtecevyKNDsSc5clYNeojT8TElqOtPpQOdCzwjeGNxM
	 KvHujelRdg6YJhgIdiegQIaumBnmHXu5D41v/6LhaP555Sx1CpyU5h3B7Cwo+5RKcFA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797489902;
	bh=B3/JkXCWIcjk8Sd3234WMbyDGg3jjJfSd9pN3RRKK/c=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=WSMDUXp4Pk6mv6qUS7UUxindj1nH0N8M+aPJf9z5JLGwrqO+7QjtPxNmnMXu5Z+EP
	 Tj2MTmnNIOmVlshy685xOagOLwN95XVIT3hIBW1rFVF/PIIHe33HK1aJxLR9Bb1W4w
	 k8Tr/3XzgR+Ydjdys1eNKQqrjjh7lgteBQ9BzbENr6R3uU1qhYV4m5XVyc56gpA25S
	 S/uUX77LpUOW+DzgdOP3Nj7soxy4kZ3c/p6Y6Zrq4DYdu6nbG7/ZKZWfdgbpMZKOX/
	 G7CkZq008Nx9teWQx+6hqft3bc5b0Ez0+ea9FNnmQgNY1a3tc7gtQisPEKEFTWfhjZ
	 MP3H6RbAqpCpw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 78E7240C87;
	Thu, 17 Dec 2026 06:45:02 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id EADC825C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 06:45:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id DC6F5400BA
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 06:45:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bhz50NeAIujC for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 06:45:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 348A140095
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=sumit.garg@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=mCT4KSUp
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 348A140095
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 06:44:58 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 84C2E44627;
 Thu, 17 Dec 2026 06:44:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 172F31F00936;
 Thu, 17 Dec 2026 06:44:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797489898;
 bh=B3/JkXCWIcjk8Sd3234WMbyDGg3jjJfSd9pN3RRKK/c=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=mCT4KSUpnOPevJB7/NrIkG2jTKXL7UOFYjxeRyeoMaoh75zh8SghGwEmT3wt1Bg3I
 VqekWW8KqbJTygM9CEvVpyKnZyEyBNAIWM81Q6HmNuhgQm/DRMyqQYlEjP8L09PDHk
 fw9tdKUuKLQdIvLrD7ihOgXUCwGIm9abn/1xovAlSu2g8XnCnCWiVLbayVO9bWafDZ
 E1t9i/m2Cp+hdlEWsX66kBFGh0wyPDtl/Bzp+WT1uPCef2OvAflUTCY87dEJExTxm2
 skFR2Gh+qGiQWfutcPDuJOSnYmAxheRCsoy5MRFYRNPiTC2XuNGOE9oo1gq0bijFgt
 /BYc2yMOEVn/g==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2] arm: dts: talos-evk: Set USB controllers to OTG
 mode
From: Sumit Garg <sumit.garg@kernel.org>
To: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Cc: u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
In-Reply-To: <20261013-talos-otg-v2-1-44a6b51ee9c5@oss.qualcomm.com>
References: <20261013-talos-otg-v2-1-44a6b51ee9c5@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:14:52 +0530
Message-Id: <179748989297.26825.7654291829526856994.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1449;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=Io0ljszCwbPbwjFhe8lpnEEU1rdHpymAI5VcLKYZWhA=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVW15EnRSxmmmke6fQwHLTvDXKCZma+ed/uLXPsP/M/
 vXPozCJjlIWBjEuBlkxRZbUr9+mbRP6VxtqdYIHZg4rE8gQBi5OAZgIryojw1aFtp7/N+Y0PP4r
 LWJ969fJ5Ilbe2qvzd9nfvNWQ2OYZCojw6L5fzpO2C3a8ebkvYM2ub3LJv/8IS21l++bgs+RlxV
 WlrwA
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

> Override USB dr_mode to "otg" for both usb_1 and usb_2 nodes to enable
> fastboot and USB download functionality in U-Boot.
> 
> role-switch-default-mode is set to "host" and usb-role-switch is
> enabled. This keeps the controllers declared as dual-role instead of
> fixing them to peripheral, so a DTB from this file does not force Linux
> into peripheral-only mode if it ever ends up booting from it.
> 
> Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
>
> diff --git a/arch/arm/dts/talos-evk-u-boot.dtsi b/arch/arm/dts/talos-evk-u-boot.dtsi
> new file mode 100644
> index 00000000000..aaf04a8f199
> --- /dev/null
> +++ b/arch/arm/dts/talos-evk-u-boot.dtsi
> @@ -0,0 +1,16 @@
> +// SPDX-License-Identifier: BSD-3-Clause
> +/*
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + */
> +
> +&usb_1 {
> +	dr_mode = "otg";
> +	usb-role-switch;
> +	role-switch-default-mode = "host";

With dr_mode = "otg" the dwc3-generic glue binds only the peripheral driver when
DM_USB_GADGET is enabled, role-switch-default-mode is only parsed by xhci-dwc3 which
won't bind here. So this rather turns both ports into peripheral only and we lose USB
host support in U-Boot, no?

Upstream already has talos-evk-usb1-peripheral.dtso for the fastboot use-case, why not
just switch usb_1 to peripheral and keep usb_2 as host?

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
