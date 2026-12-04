Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D002C606A32D
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 16:11:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=FX5+DWs9;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=hUPkoLmx
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A6C4585E30;
	Fri,  4 Dec 2026 16:11:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sSXgIaZuJxea; Fri,  4 Dec 2026 16:11:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0D9B185F7D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796400703;
	b=EBKnFBtVyJemljLY2k8xXuNIohuoXPtTnwgyvxfJDbtyqAq/L3wJqM3M46VvPdtvLQqL
	 qVQkjlUtgfnxO4iDxlDgZgNcGG3+2XYUb9p7F1w2jS9mxML/adTpkI+FCxUEogfWMGoMh
	 1HlS/2jhFEmz3zBnEN+QX0vJGyCih6G8W2n46/b2qrFxFx/WE59Q9kn5RHlcKe2cwEvXh
	 YMMd/5Aj6LkdQQY7jvGSznC5ILjDnZM3AJseFUFZmcvS86H3OSFb0MqVeQRVp2Xxw6/JJ
	 DJ+UXr+7Tx1lWlIMbPmb5E2tzoEdURP0ejtGRcOmcerRvsCEWYzzjXL48qNUCF/oRAA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796400703;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=0QdpdbpjzIf9Nb5Ovr63XGGor2cbq3j3PBguGRav874=;
	b=Ys7GW3wGmhWLZ5L/mCN6BEnFFUUW4JNDSvqVgRJ1mnrSA00cuwja2h3eZ98OkagljcUX
	 aO4AXKLMPtPxk/cAOSwmYvtbDlgOPi5q5OT1egudyahfIK1v3waDZFETn/2OIDWD4KvfS
	 7hafdKLU+xLiiW+7AGZ6w8G9JbeSQEETLEVrJsang/SoeSjqUQ7T++5z+u0+pY/SlAmSH
	 91+ZkVap1K/reAh/lDxFOqX1Xte04WcVF6eJOLdvG9lIEJJDWo7DszVBFyfN2JWNFdAKi
	 o+33Pa3HnN8TONKE0NS5NTV/L7cThFoySN8A5bqMvMtBfpSuiYU0UxBUz96mtbj3XvQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796400703;
	bh=0QdpdbpjzIf9Nb5Ovr63XGGor2cbq3j3PBguGRav874=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FX5+DWs9EWiEq5X86OVFDkq1o/pwgj5hA/hI5HLrLyXC50H4O7SI36v+V/b/XOpQ8
	 1rkDeKRHbjnDmmRuffbrNV7qNU+RsBFsjqpHm9sBh1fN4q7FeA8JJfWugFS4rv+R63
	 s34rAmWFynCL3cCCI5eR3wsLkgYNcj1Vo2cMIjO1BEhErbYKQEcvPU7184r9MF1KCU
	 Pv7igA/yYWF5hrJE7OeegcIBu97BORcgh6e8Cn1WhWSMwKqzGLHk5bR08W5x8K0CKO
	 AjJwU88i9xpxH0Nkcs8Kkf7/IAC2PlW29LOPa7jvAnTNNdO3L+evAglqMmgfiY2eHh
	 G/sgOnMWTGqAw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0D9B185F7D;
	Fri,  4 Dec 2026 16:11:43 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 4AF27932
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 16:11:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 2EBB440EBA
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 16:11:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7byr8O9PJzhL for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 16:11:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 77AB440DD4
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::330"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::330; helo=mail-ot1-x330.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=hUPkoLmx
Received: from mail-ot1-x330.google.com (mail-ot1-x330.google.com
 [IPv6:2607:f8b0:4864:20::330])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 77AB440DD4
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 16:11:37 +0000 (UTC)
Received: by mail-ot1-x330.google.com with SMTP id
 46e09a7af769-84a248254f4so725145a34.0
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 08:11:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1796400696; x=1797005496;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0QdpdbpjzIf9Nb5Ovr63XGGor2cbq3j3PBguGRav874=;
 b=hUPkoLmx05YxOU1KHlgZohuda0zkUF2s3M+uZSWjUcZX0bBqLodQ4zvMxA+pRuM4WR
 6g8351aj4jCeVDn5AAf8RIit8YZPNLVJvcA/R+/B8GEcRLK2lLCpjIet2fr9TRMiKcQE
 nDiFMOMd8Rj3INlZzdBzL+zTC7/Pwj461nCBE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796400696; x=1797005496;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=0QdpdbpjzIf9Nb5Ovr63XGGor2cbq3j3PBguGRav874=;
 b=TxIBpUUd9bHb/9k4tRvJo+zFmgkjHF1f880TZdG2BB3+qd2eGE6Zq/sD6HQ9pesP6G
 0O1I7pvNmzEKW31+qIjuZgQQo0jv9n4RcXfFJeytsZgeVTlZiPViO1FpiEi3K0KVXyAH
 e+erReSdyccEPdn2qlo8p6mGeKjoLVP4+zxpSB/Y3L422L0sqL/lKBOMP1y7ZJJOFeS2
 rywv/oCxtqFMdIWOTn1EMFiyRkTZsZ0QgZhWYzHlVmrPoEN5T0lW/j9BAww8nFtPq09o
 XMy8A+AFOYZbqY+dw35E+3h5LwqRBr95jiAgSLgJdElTJNVEA3vas4vVBdf7ubQNWZ1W
 hrtw==
X-Gm-Message-State: APuU4Z8G9ewYGRxrvR5rC8vxYPxUghLOOEWy62TTE+QxLpJ4WW4etZX7
 dnQFxH+X9kXk+YnDYg3kV3yGULPeI8zlYq+C+jcy0e1v4eSApkKyo2gg2rWCjQMy/ys=
X-Gm-Gg: AZFdTZd2sqHeHlmMXpcZ0DhnV36x/Oli5Nx8Un48nmoUX9RPYraxTUVhiAmGx1w7Ks2
 Q8u0bMQkvUKvy/mqO8MkTihvUuyGwRozIEV/fY3EtPuTDkFX9S1Yi3X1hAj5IPdfuk0L9flmJ1Q
 szYStAuPnyO/UZMQER4//xn15LB01GTT2GU5Y1IOCpFP4JsqiEuTaXTmx4p3tRGzXvPEGwtlvaR
 riLdthsWWYBY1yR6bL+YoOeAuvFrOZ9wJ4G7sT9KkRzue7YnSmszllC52xnm+5jJw01dPwIg531
 JbwiTcEeauP+/ih/VArJ3nv5Xhqm/GnENefNJjPuylaTfmC6Q9DseBF+jgYC+n3MtKuGp5mP+oE
 KE7vAUt0qcL3Q19NQtHzRqAvXUmvCDayBrr0wsSck1HBnPstbtgx6vjkRfbiqVkbje2jClfZ8Pl
 DTyu4tjJuBm7UBG1YYjeCLy8IUDbj4iCYkpayul+k7THlfQUGkWusulaOAMyMTZVh07/Di2bJch
 mMZoD2y2BKQeRblCtebS1X7Hjh8ybwdCQoZoX45s+dkmaAi4kFMrKCEfja8hAiuXIq9P5Gn0lGX
 6ZOESGiAc0A+U9RjyXhkB8MgWr7V5cTCkx1EMIoIr4u0Bcn3zsSuCf7LsYxdVUh0Y/pk4gw6c+t
 b2FyZN1Ix1fu2ov9GQJHEOqN3JD8Z89KWZtYxOAU1gyg84fJIoTWYKxGnS/Y/Hw5dm4IoxBHTTB
 PN6kQXB9opccGMiIw=
X-Received: by 2002:a05:6830:2b24:b0:862:a48e:24c8 with SMTP id
 46e09a7af769-863f89bf83bmr2551072a34.14.1796400696206; 
 Fri, 04 Dec 2026 08:11:36 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-863f8313e75sm2444079a34.18.2026.12.04.08.11.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 08:11:35 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>
Cc: Lukasz Majewski <lukma@nabladev.com>, 
 Arnaud Ferraris <arnaud.ferraris@collabora.com>, 
 David Lechner <dlechner@baylibre.com>
In-Reply-To: <xhkdbzeul2qqb.fsf@mkorpers-koolstof.csb>
References: <xhkdbzeul2qqb.fsf@mkorpers-koolstof.csb>
Subject: Re: [GIT PULL] Please pull u-boot-dfu-20261204 into main
Message-Id: <179640069526.2132058.3191854443505545377.b4-ty@konsulko.com>
Date: Fri, 04 Dec 2026 10:11:35 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.0
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 04 Dec 2026 13:08:12 +0100, Mattijs Korpershoek wrote:

> Please find the following PR for main:
> 
> Fastboot:
> * spi: Handle spi_flash_probe_bus_cs() errors properly
> * spi: Notify host with FAIL reponse in failure paths
> * spi: Add missing newline to erase error message
> 
> Sparse:
> * Service the watchdog using schedule() when writing each chunk
> * Include lib/image-sparse as part of FASTBOOT in MAINTAINERS listing
> 
> [...]

Merged into u-boot/main, thanks!

-- 
Tom


