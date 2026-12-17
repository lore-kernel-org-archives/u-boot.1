Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC2AF606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 06:41:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=dxPeFupV;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NREtF3Wn
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 22846810BA;
	Thu, 17 Dec 2026 06:41:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id b_cypyj11TqS; Thu, 17 Dec 2026 06:41:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3EB4980F79
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797489709;
	b=shUwUAeYcYx+rAgNwGqrAJ9Un6cgpDl8IVVlBEiZQxzdH4hdwmaBqDB/94DmG/ZTa1da
	 gjar9mBnMvSQFu/Jl8lyfpjcBj8NWtxIW98G5I5Y7HIRLcHICTeY/g4VB1UiN51JT0KbM
	 J2cq3KIKou7o3AaXd6kfwu4OXocoPkwfLxlKlDGXRyWHdXA1PPhJiNdukXNyBqa4r2L++
	 wHFDK01f9hwPCtaj1liX5nBp1P4hdAnoZoydeLeDIroQXrU65VamNClRlh3IVIWtnI15U
	 1BRCpLrygEm0sDcoNmiZ3IVClYBCbfSmsN6ERI0N0nqvtm8Quhux0RFHPTty39EURFg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797489709;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=G/gW/Gj55dacV8uLS3afnMqqkqsHdaRf4flyFYaLgHs=;
	b=QdJSfosEptUaaTvg3567gmvEyvC98e91JiKCSp+0de9N+lq4+H8qChjkzqjarfeAYhqx
	 FgIzC/oMlpX3eyDhrxXkiiYBXyJmC4SS5yXVMPnGaeJLGVRJrXp8MhQW26ktK1iKGONnv
	 aZeeTVOy2TGUPbwOnWINrNrTFeNN6mc2ilCe501u7fYK6tcV/YXmqBnGHaHdr2hRQstld
	 kEHzjC7a51CFag6t4H5XDTyt6Nrnah0sl9vuX4CHOuN/j2v0JHEcQ7hPpuiK8ePTBt23m
	 Ikc/BlgEuMI0mIwfv96IAGp7EiaKGdffssUXvnWOcDLVNsQzZTrcS50G6JG2r9+TWKA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797489709;
	bh=G/gW/Gj55dacV8uLS3afnMqqkqsHdaRf4flyFYaLgHs=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=dxPeFupVc939VLML6oKYgPUHwshkKAyZMnG/uLnxBHX59WEnw6EzTxQ7lkP/hvIHH
	 QqoAafQs2Yu0R7uGDdeIAEOhrU+uO0eR61OdOp96lOXlupEzumbf2t7qufJPpOibkD
	 uNysPGzNbyuDyuY/k8LCViPHVfHZmgbFspjnX8vjzBrmrFf50HBm0VpmFvK3vdZYB6
	 p5XnazeiCb/md+YyijQNSzV6w++0qeMtSGjxZte/9TE2Dmo/4byFZ+LITcgUi++ZxQ
	 Rm3AED/5yy1/8zZhMBhEBHQJdHRW7egcSPl16DoZW2AahZVJEoQXChQYfqDLbPzDoI
	 nRCqkkf82xwLg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3EB4980F79;
	Thu, 17 Dec 2026 06:41:49 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 27F4F25C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 06:41:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 19C8C40C72
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 06:41:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kl9QsjVr1iE6 for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 06:41:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2447740DD7
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sumit.garg@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=NREtF3Wn
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 2447740DD7
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 06:41:46 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D5712413B2;
 Thu, 17 Dec 2026 06:41:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 429CF1F00936;
 Thu, 17 Dec 2026 06:41:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797489705;
 bh=G/gW/Gj55dacV8uLS3afnMqqkqsHdaRf4flyFYaLgHs=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=NREtF3Wnt/hDk6FooblqnvOo6QwQgfqTknQ3Q68kR8DhiDXF1rjICBMLShv1QD2ST
 PuK3LLAEMLHPoDszGXTMwILIUhQg2uFdXz7cipgDWlNqc/u5/yRtwgKyVSsx+x6ZmE
 EHtxn7x7SeDAwaYi7qxWpDJI7fwLFU5aHJb0KeYGeLW/0XcCc7vdFjUlodCfm2j1EY
 86VRWeEaMYGgyOENtFMkJyuaQ1B48K1vGGIAKBwIyBhhf1v5lQREOfZlySErWWYapa
 xaEZC220cR0oCeVktGVEtTMdD9XUaTiCrJp3SoY3eGjPNVOnj1NaC26IAaITnd1t1q
 OLquddIulTwiw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] usb: host: ehci-msm: treat VBUS as valid for extcon
 controllers
From: Sumit Garg <sumit.garg@kernel.org>
To: Reza Kurniawan <imkyufie@gmail.com>
Cc: u-boot-qcom@groups.io, u-boot@lists.u-boot-project.org, 
 Sumit Garg <sumit.garg@kernel.org>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Marek Vasut <marek.vasut+usb@mailbox.org>, Tom Rini <trini@konsulko.com>
In-Reply-To: <20260919-b4-msm-usb-extcon-fix-v1-1-25211bd65b4a@gmail.com>
References: <20260919-b4-msm-usb-extcon-fix-v1-1-25211bd65b4a@gmail.com>
Date: Thu, 17 Dec 2026 12:11:39 +0530
Message-Id: <179748969928.26825.8251708091446166068.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2026;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=JGUOqhXN8ciWrgXqVg1AuSW8W7XOp9J3gXZgKnxtBHY=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVW9TMYyQ8U2Utp++44eDsmvxELzZa8Kvd0xsVnjYad
 /cwps/pKGVhEONikBVTZEn9+m3aNqF/taFWJ3hg5rAygQxh4OIUgIkkFDIynDkT80Q/q2L/Tr2J
 p/Y1c8S63dq/U253tNg3dvujzJZzvzMybFi2KY6zLvu93kvRyWyeezyjV/BwHQhXWuP/ZLNOvcI
 qNgA=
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
X-Spam-Status: No, score=-25.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> On Linux, controller nodes with an extcon property delegate VBUS
> detection to an extcon device instead of the PHY. This is typically
> done on boards where VBUS is wired to external circuitry (e.g. a
> charging IC) that the PHY cannot itself observe, so the PHY's VBUS
> comparator can't be trusted for these nodes.
> 
> For such nodes, treat VBUS as always valid after controller reset,
> matching Linux's own reset handling [1]. This is detected by checking
> for the presence of the "extcon" property on the controller's
> devicetree node.
> 
> Link: https://github.com/torvalds/linux/blob/9b87fdc9af2fbfcdb5c24a64139685ef80f6573f/drivers/usb/chipidea/ci_hdrc_msm.c#L117-L122
> Signed-off-by: Reza Kurniawan <imkyufie@gmail.com>
>
> diff --git a/drivers/usb/host/ehci-msm.c b/drivers/usb/host/ehci-msm.c
> index a58eff7cb9c..5205dd49e23 100644
> --- a/drivers/usb/host/ehci-msm.c
> +++ b/drivers/usb/host/ehci-msm.c
> @@ -25,6 +25,7 @@ struct msm_ehci_priv {
>  	struct ehci_ctrl ctrl; /* Needed by EHCI */
>  	struct usb_ehci *ehci; /* Start of IP core*/
>  	struct phy phy;
> +	bool ext_vbus_sess_vld;
>  };
>  
>  struct qcom_ci_hdrc_priv {
> @@ -69,6 +70,9 @@ static int ehci_usb_probe(struct udevice *dev)
>  	if (ret < 0)
>  		return ret;
>  
> +	if (dev_read_prop(dev, "extcon", NULL))

Linux also enables this when usb-role-switch is used, shouldn't we rather check for that
property too?

> +		p->ext_vbus_sess_vld = true;
> +
>  	return ehci_register(dev, hccr, hcor, &msm_ehci_ops, 0,
>  			     plat->init_type);
>  }
> @@ -106,6 +110,10 @@ static int ehci_usb_of_to_plat(struct udevice *dev)
>  }
>  
>  #if defined(CONFIG_CI_UDC)
> +
> +#define GEN2_SESS_VLD_CTRL_EN		BIT(7)
> +#define SESS_VLD_CTRL			BIT(25)

Rather keep the macro names same as Linux, i.e. HS_PHY_SESS_VLD_CTRL_EN and
HSPHY_SESS_VLD_CTRL. Also, please refer to the Linux commit in the commit message
rather than a GitHub URL.

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
