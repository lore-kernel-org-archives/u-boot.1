Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7644606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 14:50:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=z+975vMo;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=trOaGjs3
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 617B9606F1;
	Sat, 19 Dec 2026 14:50:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id o7Rzsb4qAnOA; Sat, 19 Dec 2026 14:50:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 395376067A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797691847;
	b=LbfXX8H8JKvP9dr8E83Vot3nuBw0OGtFdHRohcUJE2vdPVNFxIANUMyAh69+ltdZW6Ei
	 HDCj2UMhopX0vcaPcoIQ/GCYfptz201YjNQ9mcjKNnPVvusfzAwvFrTThjoCz8FnhAII/
	 yDLyi/t+Vt4u1cs9T/PfALO3f4Q7+IDHFX179g2uQxaUB6aAsAoZA1az9lGU3+djHWeD8
	 k+Uau+FuiT5042mKUQyjOGozhLQVGW5QxJslPH93f3w9cUvD8zUnRjRYaZ9D2uZNvsqVt
	 nQud1he3HGedjFy8fhnx08FANnueGowRhczSzsk8Rj3rnMC3I0q58fuwEze3o+JSPxw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797691847;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=nHWnzbInb6tn1IlP2oS9umG2Dj1jjmIvdLaGT6G7CCI=;
	b=IdoAZnGJarUM0MtMAEOJZ2Z34BpFnVATqcdpZE6Bg+VhAPQDIto6JlO0IkoU3OG2l1em
	 rFR/GoTbQKb3H9fRRQuwmYoJisKqxRHnG+Vk4Cde1PTZkzkucaLgJj5FWiaTuWt6czhtr
	 sJlqS5hymhOkJ38TxpBHeih5V/MH6WV/hESGBZ4wyNBlcCAC0anL4Ir1cNBpYYDjh9avB
	 9XqTtEJQLQ4rM/K1Vi+Vs4uEQXkYkJxxAdjRYYU/+wleWI6l4nMrVQymxAzuPySwz6/qX
	 w9Jrr7Ri0G94Loe4lqO2o5uy+p8ZrORk5obu+u7ZjjIyuNfpIMBXg+Fmu7Ghpa/Od7w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797691847;
	bh=nHWnzbInb6tn1IlP2oS9umG2Dj1jjmIvdLaGT6G7CCI=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=z+975vMoPXpT7Rq2Dgu0uv86QgNk0de8U8hX4srDiFXLQVZHEaWzHJMlPEhN4uaRb
	 EoAtLhL4noCIdVAGxqCmBlEXMK3Lv5mv20I6mULedOMI2InVeGN0P9v4KTWRFrkpCU
	 v2BAmcv8iV7zyvolTEcrDHFDgH6BklL8+NpTwP+F3XJOb5BzSjuUOSIBjzJqWf26MR
	 41e9s76eCxyhzumcEXLD7c4CpN2hYGsBWgrPyQRobgkFWLxWg4aIgv7hpBq+Z5OMy9
	 d0lhyicu0qXo95yKhzx/f9lxTvDqidGaMv9z8ZtWztM+oUbrQx5sufERz1aOrIYseq
	 HvET9IE1HvdQA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 395376067A;
	Sat, 19 Dec 2026 14:50:47 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 98FD86C
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 14:50:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 7E7A3400B5
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 14:50:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pTBAgTesej0J for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 14:50:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org DD36040063
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32a; helo=mail-ot1-x32a.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com
 header.a=rsa-sha256 header.s=google header.b=trOaGjs3
Received: from mail-ot1-x32a.google.com (mail-ot1-x32a.google.com
 [IPv6:2607:f8b0:4864:20::32a])
 by smtp2.osuosl.org (Postfix) with ESMTPS id DD36040063
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 14:50:37 +0000 (UTC)
Received: by mail-ot1-x32a.google.com with SMTP id
 46e09a7af769-847ac7ccd85so2509860a34.3
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 06:50:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797691836; x=1798296636;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nHWnzbInb6tn1IlP2oS9umG2Dj1jjmIvdLaGT6G7CCI=;
 b=trOaGjs3mAzrLdIvYO1xM4oHP+zUEhQT0D8hBC/VGgrCUbuFTViFEf2m0cgUtnxjx6
 2A8q5J1UhHPCQowYcO4Gq1YjmzY9al/tzHjk8NYvvKMt4nT0oOQebS7HNmDXoKGJPgBw
 sHBlyTHfPfbUfSRFt+W8HYQsz4/+QHJtF6r+M=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797691836; x=1798296636;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:to:from:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=nHWnzbInb6tn1IlP2oS9umG2Dj1jjmIvdLaGT6G7CCI=;
 b=085WPfuVIteryZ+8cbojLV1THa9f4pB4fD41MVZ5pAVmvIMKetNNSBs4/scBec78yX
 by1DgFMgxNAZl2y2M9wN0Y5tnhHC0pmQvYJ+JkGfCoiNBLg7dEgsewrDctT+1SXvPTWT
 QZ/iTBQgFQWGioE4cwxDb2XtxBHwZ59azBH9GnXRSWeAFirCuqF3aptrLiH/Y+I3kK+A
 F/dsL7kEhq+x4gDjmddvuIyktlF7quSzercyeyT1Kw44co4gfo7hcy+7+zCj353cq5Na
 ZIkJ4N1hzKU4c7979LWfZjIRI+AF3I9bXTNIrbnS5p25SDCpx0WMF34JmjLfPkbq4U5D
 F+2w==
X-Forwarded-Encrypted: i=1;
 AL+hErGO/grDAmzilAYaT41TAVNBnCe0zUvcLY8x678MoUPg+dXdqNcNLFX73dmSpiq8mng4JWuFyOU=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uF0H7DezDDeKqnv7jNPKx6PStmjibSTpt2g24c2L3MjV5P4d2wP
 uQKQ3oACMK12+7QSNH5/u6bnpTliUL7pQH59SyFRbNfMb8H7VOhl3gQWcQZNxSOcJ0E=
X-Gm-Gg: AZFdTZc/njYrB2INlBakh875Ku4sDoeAD0k2IWpX3VrkKL26NtVKiyJmDXLvRfQXe+P
 nwielmg4PPJhYeWsmCwla880GcGIGgJi2+WdVlDCpCcJV8uaQRW/eqZtMYft5WGritZfYLQEXe2
 4kVXHpZGe5FOnmhWRjL650DzFwPxQUWfTEWHtufC9M5rk/UdpzchKqKoLUEUFiBgxRdpc3P+nQX
 EoXnVPBW0cxOh7CQAmWau+wAS2gVKmKqy+TNKYmzxykE8BQguiDVY7WkCDwlZNDAc5NlMq7AGVy
 wZvARB00PwoF1eMlq+cr+jzPDhiKkkWm3Pz9qEPAbvVf3FcJ2LItJFIFWjd5R492Oyu9vgWs9G5
 uQR3kYNwUMUJ3IQCDWlFRUUC4pphoUqxfph0T5T2euv58Cls1VGxeK+9JIsAhGjEQlY/mrqC2eY
 pkscR/lsnw0XgEwwHWyjMQxW9uwTfi/WDhW7piVMm8e14+UJ7hkulrMNLFXy5xhQX7fgh2zRclh
 Aahf8Q2IlZAvmL4BfFLgGcFuxm8S4fUpxMmIXEHlElYDjwLPPe3RDC58gqDDnHuYTw+7ItaIH4X
 UYCe3yLoto97vLWQgX+pBdXFAWBGWRiABubw7/KS/svzb9ZFJa6liL+Ec/Q9q1mONJR4aLjde+z
 gfbF/zDqmESiWgoQndB1bMflJ2lCLZ3qUf7nj0uMDLWuTTjzgmgjevwTU1HDFOsywd0EmXo0rs1
 zMf2exkjxmmxkITrM4MdFc2Ubro1d5qtie/svnhtQpAOaKXSFZ1zY=
X-Received: by 2002:a05:6808:350b:b0:567:caf2:9540 with SMTP id
 5614622812f47-5853e572d1amr1562296b6e.1.1797691836528; 
 Sat, 19 Dec 2026 06:50:36 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 5614622812f47-585664aad72sm1323205b6e.8.2026.12.19.06.50.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 06:50:36 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 hristian Marangi <ansuelsmth@gmail.com>, u-boot@lists.u-boot-project.org, 
 Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
In-Reply-To: <20261208090012.3602409-1-mikhail.kshevetskiy@iopsys.eu>
References: <20261208090012.3602409-1-mikhail.kshevetskiy@iopsys.eu>
Subject: Re: [PATCH 0/4] arm: airoha: an7583: dts and defconfig fixes
Message-Id: <179769183544.2134190.6265583701798192101.b4-ty@konsulko.com>
Date: Sat, 19 Dec 2026 08:50:35 -0600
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 08 Dec 2026 12:00:08 +0300, Mikhail Kshevetskiy wrote:

> This patch series fixes booting of an7583 based boards.
> Patches 2 and 3 are necessary, patches 1 and 4 are optional.
> 
> Mikhail Kshevetskiy (4):
>   configs: airoha: an7583: enable position independent code
>   configs: airoha: an7583: disable ENV_IS_IN_MTD to avoid boot panic
>   arm: dts: an7583: fix scu node compatible
>   arm: dts: an7583: pon/eth pcs nodes should be disabled in the common
>     dtsi file
> 
> [...]

Applied to u-boot/next, thanks!

[1/4] configs: airoha: an7583: enable position independent code
      commit: 4453b284fc085cc8e2368c0c9e034ca7d2d9e05e
[2/4] configs: airoha: an7583: disable ENV_IS_IN_MTD to avoid boot panic
      commit: 1dc8a7a77bc807281cf5edafb7b1d60cf4242ef7
[3/4] arm: dts: an7583: fix scu node compatible
      commit: 1a293251b72548c13a9a6ecd71c70aa526677f1e
[4/4] arm: dts: an7583: pon/eth pcs nodes should be disabled in the common dtsi file
      commit: cc235603985374249bb43fb455671abaa538fc22
-- 
Tom


