Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68C27606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 07:48:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=mtTZfl8m;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=vominov.com header.i=@vominov.com header.a=rsa-sha256 header.s=s1447476 header.b=Lkkjhh9z
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 27E3E4043A;
	Tue, 29 Dec 2026 07:48:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id awQoJvw8WW-e; Tue, 29 Dec 2026 07:48:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 823AF403F8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798530533;
	b=P5LjCL2dX9wofIxtM2Sm34J4VqRKbScDiaq0cX/C8tijq8RBev6E7XYmYigyZLO7AGBN
	 mc+KBpypEJTsshy3C4D9pvukFAKDXTePXfYH5gCRcy2w8hB5uL42va1Cho7+BamYPhsTg
	 lIRzzgeWJtbdFkMiRyurIiAvzecrUkt1/qgizU1c9TDilGCEehf1zxoXBhIZV/Pw3gKHf
	 tFW0eFWiq25EE49TO7PqunKr1j7J5dWi2+wqZER1dgVRObuikj61IeQuSgyrfk0ckBxVF
	 PF5L9Qf9SFefLobJ/tEF7AjLAfKYoUrTgf+0K5zImk1ae2YCOxvqns/Jp00dvGFd5dg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798530533;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 DKIM-Signature:Received:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:References:
	 In-Reply-To:X-Report-Abuse:Feedback-ID:X-smtpcorp-track:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=dh1D6IiuPytjQRHPQmF6QzISv9bpRH1N1xk3KYoMN8w=;
	b=gStX38kMabd7EsI1XlJ+C2gOaXFTgd/lN4itGdQbK/T+yZC4498z88YTl6OWnsKQTpzr
	 1DkZHOCW49aPzOe9+wIQSsDVCX4twGHZSM1ts2lOJ36hdtif88phUpfo70vFqKhub7TMr
	 FPsZGzIfjEecDsk27HFPVErL5yFD7Id9KcZYC0JwkVKBFv5jPAie9KOFsOYef2upe6JKl
	 E5epwLZlLBYQUiUyVxyYti8JtWJpTbT2nBE1qx7d1MOWj0YjDG476Y3j8X7xLc9NoQlyD
	 sljJocIb2i1s0uleB6ib+BnGADa17AwP416GdWrK7IZAEob6oZoswzs0e7ftDphIo+A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798530533;
	bh=dh1D6IiuPytjQRHPQmF6QzISv9bpRH1N1xk3KYoMN8w=;
	h=Date:Cc:Subject:From:To:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=mtTZfl8mPcZtuWa2/tuS8UvGlST9JHlMHXJ2Dvn4VRTeEpngZsu0DmDKpD6yuFxCO
	 ogu+CiIijbhrynzswW/a5+oC25f1ZPdvosaxCjDpkp9XvNGq7F+2wd8iaMtAByURTW
	 Y5QIaiB+DGFJgj/URV4FtSlMIhSyhhD2nOZ2BC6ljxHxqS5xvZzSqUrmMVUBBFp2u/
	 6SIAfRfU66yvJtdasUI2e41mDVEUg/SwP7Jfg2Kf7h2/XrOQ5L5y/8ltxwVYJMSC30
	 JmyboWGJOEVcDBjPECDuoWzzNAQrOlT075SE5WMlcV6le9FRsmOaSU4KB797RV9CJG
	 ss16Eb7Viylew==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 823AF403F8;
	Tue, 29 Dec 2026 07:48:53 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id B46CB3D9
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 07:48:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9A96380881
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 07:48:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fPaUGQUmbehP for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 07:48:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org A6CB280880
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=170.10.71.151
X-Greylist: delayed 572 seconds by postgrey-1.37 at util1.osuosl.org;
 Tue, 29 Dec 2026 07:48:51 UTC
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=vominov.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=vominov.com header.i=@vominov.com header.a=rsa-sha256
 header.s=s1447476 header.b=Lkkjhh9z
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.71.151;
 helo=a5i151.smtp2go.com;
 envelope-from=bounce.71ue3twilr5csy5=pwseqs6zzf77=5s835c10h2790w@em1447476.vominov.com;
 receiver=<UNKNOWN> 
Received: from a5i151.smtp2go.com (a5i151.smtp2go.com [170.10.71.151])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A6CB280880
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 07:48:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vominov.com;
 i=@vominov.com; q=dns/txt; s=s1447476; t=1798529985; h=from : subject
 : to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=dh1D6IiuPytjQRHPQmF6QzISv9bpRH1N1xk3KYoMN8w=;
 b=Lkkjhh9zTHEh6KbYVA96EyuTYZU7Oo7mfy5hqi7X3SJx2NghQNGwIQTcT4YojiDEhH7Xd
 62LHcmkHUmgjhBDk191lpQsWINYbt3eq2osRfSpTf+3NpTuPh6TLKKQCME+Vxm7Km9ZjQpp
 ZQUfXwgXzNH7Kn/8FCXstCU0tJkkYzmlFTI/oedjtsxUu0Ulvz9TpE9CcgR56NntgFgKOWt
 hfTVMLwRc68pAc9mO2pdxRzOJKyKDCPABgMSJuhHpVp+ATdr8dbZhbLg6ytmQA40ALVINQT
 PkyMt/S1VZqhh2DtT8FjaoUeaoJ6Oagwv2OPSfNYPEd5uryEYfmsgT7QPImA==
Received: from [10.145.253.50] (helo=localhost) by smtpcorp.com with esmtpsa
 (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128:X25519)
 (Exim 4.100.3) (envelope-from <anshul@vominov.com>)
 id 1xiRnT-AIkwcC8pwZu-Ww0Q; Tue, 29 Dec 2026 07:39:04 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 29 Dec 2026 13:08:55 +0530
Message-Id: <DNX1NI7AX1R5.32XLEPERS7BR@vominov.com>
Cc: <trini@konsulko.com>, <lukma@nabladev.com>, <mkorpershoek@kernel.org>,
 <michal.simek@amd.com>, <james.hilliard1@gmail.com>,
 <neil.armstrong@linaro.org>, <quentin.schulz@cherry.de>,
 <marek.vasut+renesas@mailbox.org>, <visitorckw@gmail.com>,
 <u-boot@lists.u-boot-project.org>, <danishanwar@ti.com>,
 <s-vadapalli@ti.com>
Subject: Re: [PATCH 2/3] cmd: dfu: add support for DFU over PCI at U-Boot
 proper
From: "Anshul Dalal" <anshul@vominov.com>
To: "Aksh Garg" <a-garg7@ti.com>, "Anshul Dalal" <anshul@vominov.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261222121651.2364425-1-a-garg7@ti.com>
 <20261222121651.2364425-3-a-garg7@ti.com>
 <179844583769.837140.12168050478737132290.b4-review@b4>
 <4bb5832b-4332-48a8-8a10-283d3e56e1f3@ti.com>
In-Reply-To: <4bb5832b-4332-48a8-8a10-283d3e56e1f3@ti.com>
X-Report-Abuse: Please forward a copy of this message, including all headers,
 to <abuse-report@smtp2go.com>
Feedback-ID: 1447476m:1447476aU70_kv:1447476snNftJ2H4x
X-smtpcorp-track: fTodfS2gh5K8.7SD0L6BuScdd.Npnu4QcezIA
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FROM_FMBLA_NEWDOM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon Dec 28, 2026 at 3:57 PM IST, Aksh Garg wrote:
>
>
> On 28/12/26 13:47, Anshul Dalal wrote:
>> On Tue, 22 Dec 2026 17:46:50 +0530, Aksh Garg <a-garg7@ti.com> wrote:
>>> diff --git a/drivers/dfu/Kconfig b/drivers/dfu/Kconfig
>>> index 1cc2595eb01..b418fefc11f 100644
>>> --- a/drivers/dfu/Kconfig
>>> +++ b/drivers/dfu/Kconfig
>>> @@ -13,6 +13,49 @@ config DFU_OVER_TFTP
>>>   	bool
>>>   	depends on NET
>>>  =20
>>> +config PCI_DFU
>>=20
>> Could we call this DFU_OVER_PCI to conform with the existing supported m=
ediums.
>
> I planned to name the config as DFU_OVER_PCI initially. However, the=20
> SPL_ config for DFU over PCI was named as SPL_PCI_DFU. Hence, I named=20
> this config as PCI_DFU. Please let me know if DFU_OVER_PCI is preferred.=
=20
> If so, I will rename the SPL_ config to SPL_DFU_OVER_PCI as well.

Yeah, rename would be better. Thanks!

>
>>=20


