Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BB4C606A321
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 17:47:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=bcYXb5gH;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xQT2jS66
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 09FC7406A2;
	Mon, 14 Dec 2026 17:47:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kYvphtuo-tdl; Mon, 14 Dec 2026 17:47:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3F97240650
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797270428;
	b=RU4qphs8dciepoRLUvEddI78hGc+RwJv3okUKHoUYWL4N8cB1FpAIA72sQpD+JSy5l3o
	 LNnzCFgb3Dz6prOl2c+bZG1+R6DbY+SDIxK7qntUdFRiuiGbPofwQ68zvmzGm64RppYPI
	 toyuk+hxkbNJQEzWknV0KxdihcMBvyYbCcgCSpVaeI4trEn/4Z9P9cLvuJwNaUt8libCT
	 36u6NhtNS60K/3W7xCOCa8lmucYPDdRYLQbth3T0FHKomkZFotvarGPuAk+jvW8Z08z+M
	 TJm7I4ElYGNLeYSFg0d1FJJ0a5VrFSztM2wl15RXLpO0TS03zyi4BPccfA+JtawDEuQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797270428;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=5qxaAC/f8R95yBrHqu9ZOa4GeFxffiolTWLcj8ohJlM=;
	b=l9M4h+jEF6TYrEsPrC/zS3cFNT/LIBMPkHGg8jp6omSr4ct11Q87wHnxKMIXU18N0ANN
	 eiLc5HDuyFRB2/ocxs6ARTbBbyIGTXq5Bc0ujG+//dDYUItE0dzHnf24cLMSjjbTBU6bN
	 G6EKknlqKLUEmsfmibqL+cqpB6HOsh3dbOjanMrRWPa7Ao05PyqDwozv0fDW2bPsYT3+m
	 nAxBVsfTOr5mkOXT14fcg1MW0LEqIHJ4E3rt5jffZKal/EkS4/ReBhYWEYdpCMl3ivBHs
	 16l6m4YAWmW3kdFWDHCG4oWYJmIx+EzIPSjZqKQDBEKDkLfc5zoPm0JuZOwQ3rMsPzQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797270428;
	bh=5qxaAC/f8R95yBrHqu9ZOa4GeFxffiolTWLcj8ohJlM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=bcYXb5gHXWrJ/mUET3ih51n9q5qpr0eQWJ7I+LitolUxiTiPE3Bwu0/XuR7yrD/yf
	 BVJZqdy8MCE5KXmXWHGAMPfvB2S9W7zCHuVm/OtV9ArlL9hFNR8ynTsMMcQW2GgtSp
	 Kmin0ze0Rnr8wN7TeXh6Cxo5rC+/zrCBG4o5Z9v6T8/PfxvieYSNGkcbOVHjYmy71o
	 GomoF/+D+4pVZK9A9+sAbA/4UAYLFEjQhYhywIer436IL5lH3VANlaJzFg2AmmIAJP
	 tUAXD4Ju8fN/7SrgsESu8WN7F7cFbiJIoq+UUIkN9fkh11Vbq7pqq8Xsr7uVB73E2n
	 odQmGvcYtf8sw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3F97240650;
	Mon, 14 Dec 2026 17:47:08 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id E8FDD1BF
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:47:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id CF97240076
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:47:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6nsWM6ROabP9 for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 17:47:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org D3CDA400AE
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::c2e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2e; helo=mail-oo1-xc2e.google.com;
 envelope-from=briansune@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=xQT2jS66
Received: from mail-oo1-xc2e.google.com (mail-oo1-xc2e.google.com
 [IPv6:2607:f8b0:4864:20::c2e])
 by smtp2.osuosl.org (Postfix) with ESMTPS id D3CDA400AE
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:47:05 +0000 (UTC)
Received: by mail-oo1-xc2e.google.com with SMTP id
 006d021491bc7-71b45386310so1999829eaf.3
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 09:47:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797270425; x=1797875225;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=5qxaAC/f8R95yBrHqu9ZOa4GeFxffiolTWLcj8ohJlM=;
 b=xQT2jS666MgpbH/xMsUvSzQ2DMURc/CoHXPYRBAmM2ctJxlARiCM9lP/zSmdK9K5A1
 9bJe91WOIUFyr/Wbdqi1L+XaG3nZSxr44txuqsxxk06pKNjZLmCjpszdJzQ7FRuRbB5f
 Xu/Fh3sXEAXQjVeDqLfpZHOK7lTIfEoksXecE/+N/JOGJmlRWc6991Rt1LeXeQ5aek3m
 yALm/wUPgW7SorsFKVs+Rzmch61B6B1gCt3+TMXcn6Fq1ZMtMyjGuiZUSfLFAbimo5yt
 vM/qH+fpyxhNmKSK29EFl9J0CaRfeCrYQDudwbKhjB/kCZaGkQUgyoTIny1inoevND5d
 MTJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797270425; x=1797875225;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=5qxaAC/f8R95yBrHqu9ZOa4GeFxffiolTWLcj8ohJlM=;
 b=VoImtQWkqcx9P2vDM3D+ZXXQr6n/3TelK/BufmVNG3GyHOrNr9hXeVdwKJ00+yyk9o
 IK7gcPk7cU0zFKFw0SK41RqHXjRXfmuvElTuEA3wpoIJWWpIEXJQMBDChSsX8iVi93aB
 jAdx44e4Pd5E+SAuPG7Wey+XwewY5H2LFolamtmWBIQAwmFgVf5Wf4qfKaixbX+brs4/
 Zu9L0GL3Mm16yb9hcPVUddJwNT1a/hCkHIgFE6ymzDgQVPlacg8UdNt8H8ahbJ3VETac
 nCl3Xx22UPDOCsfP38I7+X3CjeG2Xd1zyL2qPvfuzKjdV791GBCxQwN6bcwuaDmb9ax6
 A8gA==
X-Gm-Message-State: APuU4Z9qTarOlW0b2Mie5Jbpy3zmDn5RVbWFB44FMenors5DRfwCW7Dm
 QqvmLkd8ZyfDFfvMtEbOlwxEgbtpr2jZ2mcVlR6Yyq/3dlo5aimCNWI7/mRXwLZI3WuPS3ACSVC
 Grgj3+8GIEEy1bXFLrlTTosU6CAXP+f4=
X-Gm-Gg: AZFdTZdfZOTe2IS7wWwNY5b7BCBw/a/B4XA1JL9ndtR73OCbVCZ7HQLRMRcTFeMowPk
 YV8yF61py6MD+MELuATKm59j8fIzq/WO652ImlGXv20kixSE2W+GnUKJhezxtB8ZSHJZjj18tno
 BXe3WRBQG9qnKPviJAy2MoshByjLBkTlb0bsMFk2IWhCzjjqCzs4kdDqcCMAJWRKx8OKhVM2E6G
 1EkrhPUshkTkNjskKcF79OlUBW5I26BJQpxJsDO34bA3jgTga9ziPGM5PKnVpyuGQNdfFGRobP+
 28kvDcjeH1QOcYT3LDx1sV12eFDhskr2BrdoacGcUPwPYqEVrA1PJZbKzM6VhQNtHBGr7Zk4bfP
 oGRQd9JCQfYlIT9IeKMO/pKoxA9bz/n4Gt85Fpg==
X-Received: by 2002:a05:6820:998:b0:718:968a:75f5 with SMTP id
 006d021491bc7-71c623dffe9mr6919611eaf.52.1797270424581; Mon, 14 Dec 2026
 09:47:04 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261206091627.3296-1-briansune@gmail.com>
 <52cfdb5a-dbd3-45bf-9710-a601dd980646@cherry.de>
In-Reply-To: <52cfdb5a-dbd3-45bf-9710-a601dd980646@cherry.de>
From: Sune Brian <briansune@gmail.com>
Date: Tue, 15 Dec 2026 01:46:55 +0800
X-Gm-Features: Aa3M54rBgHEFfGkrNuslD4_IeZeKQE15jzJ0W2_lp1GpapHFqoPpnCrP0f67SEs
Message-ID: <CAN7C2SAe_yQD1J0L7788GzheZ=7jCPr-oy-RDkEjgssXHFhN9Q@mail.gmail.com>
Subject: Re: [PATCH v1] COMMON: USB_ONBOARD_HUB: Add WCH-CH334(x)
To: Quentin Schulz <quentin.schulz@cherry.de>
Cc: u-boot@lists.u-boot-project.org, Marek Vasut <marek.vasut+usb@mailbox.org>,
 Tom Rini <trini@konsulko.com>, Fabrice Gasnier <fabrice.gasnier@foss.st.com>, 
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>, Alexey Charkov <alchark@flipper.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 11:58=E2=80=AFPM Quentin Schulz
<quentin.schulz@cherry.de> wrote:
>
> Hi Brian,
>
> On 12/6/26 10:16 AM, Brian Sune wrote:
> > Add onboard hub supplies, reset for CH334 variants.
> >
> > Suppies naming follow datasheet WCH CH334 [1].
> >
> > PID_L in datasheet only defines as "follow mode" and default is 0x91.
> >
> > [1] https://www.wch-ic.com/downloads/CH334DS1_PDF.html
> >
> > Signed-off-by: Brian Sune <briansune@gmail.com>
>
> For reference, Linux kernel commit fa3bb5011f33 ("usb: misc:
> onboard_dev: Add WCH CH334 USB2.0 Hub (1a86:8091)").

Hi Quentin,

Does this mean any new device requires Linux to patch first and YAML
must be followed?
Without the YAML U-Boot will not pass the new device until Linux syncs with=
 it?

Thanks

>
> Reviewed-by: Quentin Schulz <quentin.schulz@cherry.de>
>
> Thanks!
> Quentin
