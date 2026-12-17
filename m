Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6C05606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 06:17:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=w1l7vR0G;
	dkim=pass (2048-bit key, unprotected) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=BmSsLL8G
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5165D60884;
	Thu, 17 Dec 2026 06:17:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JoMa3lPNFys4; Thu, 17 Dec 2026 06:17:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 93B3F60B1F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797488227;
	b=KpQqbKtvGg6cyHhKcw7PmLINyznaTi4EIC+AePmtdm8ewGhr8whkIbZXN7CfQYFCRuS8
	 kVEFQ2YJ3UXAuZMIExqxAiwmrNwH1Bc0UCuo6/4LglsKHmwj9CsbnFP8Ap9Y9vi4gHQKQ
	 gXDaBL+Gx5eesoAYIa/LBswnhQualVoFYNZL/EBDC81EG2ufHWo/bsrQ/sK+3qpqdaMYR
	 W/3gZOptJ0UZv6LOFVSv8MMedgjVOs44slh29/04Vt+5dihnIAEaqi+PKsUvK0oSIG/XU
	 jTQbC7NVQUDXJNpPWcOpgKUGQpWY/zROLOkFb61ZFdu0/qncvTcteRfkOSbykpb5BlQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797488227;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:Received:Received:Date:From:To:CC:
	 Subject:Message-ID:Mail-Followup-To:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Y/Ls54syeOgbvmB8rQDDa7sLcmLd3iYg3AOifd1PNDo=;
	b=J1+waT2CD0dbDYa7pxKEeMmpBO4auCK4C5/xjOzFZAWgJyj2+iyXV5AHr1OGFhmja8/4
	 tBxCFb0lY5o5zhrjQ39X8T41N/iDCINZ6n5IAhlPoJeZfA4nw1evpmDxvBNm+GfUkZIYW
	 vUxARDB/lOlh+wFsjHfGZci+AhB03DwI2OVgpG3rLCk3HmYyC4W87IRcae+cbdq5jHn9w
	 oqhovRRRMuX02KaU9OFsomibqkn4EsPth0SwGeSZhoc01hi+/Ry2VkRAX4XSBLPxvnehu
	 +h1R0QpSaGHDfsKB+9RTk7PFNhDhQzk1lVpZnoavXKj5fIhMKfrhZKX+q8jUskIFRGg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797488227;
	bh=Y/Ls54syeOgbvmB8rQDDa7sLcmLd3iYg3AOifd1PNDo=;
	h=Date:From:To:CC:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=w1l7vR0GAtLTdi0jFulpLnQkoNhHCfZg7I8NCYDaYCsf2L+A7fKRbZjKfqqv1Lfxz
	 PqLz3M6+C2KcjgSEBgvqcGCQboMVay9wzM+hy/ME1jcAkLgZwGKA29hM/+efqnp6OF
	 HXHK45WhS0zOGMmsJY+Auw0CHjlN4rsqetdFtoiNXC1jisyYnyfhhUQQ7SPjQVY0DI
	 Kuj/a+BPzptfU+tkPrPxmvcFis6b+6RnApKdfaD6rBCiEUYGLGlPTF1zsB0HWYt+da
	 baHC173j4ChR+maUWN2IDefBJcbhZs4gxcOb4hZeSq0yVZaUGK2EidIX71+wgbAKBm
	 YPZKqHhpj+6Qg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 93B3F60B1F;
	Thu, 17 Dec 2026 06:17:07 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 03DFC75E
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 06:17:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0127F40DD7
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 06:17:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZId6SM3nw40f for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 06:17:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B889140CCE
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=67.231.148.174
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=67.231.148.174;
 helo=mx0a-0016f401.pphosted.com;
 envelope-from=prvs=381141372b=akashn@marvell.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=marvell.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256
 header.s=pfpt0220 header.b=BmSsLL8G
Received: from mx0a-0016f401.pphosted.com (mx0a-0016f401.pphosted.com
 [67.231.148.174])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B889140CCE
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 06:17:04 +0000 (UTC)
Received: from pps.filterd (m0431384.ppops.net [127.0.0.1])
 by mx0a-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BH6DbPw635251; Wed, 16 Dec 2026 22:16:50 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=pfpt0220; bh=Y/Ls54syeOgbvmB8rQDDa7sLc
 mLd3iYg3AOifd1PNDo=; b=BmSsLL8GfFrsPf2IPNyzGFfsZ4f6kuvS55lgmvyv8
 diSjqM1XLuJacN7ymKiclLK4Za8Tr010uYixx1O7KOuSZidw25ZQgTxIqvxcefES
 g435mx/MLEgVjM7kfxngnjVd22qmUMYf+nWoBZjnXRYrhCKFF6gX1Hy4j3wXYDjr
 Cbix4xngNwWMLAp3iThGSf4pFWZSOisT7OYYE+IpBeVM0H60XEMJx2F5/doChPCp
 pUoRksV36N5M/tVgsGmAJgdZTl/ZT2SEuFe6rD0M1iWILN5mgTLYyFrcVdUGS0ze
 nVNBJnEkZ1S/j7FhXKGKIJjcluUy4jxMyPssdDeTmDf9Q==
Received: from dc6wp-exch02.marvell.com ([4.21.29.225])
 by mx0a-0016f401.pphosted.com (PPS) with ESMTPS id 4jma96r09e-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 16 Dec 2026 22:16:50 -0800 (PST)
Received: from DC6WP-EXCH02.marvell.com (10.76.176.209) by
 DC6WP-EXCH02.marvell.com (10.76.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Wed, 16 Dec 2026 22:16:48 -0800
Received: from maili.marvell.com (10.69.176.80) by DC6WP-EXCH02.marvell.com
 (10.76.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Wed, 16 Dec 2026 22:16:48 -0800
Received: from hyd1-dt91330 (unknown [10.29.36.146])
 by maili.marvell.com (Postfix) with SMTP id 949453F7058;
 Wed, 16 Dec 2026 22:16:44 -0800 (PST)
Date: Thu, 17 Dec 2026 06:16:43 +0000
From: Akash Nair <akashn@marvell.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
CC: <u-boot@lists.u-boot-project.org>, Tom Rini <trini@konsulko.com>, "Jerome
 Forissier" <jerome.forissier@arm.com>, Ratheesh Kannoth
 <rkannoth@marvell.com>, Abishake Sivasanmugam <asivasanmuga@marvell.com>,
 Naveen Mamindlapalli <naveenm@marvell.com>, Peter Robinson
 <pbrobinson@gmail.com>, Marek Vasut <marek.vasut@mailbox.org>, Alice Guo
 <alice.guo@oss.nxp.com>, Simon Glass <sjg@chromium.org>
Subject: Re: [PATCH v2 2/4] net: pcs: Add Synopsys DesignWare XPCS driver
Message-ID: <pmmgtyb4kbmjzkebhgcpllisqfxafkzakg6tfuiuv6mdmiznx4@wygryejndg3v>
Mail-Followup-To: Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>, 
 Jerome Forissier <jerome.forissier@arm.com>,
 Ratheesh Kannoth <rkannoth@marvell.com>, 
 Abishake Sivasanmugam <asivasanmuga@marvell.com>,
 Naveen Mamindlapalli <naveenm@marvell.com>, 
 Peter Robinson <pbrobinson@gmail.com>, Marek Vasut <marek.vasut@mailbox.org>, 
 Alice Guo <alice.guo@oss.nxp.com>, Simon Glass <sjg@chromium.org>
References: <20261215-pcs_mac_glue-v2-0-45e91f62aafc@marvell.com>
 <20261215-pcs_mac_glue-v2-2-45e91f62aafc@marvell.com>
 <084f0906-334f-4cf3-9e0b-31122a4d3114@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <084f0906-334f-4cf3-9e0b-31122a4d3114@bootlin.com>
X-Proofpoint-GUID: whipJO9BAJbGz4w9dIweojsteB77D2Qi
X-Proofpoint-ORIG-GUID: whipJO9BAJbGz4w9dIweojsteB77D2Qi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyNCBTYWx0ZWRfX5huVZSdLXdpx
 Kz0+iuKTnd1Hyia+NCb1EixtdXj8UCJ+I15tubCYhKL99hL4tcFPcKstMkYCpMm9kn8lh0e1/id
 0GS5/ts0iw+lm3Xfu3XP4moKY4AJJz0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyNCBTYWx0ZWRfX0zfW06lFfyac
 EQAiqmAZEuL7Q3PuLwnwFn4jk8zFW3uUxgwbtDmIMRurhKbLRGe/0QTVIEEUBc86fVaWG6IWl1S
 Fnsv7OrdftF70KiHX2Roqdu4HCLt2KAONuEUWtksDXswk6HIoy5dLUhMhvc4KCczmLBmJ67m2bf
 eed6si8uxSJEIoYlUng3gvec42RyLsaAMwId58MlGvn+OjpFeDCove5k6Tr4hAS790MisGIgzgg
 xBE2IOqYExxhBmMrul2q0gE17T7IQNtsfX+aaZcfLaVyvc38GLUDeSDMIIqNdmSf/tt1P9XY8AL
 /0y4Vn5EseUbTIchMA/M5eMRJhtK7dTBBFZoPd/ZwtfKfu78AuNu0xNTyqQS4QoQJ+bSoVvzBQF
 kdHCU9CDRQ29wmT2+dSW/t4bFZyqb4Yxej0fV7FUfaXuFycUgbsjnJVcrXdpxh3UVipvzITWM2B
 nfesc/DGVbJ+B5wG/qw==
X-Authority-Analysis: v=2.4 cv=GbKCDgXL c=1 sm=1 tr=0 ts=6b237e52 cx=c_pps
 a=gIfcoYsirJbf48DBMSPrZA==:117 a=gIfcoYsirJbf48DBMSPrZA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=l0iWHRpgs5sLHlkKQ1IR:22 a=TtqV-g6YmW1Jfm2GSLaY:22 a=P-IC7800AAAA:8
 a=MUBP82v2uywsJ6fVwhgA:9 a=CjuIK1q_8ugA:10 a=d3PnA9EDa4IxuAV0gXij:22
 a=MFGKaY01a69EiItyHKLY:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Maxime,

Thanks for the review.

On 2026-12-15 at 13:51:10, Maxime Chevallier (maxime.chevallier@bootlin.com) wrote:
> [...]
>
> > +=============================  ==============  ============  ===========
> > +Interface mode                 neg_mode        Speed (Mbps)  Negotiation
> > +=============================  ==============  ============  ===========
> > +PHY_INTERFACE_MODE_1000BASEKX  PCS_NEG_INBAND  1000          Clause 37
>
> 802.3 section 36.2.5.2.7 Auto-Negotiation process says:
>
> When the PCS is used with a PMD other than 1000BASE-KX,
> see Clause 37 for a description of the Auto-Negotiation process
> and Config_Reg contents.
>
> (...)
>
> When the PCS is used with a 1000BASE-KX PMD, see Clause 73 for a
> description of the Auto-Negotiation process.
>
> So for 1000BaseKX, we should use C73.
>
> Are you sure what you want to use is actually 1000BaseKX and
> not just 1000BaseX ?
>

You are right. What the driver programs for this mode is 1000BASE-X
(PCS in 1000BASE-X mode, Clause 37 auto-negotiation), so the
1000BASE-KX name was wrong. I will rename it to
PHY_INTERFACE_MODE_1000BASEX in v3, in the driver, the documentation,
the dm test and the MP201 glue.

1000BASE-KX proper, with Clause 73 auto-negotiation, is not
implemented by this series. The XPCS can do it, and I would add it as
a separate mode on top later rather than grow this series.

Thanks,
Akash Nair
