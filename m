Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 718F5606A31D
	for <u-boot@archiver.kernel.org>; Sun, 13 Dec 2026 02:24:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=w2UnMp7N;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=Ni0zbzxT
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DB5F240AB8;
	Sun, 13 Dec 2026 02:24:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ScMO0cOwEUls; Sun, 13 Dec 2026 02:24:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 28EE140A93
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797128663;
	b=fQ0TlKZPqc86DPSiTbXWevgckRyT8l7bfY6LGL0cFsHWqrt+52StDbbs8ATp0jNuYZD9
	 Ov3G4Ra6zeOsLqWCj/GXJD12yfNeXfxQslYP2v2m/vnJjgl7H+H55wFAdKc+IRHLP3uos
	 TTOPFIolp/VfzperM4fVai0evsHDTvnGC15NMYZvcLAAZZ9+qXUTH+jfyBhtURcvddm08
	 GWejq6dptTq7mGfqoRQmiopWD/lNtsC3dvfHQ4KSs4JbOHVM5dqtoeLj7y5gk1DlNDBw1
	 d4YOZRJ3FmqK0eyhH+QotKsdLRtgRxGBYV1pcEF6z7SiNxWV/0jodFqvKW4MBk3a54w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797128663;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-MBO-RS-META:X-MBO-RS-ID:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=XVEUdp56ucMKj5uyfGJaFhugXLcptUMbyp/dREE6JUw=;
	b=mzKVU73bGmJ7LUQrilcbumXaGtgc7lZ6HEKDHSrNJEtE0aPoHfLFo+UlYQ9BHaldEfCG
	 RteiXc1fT39Et0dsTRh+jIR1/wsHrbdczZskREzkceGe1LbBUiqGIS7RzhKmlKNBTWIv7
	 Z59aVK91dG5vyYb8x65n6k+X8K5xP1yiJ7N4i7dwXQcZsJLnHh3DzqkY5z74EuZK24Ooo
	 zQT1WBu6zJPocoukdVaAqZJTbUe7J6Xty5O/MUqozzQGxizSOKpnXqc+6mUlGz/GFnrXK
	 eRKEtKcO7uIgAa0mMyakxrSpKg1pwFVtxIYN78ACSIx7Sc7pFFn4YsaHsZGVbKIvOkg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797128663;
	bh=XVEUdp56ucMKj5uyfGJaFhugXLcptUMbyp/dREE6JUw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=w2UnMp7NLqc7Kf0wTigsuFZLmONHni9udaNRuW0HNoNy8qfHZ6UmRW+RnrMhneYU/
	 qPTYXpdemAN66MCTqPGyPDyW5L36RcKaDz8wRaVifhccUg7uvXUeEQaMe4UUQ1D0RU
	 JDHqT1nzierD+0Ep2Y8dzhJgDSbvwnIgvFul8GSgiOVtyptQTbsotz7IoOW5dJw+3h
	 thEEj+OL33PlnnNABjdWrdl65YP6N3PkVFpa0uL02M6wDocCL6ussATWa//T+GAas+
	 b58i2sgA2PK9XiijstRgXzhMXbfSaqYgCWPu4sGO5s0FvngfzQLmlhYeqYFV13sbTE
	 mKbpK1m3W0hiw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 28EE140A93;
	Sun, 13 Dec 2026 02:24:23 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 9425136A
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 02:24:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 85F5F400CE
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 02:24:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id g2-NZuoy47JY for <u-boot@lists.u-boot-project.org>;
 Sun, 13 Dec 2026 02:24:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 4B06240070
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2001:67c:2050:0:465::201"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:67c:2050:0:465::201; helo=mout-p-201.mailbox.org;
 envelope-from=marek.vasut@mailbox.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256
 header.s=mail20150812 header.b=Ni0zbzxT
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org
 [IPv6:2001:67c:2050:0:465::201])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 4B06240070
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 02:24:17 +0000 (UTC)
Received: from smtp1.mailbox.org (smtp1.mailbox.org
 [IPv6:2001:67c:2050:b231:465::1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jn6ZQ2mBpzMllf;
 Sun, 13 Dec 2026 03:24:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1797128654;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=XVEUdp56ucMKj5uyfGJaFhugXLcptUMbyp/dREE6JUw=;
 b=Ni0zbzxT6mZdewRMNG/lSKgS2sxaAE0IhMfVKkazPDAhUsfZC984rkZHv+xrnLSHF6BHqE
 t6UgTsaIbztIEDVpEZFYN5it54IOITarVQ1sgxQqvyVRrBY05iNTmQ6WZNcqoESQnEfmCi
 vtx0QLlhQzWL2H1YWIC4l5DpWIx/ZhhS8QQVQuW+mOS/Y1nJbsSjuMlun/P+GYkN466WCX
 wDbu6mmvfIcQ2zzGzw5KE+nnpLcNMEsf19nen03FkscgtZn+Jad1pMJXZEjeV4p+qa6Fyg
 KmJqZjEOgCLfO3h71SGbnK3ZLfDFgEM5gUUrrDsUP9tlbo+I0h7lwnb1sdb7rQ==
Message-ID: <1e520367-7ea6-432a-8776-4adf15a040e6@mailbox.org>
Date: Sat, 12 Dec 2026 20:29:48 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 8/9] usb: ehci-vf: enable the controller clock
To: Mehmet Fide <mehmet.fide@gmail.com>, Fabio Estevam <festevam@gmail.com>
Cc: Lukasz Majewski <lukma@nabladev.com>, Peng Fan <peng.fan@nxp.com>,
 Stefano Babic <sbabic@nabladev.com>,
 "NXP i . MX U-Boot Team" <uboot-imx@nxp.com>, Tom Rini <trini@konsulko.com>,
 Francesco Dolcini <francesco.dolcini@toradex.com>,
 Stefan Eichenberger <stefan.eichenberger@toradex.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org, mehmet.fide@screeningeagle.com
References: <20261207171029.3605814-1-mehmet.fide@gmail.com>
 <20261207171029.3605814-9-mehmet.fide@gmail.com>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <20261207171029.3605814-9-mehmet.fide@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-MBO-RS-META: get3oox9ug879p57tgo6mkoenkz8i1oh
X-MBO-RS-ID: e305794bc21131c604e
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DATE_IN_PAST_06_12,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/7/26 6:10 PM, Mehmet Fide wrote:
> From: Mehmet Fide <mehmet.fide@screeningeagle.com>
> 
> The controller clock is on only because the board code ungates it.
> Enable it in the driver, before the controller is touched.
> 
> Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
> ---
>   drivers/usb/host/ehci-vf.c | 14 +++++++++++++-
>   1 file changed, 13 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/usb/host/ehci-vf.c b/drivers/usb/host/ehci-vf.c
> index c82ce137ba2..08fc1cf51c5 100644
> --- a/drivers/usb/host/ehci-vf.c
> +++ b/drivers/usb/host/ehci-vf.c
> @@ -43,6 +43,7 @@ struct ehci_vf_priv_data {
>   	void __iomem *misc_addr;
>   	struct udevice *dev;
>   	struct udevice *vbus_supply;
> +	struct clk clk;

struct clk core_clk; (or something more distinctive than plain "clk").

>   	struct clk phy_clk;
>   };
With that fixed:

Reviewed-by: Marek Vasut <marek.vasut+usb@mailbox.org>
