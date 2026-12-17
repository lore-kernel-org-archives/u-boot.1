Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B762606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 08:10:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=JilWX6FV;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bvtMTsbo
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D4A4940E24;
	Thu, 17 Dec 2026 08:09:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YbhironeNO05; Thu, 17 Dec 2026 08:09:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2F00640E05
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797494997;
	b=hyLxQyxfETb54uJGJQoekqkTV1FbLdSrO+MBuranPiIDdONfbwVL8LIawr1khzPQqUHw
	 PH0RP/34m8LsO6C9+XoasnvXbUKq+rv9KdpaYHCvPiHzpQz4OkkPPr/l/qeBKVCbh58wl
	 2HhVPeAYlXthOQ4vGQgOX9DCpSiea8e3IlzHMWu8NlY5VEHKaWMNE8ypzzhVv/iFpU0Xs
	 a8IJU3omrLIb+dTi0q0/qUsLH+MWZt20KYoZMu96TXURqpe6Upy3I6R+EWZ0mQKhzT7A2
	 iWCrDdhradaFkLKNSdQgQwDNqXDmC/OXNkzzZfkIHNqWnNff7Ql8Bidf9HxOOZorp8A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797494997;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=YEyVVazqHt6+kC92+5NTVX7Xw6eOBHYRndLHOG6XZ4Y=;
	b=PgDX1YWVw2+ozJr/8Nt+Bu5shXZ3xefHxXleezFtcjwWpUotz8Szc98Wb96yc0Z3jKdg
	 zPoC8E39qkzYKgY9i2KdrFulGk+1TrFd7OP1Qjkz3IDFerslhKZrbyprQCYR+wtb1D9nm
	 u77M6Q1lRWFYy88BJPfIu938KzQzwfLuqQwxe7Dmhoq5gzvnc3+0rthYTEUtl71VRS2vo
	 zHAET7IHjq2HXR2bvknEMR3gzTDbXS+MsKJnNrPrxLxtnqGzfQWnAvy/r1CcF3+2x7lg/
	 aJXVpr8w+XsCYszL1z/vxbosgkkjTDKeR47yBv9m+W5rbLP4nltARUvMcNvzBtBbcfA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797494997;
	bh=YEyVVazqHt6+kC92+5NTVX7Xw6eOBHYRndLHOG6XZ4Y=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JilWX6FVYf8EHkoHDDvfgXAmJZlX9SsK8/X6ohW2rJRrc5rrL+JbY355Kdg0uC132
	 eOgRN6JJQzMTTIJwa+A7nplg789/MH2avOnvkLu0Uai6WSnXMpBUg5BhAXTUki2P7Z
	 rPdKctsFCTY8sedrEpTp+kQkmuvxFNey5jf1I8PT1E5lqZgZiYCuwXLQdsFtzXPuok
	 Pc8SAuXlo6VzhCPxgfaqzc7k/rzMwihGdTMt15o1XM0xE59Opwig/2dYPOBNZy62ph
	 VakjfhZPTl0dm1//4vbmTU0cCSVTeJRmTCiibV7sZrLEcHOu9V6iILsSmo3wSTty0Q
	 MouECog7eZEOQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2F00640E05;
	Thu, 17 Dec 2026 08:09:57 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 5677F25C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:09:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 33C4760B49
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:09:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lIoggcq-rWkA for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 08:09:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7A2E460B51
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sumit.garg@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=bvtMTsbo
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 7A2E460B51
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:09:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0B34B61FAB;
 Thu, 17 Dec 2026 08:09:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CCD31F00936;
 Thu, 17 Dec 2026 08:09:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797494992;
 bh=YEyVVazqHt6+kC92+5NTVX7Xw6eOBHYRndLHOG6XZ4Y=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=bvtMTsboqYGDk+YtaNqNbl08Ore/Kvu9AWklzLmpAEK9bvvRXuAusq6KYLqGpsxmB
 4A/iEsH7r4HJ4BBaPBk9qj/Y/qp139LN2d/bw0u4I2o9D/TfBn1wk6e2NwxrrXOVdI
 8cWugJWon6o8bo5sP24g351Pd4zxZsz8cP85IBEfN/aR2VwUi1t5k5O28ipo8DY6E/
 zq0DL3NgvJfXNY06XIxwbv8PeaUJV/peRz9dk6IIo8ZTUcnGve0X0R4kWJO9eOdgYS
 iGAtFtEukoamSMsjHxDyV3AincwMfXL6C4kMq3ER7wFIaWcPugd/jawaT8aOlgDFH/
 6w2S3rq6WRzyw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v5 2/4] configs: add qcom_sm8550_defconfig and debug
 fragment
From: Sumit Garg <sumit.garg@kernel.org>
To: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Cc: Sumit Garg <sumit.garg@kernel.org>, u-boot-qcom@groups.io, 
 u-boot@lists.u-boot-project.org, Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Tom Rini <trini@konsulko.com>, 
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
In-Reply-To: <20261124-ipq5210-v5-2-b509d2b05180@oss.qualcomm.com>
References: <20261124-ipq5210-v5-0-b509d2b05180@oss.qualcomm.com>
 <20261124-ipq5210-v5-2-b509d2b05180@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 13:39:42 +0530
Message-Id: <179749498246.26825.3567255894297767822.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=931;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=190GIDMxIbuwKb/qs9CFDUCPQ8x8zD2F7RrXhzejv+U=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVZ5ys3db7N/PJooOT171iXb5g1nOBZ87/hJ5mhApfN
 fVs2Jvm3VHKwiDGxSArpsiS+vXbtG1C/2pDrU7wwMxhZQIZwsDFKQATiRJh+MN56W6JenIZ7wvP
 3uaQx9ohjwQFVaynd96b1HlvbfqJuYUM/3Mjlz5mtao80C7kJt3wakFO6K2GFVumH5vukvO6a2O
 uLhsA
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

> Add a defconfig for running on sm8550 as the first stage bootloader and
> associated debug config fragment.
> 
> Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
>
> diff --git a/configs/qcom_sm8550_defconfig b/configs/qcom_sm8550_defconfig
> new file mode 100644
> index 00000000000..40f7c857007
> --- /dev/null
> +++ b/configs/qcom_sm8550_defconfig
> @@ -0,0 +1,16 @@
> +# Configuration for building U-Boot to be flashed
> +# to the uefi partition of QCM6490 dev boards with

This defconfig is already in next now via commit dd956c62c22 ("configs: add
sm8550_defconfig"), so this patch can be dropped after a rebase. However, that one uses
CONFIG_TEXT_BASE=0xaf000000 whereas the mkmbn table (and this patch) say 0xa7000000, so
with the next patch the sm8550 MBN load address would silently change. Which one is correct?

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
