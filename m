Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C890F606A320
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 23:55:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=wZfluobA;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=gfcDci1+
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9F94981EF3;
	Tue,  1 Dec 2026 23:55:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id x8QRvf9wn15j; Tue,  1 Dec 2026 23:55:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org F389981EF6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796169358;
	b=aDQf0G29mHgyu5rRQAYfd7ooFsmwIX6rSqMvmB6y2cG+OEOBANMAXXb2wou5lacA2UtE
	 T2Cb6BZziJqo/kUeNxZZogmBg9DIWmbtMlJOxv8qz0ibYzFDJemLf4r1P+zcOCnEWQ2+B
	 fX1FO51xmtr6yqvyxbBa5ao3XAKnWGSnVDHMsno6Dh5oc6Kp8nVKoUFFUWPze+PMaBNr+
	 XCYLL/oXPZEMgLbpYDmjZwC/sh1ww6QeLPOq746bPUwEJju+KJNSE624d6IxtEyKOXmzx
	 YCLaJZ1oHd4OCZq4Em6yN1Xnyb3jEhjA7xTxYJLFf1GS44jOuvAh9OX3GWGujJi/JMQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796169358;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=pxPyLUp9KreYymE1kq+Xg92aUeu1loc+BzW3yqO7JFM=;
	b=qg8F7um+Xs7deFQySzUX0a+i9vcdc993dPqI2zxme8IiYOQeEPkbyKTdevEiHVKp+1Sc
	 TczFv0wvIn1aDmraaPx6hiO+V3xM3dthqaVlqEugAuoBHbixOLoCWED676QxBPTq7bWBD
	 S63gwzX3BNqqPO/4CRIVoOY0eVIhVEslDQwuiBhG8JrwRpMM0Ny/F0iVqnGzo+IknUpcc
	 isMp4I+duPDfGup5zlsS3n1lE9UXJWEBPBVvlA9FpWArpZLQaYcfmQiAjWF45HnQ32YNT
	 0VYrVxATRIDKbcfCG2x2/dKijm71Rssft5E+rFKVknol1EssUbnXwVd2frH4IB99jcA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=gfcDci1+;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796169358;
	bh=pxPyLUp9KreYymE1kq+Xg92aUeu1loc+BzW3yqO7JFM=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=wZfluobAQB/DIoQPx4vHsC5PIxQRAlNl+UrBoVFrpe0Yec3UWftqCHDYobmk9jUv1
	 M/b4eqH0PbnSN/Rop4uQOKmJaO5KnseIe1ofssCRbhiFVynaSU58uOOdw8jT1WJMxS
	 xUJKAEJNHyH1pReNMgNT84v/2BITdeMEkLkQ2Esvwup8UwXlUL8Vr3D+6gnbVqoFH8
	 sXGJLru1HNdNDjDDlaveOuTDl3kOhpSrdoQOuP1lIRxD6l6RLsr90uHNtwfbIwzqWa
	 3jYaY2Hnv99yZ9aEpHV4TCKpEg7fVdF2vqXfxyUNPzlhSwULN4D6KdUeCiBb9QDHEK
	 d1HpksPSp07bw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id F389981EF6;
	Tue,  1 Dec 2026 23:55:57 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id D646E2BD
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 23:55:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C7CCA81EF6
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 23:55:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id R13rIPLVFpz8 for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 23:55:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DDBBC81EF3
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::29"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::29; helo=mail-oa1-x29.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=gfcDci1+
Received: from mail-oa1-x29.google.com (mail-oa1-x29.google.com
 [IPv6:2001:4860:4864:20::29])
 by smtp1.osuosl.org (Postfix) with ESMTPS id DDBBC81EF3
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 23:55:55 +0000 (UTC)
Received: by mail-oa1-x29.google.com with SMTP id
 586e51a60fabf-46556b9e02cso9150387fac.1
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 15:55:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796169354; x=1796774154;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=pxPyLUp9KreYymE1kq+Xg92aUeu1loc+BzW3yqO7JFM=;
 b=gfcDci1+LqgeVmPRbnTD5B+XvOpgAeb9erd6y449oUdTC+MUQzIU91XPRdp9ranXNX
 xnE+gjkz6hI2xds7qdYI+gbGPYBccARx4F4W8hQlOuKZcYSvOVWBhWzq7cCTR2xnkgIv
 Rn1ZvKFt9uA2jNKLKPpC0BUSAID4oV9F0/c9xe3LikXFBgYuhRkuDsEOQEVEF5QxqziH
 7svVfRe2+fTaEYoXSWMXUN9ZlRwtxryBOqvfGbBOkdGRT+u4SKeZm6ipkM77a8YjOt58
 6Su2Eltr18A5gzptmz6LcCjNz8IILnfXDWiqnum1vCj5ywIJb+pc7jEIUDut+DnmQm5F
 bHfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796169354; x=1796774154;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=pxPyLUp9KreYymE1kq+Xg92aUeu1loc+BzW3yqO7JFM=;
 b=AJVurARVcw7+XQllt379OGepsMbT1NTblxNoK6Sz6BYvce3mzqDxhx77y66A9/2IRI
 /sfz5O088ww6TsSShQEWyiZmzemUBS4djFEpSn+UZEaW1uobKjhWLSKbc9uNCAXmjWJb
 PoF/9/25RskCoV7v/1+GCU0Rb4dYlewA+u+i8o/jYW/gUBHiy/NU0POT1fLZIrZ5fUga
 dh4d0kHJmqhZGUtnhotKZDRqojPjvEaq0DUHxdj3bH/3zJvM2JD3QXwc/bK2fEUu9HQk
 l2tFdhykn9bApV/dajM8khVHbTPgN98mRWQyHIhkcijEN6jzIUEhmQgcmSpofQ6hws43
 ALnA==
X-Gm-Message-State: APuU4Z+GGKOTw3xdyiTd4PHrtb1IHxXnSDF7VWCym7mAv6q5BS5mUKBR
 IiqADR2agGicvoi6C4xSmlOnt6/qZdrPYWHWOW7Px2cof0M+sbhAx1u1UB3iMD0rigalMa0jegz
 j3uHh
X-Gm-Gg: AZFdTZeZndkjXTyuvqptx5q88WBOGugXvFnT0et7qMKAy5Na4iFUZsrZWlSsMUIOnpg
 cZHQWEFNPMzjNfP7rG3uWBK9E5aX4hPuasyGwJMeKVt2LTj70N6ERMHlyDBxqarNEGcU3U/NHtQ
 7N0fyU5n759cf6yDD+PvuzjVNL1do5yQWt7TFo8ZFvbcTgQ+RWvsB14BcdVhqMIssrsfvkDEBiZ
 B2bRCHNMgSugoCtTDPycxq4Bm0l3M5peoLYi0/BJ5jOJ93mpxPbbyITY9NcTr/6qHDNMnpLTGOj
 +9BGovE6cBB7vbPy7GmP+qJzSkc/145dNR+O6ZkVOLohqlpfs0inXu0tUFtJUSESuym40PnE8XB
 GLyLNPcbqgKZOTIJioKS24wQLKlU/4VLTm/ieOx88p+RcuMRL6rmwDsWoUJUxRoBqdxMs5ETxEr
 v4DCHnJAvri8LhrgILMgSObT9wODW+e89v5LnwJUv4X7g/BizsREgkijwMF7MX15SrGsz32dAdW
 YVxpgOi52mbmpIhANvG9O3v3gCo84nPpfLL07j+TxKKxDRb4T7n02XGDYTJTlFjviZCiRRK3NaN
 GxBHwrfx5ZEUa1wWsfN97MO5wjkcuRsppA==
X-Received: by 2002:a05:6871:c7c3:b0:494:116a:b0f6 with SMTP id
 586e51a60fabf-4bc8434fa4fmr23747816fac.21.1796169354249; 
 Tue, 01 Dec 2026 15:55:54 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:7f4f:87d:32a2:1768])
 by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc61659cb8sm35409356fac.17.2026.12.01.15.55.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 15:55:52 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 04/15] test: Do not set DTC environment variable
From: David Lechner <dlechner@baylibre.com>
To: Andrew Goodbody <andrew.goodbody@linaro.org>
Cc: u-boot@lists.u-boot-project.org, 
 Kory Maincent <kory.maincent@bootlin.com>, 
 Linus Walleij <linusw@kernel.org>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Tom Rini <trini@konsulko.com>, Anshul Dalal <anshuld@ti.com>, 
 Alexey Charkov <alchark@flipper.net>, 
 Heinrich Schuchardt <xypron.glpk@gmx.de>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 Carlo Caione <ccaione@baylibre.com>, Yao Zi <me@ziyao.cc>, 
 Michal Simek <michal.simek@amd.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>
In-Reply-To: <20261116-qcheck_fix-v3-4-b6cf7e96944b@linaro.org>
References: <20261116-qcheck_fix-v3-0-b6cf7e96944b@linaro.org>
 <20261116-qcheck_fix-v3-4-b6cf7e96944b@linaro.org>
Date: Tue, 01 Dec 2026 17:55:41 -0600
Message-Id: <179616934109.3054856.15068327834357738457.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1199; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=xPm2RTP+DLEagDxV9C1rEHK8Lsmfqx/xrxlclR8Dt2c=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrD15/f8GKL4d2HZ0InRNUfShldrBdgSbgIKudz
 G/TL0+gBmaJAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaw9efxYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/AFzcH/2INLNnYT+mEsL3Em2HgsPqIYQJk3BQmu+rpHms
 JD+n2J+QeeyANxCNkb8NCarYH4Isevov/Ybe0bxN0tpUinHLSNXwScQ2JtZva6gmhrDV/7zf9AC
 jZlyEo+nRB4/RzmsiP32kK2B9jGvsRsd1lyUHMx6e2h/RhqZAFC3YFI5RDucruDFLHGkTVqc4Jh
 PCrrbgFc3DVt4iGH1c4Zb8yZMZ2050r4KmOdNcmZcIwKLC0XI2+ZI4Oi2KZqOE/s4c5ugAlWgOH
 HCylwdCPVcQkGf1+ucF55mTqoGa2X+N7RDhHK9M1ItXxjzo1DyLEH/4bYQ9PlP0jHpiP72eiq/S
 R1nc=
X-Developer-Key: i=dlechner@baylibre.com; a=openpgp;
 fpr=8A73D82A6A1F509907F373881F8AF88C82F77C03
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> The presence of the DTC environment variable breaks binman tests that
> attempt to execute dtc from a temporary directory using the value of
> DTC but that is a relative directory path based on the source tree not
> this temporary directory and so fail. The tests are testFitFdtListDir
> and testFitFdtListDirDefault.
> It also breaks a buildman test that checks the environment and asserts
> that DTC is not present. The test is test_skip_dtc.
> Remove the setting of DTC as it is not needed.
> 
> Signed-off-by: Andrew Goodbody <andrew.goodbody@linaro.org>
> ---
>  test/run | 1 -
>  1 file changed, 1 deletion(-)
>
> diff --git a/test/run b/test/run
> index 7c0263713c6..17e78815fa7 100755
> --- a/test/run
> +++ b/test/run
> @@ -76,7 +76,6 @@ fi
>  # to tools build by the build.
>  DTC_DIR=build-sandbox_spl/scripts/dtc
>  export PYTHONPATH=${DTC_DIR}/pylibfdt
> -export DTC=${DTC_DIR}/dtc
>  TOOLS_DIR=build-sandbox_spl/tools
>  
>  run_test "binman" ./tools/binman/binman --toolpath ${TOOLS_DIR} test

I agree with the discussion on patch 6 that we should drop this patch. Removing
the export would be problematic.

-- 
David Lechner <dlechner@baylibre.com>
