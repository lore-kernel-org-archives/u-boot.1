Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90CC9606A688
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 08:42:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=yVsNdCjW;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=McN30cJ5
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6E6E560EF6;
	Thu, 17 Dec 2026 08:42:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pbs6bQXWbox3; Thu, 17 Dec 2026 08:42:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B2DD360E9C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797496923;
	b=PXMHRTYLkvBWcQx3ChdEERZHYHaEjsTGq56L53QYqARZailFdkMyRGAhxpwK6tYnRhz8
	 14e+E0QVfEVuWjJdPVBOO05xQXROtoVDSSWkuojyGK+hkDPaCLe68Fol5Lhu55OlSA02k
	 09a9cBw4E9iVflqqXvg2WEeiKJDSdVweK4F7Lm+CMTZbBTlvDrlDP/rMPB2F+TGI3Gsiy
	 sB3Hix9PdT2OAD9ZWqQ0jM70hwetnHRSJVEa70m6yHhGyESAG1VhqowcxIoWqKEy9HKu2
	 wJQezQObIV0ML/H27UpWR6Pg0rVMWTlvoQOQXfdb04mtHvQ767KHFY3hJoWE8C9ETDg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797496923;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=HlKcfkFDCIL+OFnuu8BAhGqhRTAe/42Ey+F6KrXP4UE=;
	b=WdJ13MLizR7HuP/0g3NUWwkcbP2iembtB2f9Tq90PuHXomk2DChDoO3vby/F5HsSwn7t
	 2+Isl7I1PukkuKHGGKgmfTHbQdi0xpwjHF4C6oAFVuu5LEvsSpeg7m5ShOlKU4L/r/hxb
	 hq1VoigeYZ9Ln6IpkVYYncjjk/1wR5LbSGoqbBcZHH/TFyoQ4VBT3u9ycrFLLxsGYWISI
	 wutDuTYjTmTs/dpV+FTaqN9v4eP1R25FLumXDqwAo07Xha0ozvCdFbdhtJUUrKaKsLuPD
	 fd30KwBWkwxP6FWHvkTNMwcqmmN6TzaBTDCV7fv+E/wkyJnSDFFDi/lrE10w5sg9/sg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=McN30cJ5;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797496923;
	bh=HlKcfkFDCIL+OFnuu8BAhGqhRTAe/42Ey+F6KrXP4UE=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=yVsNdCjWXK+GCBHcm9maURTKMVXKLPJrUM4nyiiTHufaSlRq4yhHFB7jaCKtfJUGJ
	 Kf+pv4ekER5oxxp/k68XJGed+fVo/QA+1nwqpW2pMD18WS0gJFlm/3xRS/o68cHbSb
	 58C2rP1AOxDIpwDp9g7HJOShHnGTMiziYnXu+saoPskNRYeP1QiO45ptz89k11nv80
	 ErKwyZvFDG4g1IGZ6xXEwHNlQdIY1n+nQrvfA6htB3/JGxHIZNoOMH8+9A2krIoasN
	 ASC873eB125m0t69EzActCXgei3AjxrAaAs98bhwmttIVIdU/MqMXegEB9DeiR/QK7
	 vOG1RqOLjiHdA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B2DD360E9C;
	Thu, 17 Dec 2026 08:42:03 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0C745D7
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:42:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id F273460EF5
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:42:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ufiKhK4CKL-i for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 08:42:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 47BFF60E91
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sumit.garg@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=McN30cJ5
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 47BFF60E91
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:42:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B8C534396C;
 Thu, 17 Dec 2026 08:42:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 191F91F00936;
 Thu, 17 Dec 2026 08:41:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797496920;
 bh=HlKcfkFDCIL+OFnuu8BAhGqhRTAe/42Ey+F6KrXP4UE=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=McN30cJ5eCPmzgNoi87vXnyOI/eEf7eL61FyKWQpLjo8POp2Bv8AP+azrrpvpuCMF
 L15JOwrB5M+IP7AkjXbyuaNkKS/OdPdr75p6vK9xGvtzjzp+iDsZwt00amn5zdo3ad
 HIDEoG86Id8DUDAXSFAWasXk/IkpAV2ux4BnYOAgRj2WpH9qrkIP+5+NS9R13/hu+9
 XimEfBwWWYqorKwWlB+W7e6LJTnhQ5G2QPNJswnPB3q69Xb2+6LGgdUY0R5sdnLTV1
 j8HUighG082EI+mMYykoY2uoRB2hC4w0+mRjA24XtkMEzCj51NBHPYBXEvgnbKlqRA
 i+yhviRXje6hg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 6/7] arm: dts: ipq5424-rdp466: Add GENI I2C nodes
From: Sumit Garg <sumit.garg@kernel.org>
To: Gurumoorthy Santhakumar <gurumoorthy.santhakumar@oss.qualcomm.com>
Cc: u-boot@lists.u-boot-project.org, u-boot-qcom@groups.io, 
 trini@konsulko.com, ilias.apalodimas@linaro.org, peng.fan@nxp.com, 
 jh80.chung@samsung.com, sjg@chromium.org, Michael.Srba@seznam.cz, 
 Varadarajan.Narayanan@oss.qualcomm.com, balaji.selvanathan@oss.qualcomm.com, 
 aswin.murugan@oss.qualcomm.com
In-Reply-To: <20261021125003.2948090-7-gurumoorthy.santhakumar@oss.qualcomm.com>
References: <20261021125003.2948090-1-gurumoorthy.santhakumar@oss.qualcomm.com>
 <20261021125003.2948090-7-gurumoorthy.santhakumar@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 14:11:44 +0530
Message-Id: <179749690412.26825.17638422391250854890.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=768;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=NfRd5MsuOqq8lYg8X2w7VqMotj8ygLsTAkpAfGul0Fc=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVF3j3uLfvUJwZ/YpFdav9F23RW2ePM+2cOE01a++kO
 V/CRVd6d5SyMIhxMciKKbKkfv02bZvQv9pQqxM8MHNYmUCGMHBxCsBE7m5l+F9Z3xN8tz0lm3Pt
 7AjfrNdaBTrGIRW1N/ztapZVZYiej2dkmC5Q/SWpZJYhb3vI5NNHvdKdLriqZbXGCPdbyK3I7Jf
 nBwA=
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

> Add GENI I2C0 and I2C1 nodes with 400KHz bus speed, pinmux
> configuration, and 32MHz assigned clock rates.
> 
> Signed-off-by: Gurumoorthy Santhakumar <gurumoorthy.santhakumar@oss.qualcomm.com>
>
> diff --git a/arch/arm/dts/ipq5424-rdp466-u-boot.dtsi b/arch/arm/dts/ipq5424-rdp466-u-boot.dtsi
> index 56677cd6f6d..1e3c56428e1 100644
> --- a/arch/arm/dts/ipq5424-rdp466-u-boot.dtsi
> +++ b/arch/arm/dts/ipq5424-rdp466-u-boot.dtsi
> @@ -38,3 +38,66 @@
>  		status = "okay";
>  	};
>  
> +	&qupv3 {
> +		i2c0: i2c@1a88000 {

These I2C controller nodes are hardware description and should rather be added to the
upstream ipq5424 DT first, they will then come in via the dts/upstream subtree.

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
