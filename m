Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A7DB606A31A
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 14:40:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=KIjvsuyr;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=UgmTkDxW
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6C09B80E78;
	Wed,  2 Dec 2026 14:40:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id E9Xzx3GPegI4; Wed,  2 Dec 2026 14:40:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0B8FA80EDC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796222449;
	b=hnswrXEF8BLmRJWCdKpb3DSuB7kB2pKtViGjf6l0AyFeSzjQ4yPgkkehQceY4XftivTK
	 TesjpJCdJnszIVP2Vs48c86HExK8uP/J2vr3R9bQjh3xbHoP14407vQDRN07Ebv8VImfF
	 q8I7JAEST/CjSz6lFUjqqJywni9hChemqxJe9A6QccMQIpczRbLe1Osz8rXFOoZb1f7rA
	 PMtl4nTxzLnyoXPET83w/xClAnyfD1X7rrVexpC7Zf06YLRANMOwC8WCOfrRED9VezBpL
	 Jm5lRIBBGAbY91hTrhqaumvgC8cQQtz7ElZHKC/EHt86QOr1iCOeqz7ZrtG+V3Bp5sQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796222449;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:User-Agent:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=qYwRTR2edV1NFQD+TFy0mKLTbOonZ1jmUDNJ43HnFTU=;
	b=VFdSRYTmlrbnac9vq6YEPcbEJ0HU/CBdolgSNB/8Jb+p/9xoTLrh7GBJ8Un65DeTVa/C
	 ievYanbLsY9Kjm1pUsNpjGGNqsTAYcVvcP4louIJd24hzTDkKNpUTAOj7l5SeCuIX8VYa
	 gFFL1bLsOVfpShG+yiP6watt3491Mv38VpgfI5Fz8I7VVMobS5j8o20uLnvhtaVU5xoRQ
	 UBlh5nVGbIYgPRRdntbegQNtlOr64P1wbBsymz1JoYAvfPdSSRMaHawfruzN+z/6xqj8c
	 6aUTANjQzjRU1iDneDWyxfSd4IyIyMxuQJlScXXzU2UAYq1S8wl7xbREX/bvBUmhjaA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796222449;
	bh=qYwRTR2edV1NFQD+TFy0mKLTbOonZ1jmUDNJ43HnFTU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=KIjvsuyriG47Ze6UXfuIQVI29Cs9KnY/Ismv1k8icb/MCfDM0QqJFlSkE44oUaV46
	 pc2PNEy+2bpuGjYwDXaAjkia1vN0LNXSBrHUKk9glHaHYPc8g7sDIpNXZ12vf61xnL
	 GgMkXT43XiSZtQo0FIU2n6vkWJq5jq1J4/F16K27lOBCJdRkXuo+gYaERRjgt6hneT
	 B199k7+xqSpzUaVQy8KX3zbfra4g96kORWFH9dYxzKFhEjjbA8nKSBPadGFHjLg2wT
	 0l5JDuN36wY7+Aq4v14cnJ8UmRknon00owFIjgu0tJM4NfK8/q0Vf72+hyOjqOtCUb
	 G4HFckQ9Z/L+A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0B8FA80EDC;
	Wed,  2 Dec 2026 14:40:49 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 2A2382BD
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 14:37:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 1C134606F0
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 14:37:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dlOc9IEjtlv1 for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 14:37:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A90946069C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=185.246.85.4
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=romain.gantois@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256
 header.s=dkim header.b=UgmTkDxW
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A90946069C
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 14:37:07 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id EEA784E41845;
 Wed,  2 Dec 2026 14:37:04 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id BF1736075F;
 Wed,  2 Dec 2026 14:37:04 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id DAE9311EA19A3; Wed, 02 Dec 2026 15:36:50 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796222222; h=from:subject:date:message-id:to:cc:mime-version:
 content-transfer-encoding:in-reply-to:references;
 bh=qYwRTR2edV1NFQD+TFy0mKLTbOonZ1jmUDNJ43HnFTU=;
 b=UgmTkDxWP6QPf71Cd3ohACIT4gJv8fxv7Zh1ZBYyj4vCMUSDcSy+hOLK3nzTEWYjmGX17Y
 jzJ0Uj8tsg+4yX5XsHRvtdeYh9mrHJXQDuJCpgVWKciDDoqJY9sR3JZZ4Ih5Fs0LrnfW7e
 zGxDCndwaVUsuYKfj9Qk/Ivz8X2HNxjOqzStUQpVGLQpQIbYgxz5uHWhFT90PzeIDa7+xd
 t0iPzDjIZjjcBrpMAH2jFzssNHOXQaJ+0Hfs1ZU8jsph90BZQ/6stefZNn+z0tuO3RgOwC
 qbwfxfhP0lL7zYQbssdFutDP3xUnQ+mYdBbYNCUV+syVMshq2ijfhTJJbdJKzA==
From: Romain Gantois <romain.gantois@bootlin.com>
To: Mattijs Korpershoek <mkorpershoek@kernel.org>
Cc: Romain Gantois <romain.gantois@bootlin.com>,
 u-boot@lists.u-boot-project.org,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Tom Rini <trini@konsulko.com>, Nobuhiro Iwamatsu <iwamatsu@nigauri.org>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Kever Yang <kever.yang@rock-chips.com>,
 Peter Robinson <pbrobinson@gmail.com>, Jonas Karlman <jonas@kwiboo.se>,
 George Chan <gchan9527@gmail.com>,
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>,
 Herve Codina <herve.codina@bootlin.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Ralph Siemsen <ralph.siemsen@linaro.org>, Simon Glass <sjg@chromium.org>,
 Peng Fan <peng.fan@nxp.com>, Kory Maincent <kory.maincent@bootlin.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Kuan-Wei Chiu <visitorckw@gmail.com>,
 Raymond Mao <raymond.mao@riscstar.com>,
 Stefan Roese <stefan.roese@mailbox.org>,
 Philip Molloy <philip.molloy@analog.com>,
 Jerome Forissier <jerome.forissier@arm.com>,
 David Lechner <dlechner@baylibre.com>,
 Julien Stephan <jstephan@baylibre.com>, Johan Jonker <jbx6244@gmail.com>,
 Bastien Curutchet <bastien.curutchet@bootlin.com>,
 Lukasz Majewski <lukma@nabladev.com>,
 Marek Vasut <marek.vasut+usb@mailbox.org>,
 Michal Simek <michal.simek@amd.com>, Carlo Caione <ccaione@baylibre.com>,
 Marek Vasut <marex@nabladev.com>
Subject: Re: [PATCH v4 2/2] usb: gadget: Add Renesas RZ/N1 USBF controller
 support
Date: Wed,  2 Dec 2026 15:36:43 +0100
Message-ID: <20261202143643.91602-1-romain.gantois@bootlin.com>
In-Reply-To: <179612077649.494512.11322777135555755856.b4-review@b4>
References: <20261130-rzn1-usbf-v4-0-e88a2b1f0dfe@bootlin.com>
 <20261130-rzn1-usbf-v4-2-e88a2b1f0dfe@bootlin.com>
 <179612077649.494512.11322777135555755856.b4-review@b4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: koshi/0.3.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-Mailman-Approved-At: Wed, 02 Dec 2026 14:40:47 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mattijs, thanks a lot for the quick review!

On Tue, 01 Dec 2026 11:26:16 +0100, Mattijs Korpershoek <mkorpershoek@kernel.org> wrote:
> > diff --git a/drivers/usb/gadget/Kconfig b/drivers/usb/gadget/Kconfig
> > index e42d5a436964..c85c3ea9de4b 100644
> > --- a/drivers/usb/gadget/Kconfig
> > +++ b/drivers/usb/gadget/Kconfig
> > @@ -159,6 +159,15 @@ config CI_UDC
> >  	  Say Y here to enable device controller functionality of the
> >  	  ChipIdea driver.
> >
> > +config USB_GADGET_RENESAS_USBF
> > +	bool "Renesas USB Function controller"
> > +	depends on RZN1
> > +	depends on DM_USB_GADGET
> 
> It's possible that USB_GADGET_DOWNLOAD=n here. When that happens,
> g_dnl_trigger_detach()/g_dnl_clear_detach() will cause link errors.
> 
> Can we add depends on USB_GADGET_DOWNLOAD?

Sure!

> > +static int usbf_vbus_session(struct usb_gadget *gadget, int is_active)
> > +{
> > +	struct usbf_udc *udc = container_of(gadget, struct usbf_udc, gadget);
> > +	unsigned long flags;
> > +
> > +	if (is_active)
> > +		g_dnl_clear_detach();
> > +	else
> > +		g_dnl_trigger_detach();
> 
> It's still weird to call g_dnl_(clear,trigger)_detach(). Looking again
> at linux we have usb_udc_vbus_handler() in the core level. Here we don't
> have that.
> 
> It's fine for now, but please add a comment in the driver to justify why
> it's needed.
> 
> Here is an example comment, feel free to reword as you like.
> 
> """
> /*
>  * U-Boot's download command loops (fastboot, dfu, ums) only poll
>  * g_dnl_detach() to decide when to exit, and there is no framework
>  * path that delivers a VBUS loss to them. The USBF bridge is one of
>  * the few UDCs with VBUS sensing, so report an unplug as a detach
>  * request to keep those commands from hanging after cable removal.
>  */
> """

Ack, the wording is fine by me. I'll add the comment.

Thanks,

-- 
Romain Gantois, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
