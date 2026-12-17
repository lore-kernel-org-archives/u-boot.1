Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6347606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 06:57:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Rrjm2IUc;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VshgyTy8
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 35E2A60B3C;
	Thu, 17 Dec 2026 06:57:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id y5qIwsQDIuYo; Thu, 17 Dec 2026 06:57:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7385960AEE
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797490652;
	b=qdy7TveTgehS3r8FUifzUXhU7nxQCkv9wcV7pRksZsdrS0h+czsAPr19lNEcvt0h56Kn
	 mkK+Lnpt4465jrrQ9E2sTzqahlsLVdn6IXPz/k9HyQrHg4A0ubYi9IO9zT/YRu3SS2JPA
	 OtkUj1oPTQYW47HCbSHG86aTmQBJplwyNJWbdPPK00Kd/HLyMscTkDt63PCdw7+C0RXHp
	 h1QLnrNDKuQHcfoRbdNnjxAUvlJpDdUsTEPNRdiZIhSiIJy5CyfL0AMg2yp0YIdLd1G/1
	 8A980aowYVqjxTjF0ESpDINKPjh+RRhg55htpMulFQI3uCrm75LeTaWVBGbeoJ1Ut4g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797490652;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=lK3Ril8oBWLz079fkoC0elBfDThSQ0iPx5ZUlTBEM6g=;
	b=qfa4XsBQF+92zEdsR3HQLILv0EwI+3p6BIhKgao4H1+giqO3FSact3HrSUUZtbD5zc8Z
	 Yrbk79vEeUykd+RElhx2sqelslyDJBUozAMCUntemLXbkdLhF75Ksg8LjM/tmQvYv0Rul
	 JOtXu6fzmMhW0z0B29rPZXctQnNYTd9cxnp77onbDOsya+niIeKE3EbZv3OLCtO0o4+hT
	 Zb+8wZqx8T/FqUpHCrlRB4IMdQdspQDTFYzNIRGHcFFpdB6lHjVvHLMrTyiiuq+g5Ws/t
	 XRdSaMQwmwXEEVnZsH8Dl9SccU8GJ8U93rSbrDbfxlzzYgrKB8/zSU7/Rz9+qT8PkHQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797490652;
	bh=lK3Ril8oBWLz079fkoC0elBfDThSQ0iPx5ZUlTBEM6g=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Rrjm2IUc3WVFMQUgVzO6Wq3/2YRAn7nhXpV01X5MoVFDU3As/amIGZnf7Tj7adk05
	 zcfmFBlYHsvjfpfVV/X5z4riDwpqj+s1OjaZkEMAXT6ESG9a30llAWC/gLJRuiART3
	 ntf7t2X++iW4iJtsGrPCqYBFXAQ4kGDf0b6K4HSvS0WDSZvPhFO6nACxQInEdGFv0G
	 7ZjCAnZC3VPCTcwcnjrYHuvmcg8MMmAOIqbh9KN0+t6F/SKdV9ttqLVVRPWSjyjs4a
	 5JlH2xRIvNWe4eAMyHttlbTJ0Z2LLT+jCau2l6FNVKdKmsIcy1dt1U+JWMA8muKX7+
	 jTU9jS2osHwTQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7385960AEE;
	Thu, 17 Dec 2026 06:57:32 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id F37D8E5C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 06:57:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E5939400BA
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 06:57:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Wn--pRzOunGu for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 06:57:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 47B0E40095
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=sumit.garg@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=VshgyTy8
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 47B0E40095
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 06:57:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4835C414E0;
 Thu, 17 Dec 2026 06:57:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C90B1F01564;
 Thu, 17 Dec 2026 06:57:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797490649;
 bh=lK3Ril8oBWLz079fkoC0elBfDThSQ0iPx5ZUlTBEM6g=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=VshgyTy8sAK6eik+MPi/RdIez1K+2jezbMXyHKEvz5giKKL78nQkLdqLuQZYD1vIJ
 ssXGVgJPqrB7x3J4EXezaxYPtC8EP05BK/IMRc+bhmSTAhZNVew3ttYxmlW/t9jFYr
 0pC0NhlsidLVoOSUhhadaoBChBmXMfCZtk5BS6VEAJ8jFNMcIHoDrh3lMJqimG8aDZ
 afLin9oyIsvx64FltjTE+VnCYnXEXYI7XsktcGek14b+sCKVarOMxn0l1QNGwB044U
 kaaEpaCuVtNRlzszVom4qlYfRrisE+0AHKx6WgV/Gfh6azmXOKDu65r2p1JDzYwt4C
 zW1M1OLN0LBSg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2] arm: dts: lemans-evk: Add SPI-NOR flash node
From: Sumit Garg <sumit.garg@kernel.org>
To: Vandhiadevan Karunamoorthy <vandhiadevan.karunamoorthy@oss.qualcomm.com>
Cc: u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Aswin Murugan <aswin.murugan@oss.qualcomm.com>, 
 Sumit Garg <sumit.garg@oss.qualcomm.com>
In-Reply-To: <20261016-lemans-spi-nor-dts-v2-1-70307aab80c5@oss.qualcomm.com>
References: <20261016-lemans-spi-nor-dts-v2-1-70307aab80c5@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:27:22 +0530
Message-Id: <179749064293.26825.12603340584068568245.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1285;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=LuMu4OEeSIuC3f4iSN2szt072rUXdUMX1/PndJx1ATk=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKV26+pfnaRO2ZmLZJ1tkIm1Jjr86bKB0+SPboirq+Lu
 8OxIJOto5SFQYyLQVZMkSX167dp24T+1YZaneCBmcPKBDKEgYtTACZyqJ7hf+oLjR9H9yafTTPN
 OTDHymphzcMWybTfl4LsXV9ZLNaPuc7IMGWR3sM5TZbSK6IWSfFX7H0jvXlu3o+tUbv/Kk8vbpT
 p5QYA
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

> The SPI-NOR flash on the LeMans EVK is connected to SPI21 (QUPv3
> wrapper 3, SE0) and routed to the SAIL hardware. The flash is used
> only by U-Boot during EDL or recovery flows and therefore is not
> described in the Linux device tree.
> 
> Describe the SPI-NOR flash in lemans-evk-u-boot.dtsi. Keep SPI21
> disabled by default so that it does not affect the normal boot flow;
> the recovery flow enables the controller when required.
> 
> Signed-off-by: Vandhiadevan Karunamoorthy <vandhiadevan.karunamoorthy@oss.qualcomm.com>
>
> diff --git a/arch/arm/dts/lemans-evk-u-boot.dtsi b/arch/arm/dts/lemans-evk-u-boot.dtsi
> index cdd3d32f61a..f17347b1f2b 100644
> --- a/arch/arm/dts/lemans-evk-u-boot.dtsi
> +++ b/arch/arm/dts/lemans-evk-u-boot.dtsi
> @@ -17,3 +17,28 @@
>  		      <0x0 0xd3500000 0x0 0x2cb00000>;
>  	};
>  };
> +
> +&qup_spi21_default {
> +	function = "sail_top";

I agree with Tom here. Even if Linux doesn't use this flash, it's still a hardware
description and belongs to the upstream DT (it can be disabled by default there). Also,
overriding the pinmux function of an upstream node in -u-boot.dtsi rather means the
upstream DT is wrong, which should be fixed upstream too.

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
