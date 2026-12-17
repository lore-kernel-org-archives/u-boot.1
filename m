Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60DA5606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 06:52:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Q3NPTV3p;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dRj/XRUC
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 34C7781EBC;
	Thu, 17 Dec 2026 06:52:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cCdql6Qc-7qq; Thu, 17 Dec 2026 06:52:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7F79181EC2
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797490357;
	b=Al5Q2lh6gkOJN7Qjw9e7nGHPUMbsCb69e5rACxDLmH3zp7pmSMlVLoyyQ9QkAmDlX8kM
	 NpW5bgLyfdIpBimEtFt5d1yAHz5dGSwpWf/AO/llb9DgPvsDpSNplA5acctZsXEBhktTs
	 4BBmbqQC0oF4fDN3oRGt7xesnQjdht2XepDbaVwZUHvhs9POf0kVzNhjyr90xpSygRTA7
	 pKQi7pb9ozi6WzFsv6xe9SGTW4QHABxorQbyip9qETcl0m4FgIH3L4boG5EEvCw/yOO0x
	 iQplCEc8d3H3bGtLJedN3aldMpxo/iRAeV5jQoqv2MKWLuUIuD2yW2+6uZKSpHap+2A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797490357;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=isXRZXg1XpM5krQ4MnLJEFvduAbyGJGonoE28IFJe54=;
	b=aYNMDi78k4THiV+Ce9g2PxDffQCQvY8cL9hkUjo4fYH9DXQ3tSPwyIuQ/+GPoaZugYwc
	 tnTf/I7Pc7QsV2dPQp3rsE35Yfjexkx0aRnIGPTBWmgUbYbifgD3CZVxQxwdJMdWb+uE8
	 k217rhOyeyriK2zMQ91yp1QF6rBXdpXgN9sVb+Kn8hXhE9ubNNfKRPwYm0/u/AfieXkq3
	 CHfC9ytdZvig3L9AnIsCuPYlqdUPk2xisK1MXKX+Da+g+eeujZltgIfp6At0A2WPZPP94
	 1eeIgLCw3QCx0mTq693uAcKTS+9fNBcv+mSS8VZexYIzkFTgI2IBWSz5GLK+VhBLMwg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dRj/XRUC";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797490357;
	bh=isXRZXg1XpM5krQ4MnLJEFvduAbyGJGonoE28IFJe54=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Q3NPTV3pZuvlLF6ixh3q728kYVShZW9PBbq53sOkkUxapnDmddGFE1+XkXlhFvoNu
	 Zxw/5EOOTmF4ITfKOGWTUSR2VVneWwbDaTaEV11yaCQTI/fBpSQzREtf+5awxIUAuf
	 9dGkzqK1Sg3PM+pW1eidTQ0fVz93TpkalsAHXK+hsBCwopmm7bCCq6Yqb/O5N/v2MA
	 MwBvBkXnFUlqmGBzNQgAbOpZ+WuRAPUr4vMGKjCS3zM3tnbU4AXVeMEH+H5Y3xlJOL
	 nxMgsHBZWnIlM11HgwUFKST3qSzfutFP6EhpdCLgyQYznGUIHd/Ib3ZTD0rpofvIab
	 Lh8/mqbpa79fA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7F79181EC2;
	Thu, 17 Dec 2026 06:52:37 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id DA05575E
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 06:52:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id CB9AF81EC2
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 06:52:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jbxSVUrLtqKk for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 06:52:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 25E2E81EBC
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sumit.garg@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=dRj/XRUC
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 25E2E81EBC
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 06:52:34 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 25354445A7;
 Thu, 17 Dec 2026 06:52:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BACF1F00936;
 Thu, 17 Dec 2026 06:52:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797490354;
 bh=isXRZXg1XpM5krQ4MnLJEFvduAbyGJGonoE28IFJe54=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=dRj/XRUCFKTZg8AJWUfAvDqBBdTvOy6QCwK//ix5mJiLQC5TypWgkYY8wcpsSP4qK
 UUPs1zI/2ti1CFYBrNnu5BKsPDiQ+nOSckJpNlOCNMbBFzPCxvs5RXmmiN7Hj2Nvc/
 2n2yxuOHn2ybadmEfoIMxCTorLbBncJj270ZOeFIk91lGUmXwnEc6PEVfljGCgXIAd
 jSYY625pwEpc2SjaEWwn/IMqOpIkVFOQxRdCaRxpuW2K2qpR/xyDEZbgYMlZE4tYb4
 8NacRq4PNUCxpS2wCkkK5dJmsFizztiV5poTp2Xo1FDI0i0qZZCpdZes7Dnt28ZEw9
 SaGpbp6c6D0SQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] pinctrl: qcom: implement get_pin_muxing for 'pinmux
 status'
From: Sumit Garg <sumit.garg@kernel.org>
To: Petr Hodina <petr.hodina@protonmail.com>
Cc: Sumit Garg <sumit.garg@kernel.org>, u-boot@lists.u-boot-project.org, 
 u-boot-qcom@groups.io, Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Tom Rini <trini@konsulko.com>, 
 David Heidelberg <david@ixit.cz>, Petr Pavlata <petr@acrux.cz>
In-Reply-To: <20261016-b4-msm-pinmux-getter-v1-1-586760fcf01b@protonmail.com>
References: <20261016-b4-msm-pinmux-getter-v1-1-586760fcf01b@protonmail.com>
Date: Thu, 17 Dec 2026 12:22:26 +0530
Message-Id: <179749034609.26825.11971266771792053500.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2287;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=v/czxn5u6wFmVzSN5D6kIjNc6XuZZ58iDhWkNI9JSls=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKV29YlyaRGGxrprdpxh/lSS3wyb9JHs8f8vAc3hJdIL
 hBYkMXQUcrCIMbFICumyJL69du0bUL/akOtTvDAzGFlAhnCwMUpABOZ2sDI8Mf+QpBzYY71/W3r
 5Se6BKTFnDx9Z+WTvsjk1seBUwQi3jEyTJNhCTTj1cmOFGOw+lN04+t9q8t9Z1QNJW2+2poZvb7
 LDwA=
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

> Implement the get_pin_muxing op so that 'pinmux status' can show which
> function each pin is currently muxed to.
> 
> Reserved pins are reported as "reserved" without touching the register
> as some of them are TZ-owned and a non-secure read traps.
> 
> Special pins are reported as "special".
> 
> For any other pin the FUNC_SEL field is matched against the SoC's
> function table, falling back to "func N" if no entry matches.
> 
> Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
>
> diff --git a/drivers/pinctrl/qcom/pinctrl-qcom.c b/drivers/pinctrl/qcom/pinctrl-qcom.c
> index c95db56bc47..014082bec8e 100644
> --- a/drivers/pinctrl/qcom/pinctrl-qcom.c
> +++ b/drivers/pinctrl/qcom/pinctrl-qcom.c
> @@ -18,6 +18,7 @@
>  #include <linux/bitmap.h>
>  #include <linux/bug.h>
>  #include <mach/gpio.h>
> +#include <vsprintf.h>
>  
>  #include "pinctrl-qcom.h"
>  
> @@ -232,6 +233,38 @@ static int msm_pinconf_set(struct udevice *dev, unsigned int pin_selector,
>  	return 0;
>  }
>  
> +static int msm_get_pin_muxing(struct udevice *dev, unsigned int selector,
> +			      char *buf, int size)
> +{
> +	struct msm_pinctrl_priv *priv = dev_get_priv(dev);
> +	u32 val;
> +	int func, i;
> +
> +	if (msm_pinctrl_is_reserved(dev, selector)) {
> +		snprintf(buf, size, "reserved");
> +		return 0;
> +	}
> +
> +	if (qcom_is_special_pin(&priv->data->pin_data, selector)) {
> +		snprintf(buf, size, "special");
> +		return 0;
> +	}
> +
> +	val = readl(priv->base + GPIO_CONFIG_REG(priv, selector));
> +	func = (val & TLMM_FUNC_SEL_MASK) >> 2;
> +
> +	for (i = 0; i < priv->data->functions_count; i++) {
> +		if (priv->data->get_function_mux(selector, i) == func) {

get_function_mux() can't be used for a reverse lookup like this. Most of the SoC drivers
(sm8250, sdm845, x1e80100 etc.) ignore the pin and just return a fixed val from a sparse
functions table, so this would report a wrong function name for any pin muxed to that val.
And drivers like sa8775p, qcs615 and sc7280 pr_err() for every non-matching selector, which
would spam the console for each pin.

Rather just print "func N" here, or add a proper per-pin lookup op which the SoC drivers
implement.

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
