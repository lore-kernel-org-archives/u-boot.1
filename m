Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51193606A329
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 07:15:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=EzQ8h6KO;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HJGME5qf
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E7D4060B55;
	Thu, 17 Dec 2026 07:15:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jwput4nL01sX; Thu, 17 Dec 2026 07:15:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 33F4C60B3C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797491705;
	b=TJ1uw3nX9sppzt3tIsVm4i+C6zLvKMkQ7olUWgqJ2UO5yyJ1+NhD8Ozewm93TJ/Z6Hkk
	 gC0T+f6GxnwnwuMg2gEnbuWkC/m6rK0gLf8sZ2plK6MXNhcVbhOuZ2OxmbPceZVIunKnt
	 jpA+wYEoPyueErd7ssJf/oLNvZE8C4mZNeG0msLMWd97rkZ/H48hNTktdqLbkcobDdwpG
	 A9zziV/a7LAcPRmZDDVFz3dUbWTtKwE+QWHMIjHMgi0l8r2+rHat/i0Zfgbmxb5nZ8WQx
	 V8/MvC5mBJAJyKAsT/n1WEPuR0i0t7CixCu3q6jdxdYEs7sjCg7J3RQTbi5uUMELC/A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797491705;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=AB4/IsgN2fJc6OjXGKoqEc/gl5CKV/gH25DoVyA3Oz8=;
	b=Efya4DyQFrC4k5/yU1f14l/+86tl60Fe0xNgck3azUo89nV4dyuWc62PSDQbg8OgMkav
	 Ya6EbGraTEeC78HapYfOoqRNvTWDYyufnfCJ8lUMDIuTN6jYJICbN76O+r3xJ5jlWl08U
	 Yxpz5LTxkTR81hO1ainp3W62YM6rKgP/IXcNg0ZgH6XBXhYFUvo271hhMiGkOPm7pjm1e
	 pn3c9D6FzHczHH4B35jzwLHqL5sbJkDgn8ZMP7Sqq0gAX/wvigkJHyOBPY8ymg/8ZWoDj
	 /IkCAK0h8kGIw49UL14SF+T++eugGx1Rd+bEHbwyLGv6pbSeM7fI2j7pGgXt6mhuIUw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HJGME5qf;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797491705;
	bh=AB4/IsgN2fJc6OjXGKoqEc/gl5CKV/gH25DoVyA3Oz8=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=EzQ8h6KODh8Uwhtvqljt5bbBLT2g2cbF2e1kOddcE69Dj5FZbFa+MauSL5XRMNmTm
	 PBg6Z9JM05yxgyhOGpBE8rLlUzAbLBqfTlS1pLgAePRqJbzEDkvyf5qtnSeJIlcy50
	 p7Es3CBHkCWyyN54GfUNR0QTFk0WdYZFfSxGUbU3jrKYs3srKwOGIRFh1bls5w5Je1
	 VEghWW0a1HuRnz3qChpqeJ4u/D4ge44FZxh8OK17CHqadlR/P8xjEGI5Am3MVCtiYF
	 l1ahuDvr63cY6o4taW9lULxCuGwKZyrz0+qMB8BUoHBXf4JCnTLo4t8qza/e6szDG4
	 PvbyBZRnZ7QDQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 33F4C60B3C;
	Thu, 17 Dec 2026 07:15:05 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 58FE575E
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:15:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4B23160B2D
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:15:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 887KLqkUypdA for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 07:15:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2141C60B51
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sumit.garg@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=HJGME5qf
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2141C60B51
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:15:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4B7A243D66;
 Thu, 17 Dec 2026 07:15:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCDC41F00936;
 Thu, 17 Dec 2026 07:15:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797491702;
 bh=AB4/IsgN2fJc6OjXGKoqEc/gl5CKV/gH25DoVyA3Oz8=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=HJGME5qfhv1PWEX5ad334pgdfPkC+AwtcGZhFHBcu5oOurET6MHQtY+9gQ521xS20
 KivrsAQaqzkFOTrCbr2oRMnK6w6pyf56doqHH9GUoRzZ5Vyx/0Zbj7MsoG8N5MMQ8P
 9jOSVh4943afVvp17DLf0+AKnn26TLZvyA1Nh9SZ79frMr8fj4zmNGO0Z/lyKjWH/N
 xYlOADIGn8NVfAxJbcGQhLgvjCesQmD3zUZ3faDcEHuLB7gTHUmGJ68mvX6oyYtvtx
 hrf102XQEVLVTUSABoz0bLXrEwzS+qTjeGRtF/Wa81h+fKObWOSagaFJ+HrrKzO5A5
 9VbaK6OZ/zTFw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] dts: monaco-evk-u-boot: add reboot-mode support via
 PON/SDAM
From: Sumit Garg <sumit.garg@kernel.org>
To: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Cc: u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
In-Reply-To: <20261021-monaco-reboot-mode-v1-1-41cd3c8f15d5@oss.qualcomm.com>
References: <20261021-monaco-reboot-mode-v1-1-41cd3c8f15d5@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:44:56 +0530
Message-Id: <179749169673.26825.10532326158050361389.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1394;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=WTdL2iEmnEeYqmI5P2NX0IoBd7MvlpZcW1ULjm5Schc=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVu7+kuppHnA17HvHcSzDpd2rxgkdLdDUyAqb+05gr/
 sPmx//FHaUsDGJcDLJiiiypX79N2yb0rzbU6gQPzBxWJpAhDFycAjCRXa6MDB0H7BRu7nwVoOD8
 efXEOoPKufuUQnaXe8h2WrmsiqgWms/IsF31ZesD5g2LkydY3kgP5NZZznxox7vUU1LvX/m+2/v
 aiR0A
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

> monaco-evk is in dts/upstream, but monaco-pmics.dtsi that it includes
> has no PON node and no SDAM reboot-reason storage. Add them to the
> U-Boot specific dtsi, along with an nvmem-reboot-mode node that maps the
> reboot reason to the bootloader and recovery modes, so U-Boot can
> read it and stop in fastboot instead of booting the kernel.
> 
> Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
>
> diff --git a/arch/arm/dts/monaco-evk-u-boot.dtsi b/arch/arm/dts/monaco-evk-u-boot.dtsi
> new file mode 100644
> index 00000000000..5520d111864
> --- /dev/null
> +++ b/arch/arm/dts/monaco-evk-u-boot.dtsi
> @@ -0,0 +1,36 @@
> +// SPDX-License-Identifier: BSD-3-Clause
> +/*
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + */
> +
> +/ {
> +	reboot-mode {
> +		compatible = "nvmem-reboot-mode";
> +		nvmem-cells = <&reboot_reason>;
> +		nvmem-cell-names = "reboot-mode";
> +
> +		mode-bootloader = <0x02>;
> +		mode-recovery   = <0x01>;
> +	};
> +};
> +
> +&pmm8620au_0 {

Agree with Tyler and Tom here. Please get these nodes into monaco-pmics.dtsi upstream
first.

Also, this patch and the other two monaco-evk-u-boot.dtsi patches you sent separately
all create the same file, so they won't apply together. Please send them as a single series.

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
