Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57FCD606A31A
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 05:50:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=gYRV5jKz;
	dkim=pass (2048-bit key, unprotected) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=NeoxVNhu
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 772B960816;
	Tue, 22 Dec 2026 05:50:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tcGW-CPXw3En; Tue, 22 Dec 2026 05:50:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 25EE1607C5
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797918656;
	b=JTn1qLFQn8dalsX+shOWKxzPB2kSWS1j+NE19F3bTktpkRJCCGSOYPuQRgI8j36biYR/
	 unS8khLdXeM/z83HhGdevUv1O2utNo0petZYD10dFdBr/Sn4ZKH9NjPgP58bAh9aq0VBu
	 zQVmO/1VjlKhGcVs/UrBx0qxolI05JnY7gboCtaNI3ELAbSPrgsAP7cqF4KkFSy7CJPm+
	 tHW+A7SDqs9uzPfaxqJ1weMBpba/tn9AWWv+6wPhRt1eQJBb0CMcXKFMxDj40d9edTeij
	 9REn9EUu7U0722R6B99ftyV7/VY58v4y3XWIHNNP62b/eLvKx5IceGHfYsxYjboiVrg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797918656;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:Received:Received:Date:From:To:CC:
	 Subject:Message-ID:Mail-Followup-To:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=yR80Q3iZQShOEPjTv+e01RJeg4zO3v9JKFOSftnqy+E=;
	b=qqmHfy2vw1ti2CH6GzLC5cyy18fblNLwYIaNDa8U4M+rYJnELQeDAKMNEhFxRBGFuQGT
	 tWqud6hF+EAatTXlrIY1EfTUmSiezrRPs3xrBcmnggbGilE2TS65wkCmxyp5WliSK/G5W
	 5pGuCEPu90Z1HRCKZEjrWOIK/L+xIou4C171lmCnkh/4wHlwxjB2P6IUJpWm8HIvMSYWm
	 FuwmKQWuGT4D36wAUsv2TDQGgHyLcSKXW1on8+XypSqzKMgoSBkBLJTC0AcLk9/w2WNb6
	 wFKMqIiiNPWL7cE9mx3YqAxHtYrXnZK72KZeNFE9EF0AwtyvpvzaAXS3Rtuo5ORL1/w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797918656;
	bh=yR80Q3iZQShOEPjTv+e01RJeg4zO3v9JKFOSftnqy+E=;
	h=Date:From:To:CC:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=gYRV5jKzA6TBLYrX9ln6jRhVp/h2SQRhSX6HVOpY1fp75Qbi1xZnnY1h2N2HV5BNS
	 Pu2zFiel174lvOc4ulyU9q/GhLL+sraUkpgC/mooeGQxEcRWUGWaETRJdyt+AAnBqA
	 BpO7E4g7UMLdMqtEa3lOVo7jls3SfampOQ3Ozp1rxTUaD5e1O6AjWstJSgG+rat0X5
	 1r4o9hV6YWlmF8LM1qnMotHOvyBpAo/3lveob+H2giNMC+wUtlLFYpzmoJBcgucLGA
	 W1yITuBGrafMJcStoienRi9tGvHX6NbUOXc/cianfqc7VcZo42mfI0ooM7BO1R2VcS
	 l0I3HwrDuMstA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 25EE1607C5;
	Tue, 22 Dec 2026 05:50:56 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 5E06AD3
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 05:50:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3BE3580BE7
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 05:50:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fqzqzeMZ0Wgq for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 05:50:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0D0AF80A88
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=67.231.148.174
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=67.231.148.174;
 helo=mx0b-0016f401.pphosted.com;
 envelope-from=prvs=38166b606d=akashn@marvell.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=marvell.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256
 header.s=pfpt0220 header.b=NeoxVNhu
Received: from mx0b-0016f401.pphosted.com (mx0a-0016f401.pphosted.com
 [67.231.148.174])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0D0AF80A88
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 05:50:53 +0000 (UTC)
Received: from pps.filterd (m0045849.ppops.net [127.0.0.1])
 by mx0a-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BM5TdDH3177675; Mon, 21 Dec 2026 21:50:40 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=pfpt0220; bh=yR80Q3iZQShOEPjTv+e01RJeg
 4zO3v9JKFOSftnqy+E=; b=NeoxVNhu6tk3hOZ2wKc9YDpNXnkCjSZTpAFqxbF0P
 MnSa6vXSFPX1KPsuJ2xGc84QRQe2QJl2OVtxItDm+1m+MbDlUOZZUnvvPjEB26DW
 BEiTTwAiAz/txJ5ABRTLb6fh0q1nxjCcuy9t8/hgwEuhxbBsKSDou8GE7c5ReqoC
 zsKvKAM0aHaVGc2j1bKV56LLY8VqEjPNYb7uh4QbUtoUrUBZ3BYlNoWerolleLCu
 iWXQ6IFEkoo+usZDjQblfNP9/SIMXtufj61jMDkTAaLra5r2uFmgCVp2xwu3YBtq
 PyqC7Vj4iBpQDlqaulWsuXdghb21w+68jMvBUgs9QAKiQ==
Received: from dc5-exch05.marvell.com ([199.233.59.128])
 by mx0a-0016f401.pphosted.com (PPS) with ESMTPS id 4jq0bsunfw-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 21 Dec 2026 21:50:39 -0800 (PST)
Received: from DC5-EXCH05.marvell.com (10.69.176.209) by
 DC5-EXCH05.marvell.com (10.69.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Mon, 21 Dec 2026 21:50:39 -0800
Received: from maili.marvell.com (10.69.176.80) by DC5-EXCH05.marvell.com
 (10.69.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Mon, 21 Dec 2026 21:50:39 -0800
Received: from hyd1-dt91330 (unknown [10.29.36.146])
 by maili.marvell.com (Postfix) with SMTP id 73A843F707A;
 Mon, 21 Dec 2026 21:50:35 -0800 (PST)
Date: Tue, 22 Dec 2026 05:50:34 +0000
From: Akash Nair <akashn@marvell.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
CC: <u-boot@lists.u-boot-project.org>, Tom Rini <trini@konsulko.com>, "Jerome
 Forissier" <jerome.forissier@arm.com>, Ratheesh Kannoth
 <rkannoth@marvell.com>, Abishake Sivasanmugam <asivasanmuga@marvell.com>,
 Naveen Mamindlapalli <naveenm@marvell.com>, Peter Robinson
 <pbrobinson@gmail.com>, Marek Vasut <marek.vasut@mailbox.org>, Alice Guo
 <alice.guo@oss.nxp.com>, Simon Glass <sjg@chromium.org>
Subject: Re: [PATCH v2 4/4] net: dwc_eth_xgmac: Add Marvell MP201 glue
Message-ID: <smavclpmd5lx7joz7sefltwr2tgchxmjttviazpiae5fh57urk@wa3mnbmoxdeq>
Mail-Followup-To: Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>, 
 Jerome Forissier <jerome.forissier@arm.com>,
 Ratheesh Kannoth <rkannoth@marvell.com>, 
 Abishake Sivasanmugam <asivasanmuga@marvell.com>,
 Naveen Mamindlapalli <naveenm@marvell.com>, 
 Peter Robinson <pbrobinson@gmail.com>, Marek Vasut <marek.vasut@mailbox.org>, 
 Alice Guo <alice.guo@oss.nxp.com>, Simon Glass <sjg@chromium.org>
References: <20261215-pcs_mac_glue-v2-0-45e91f62aafc@marvell.com>
 <20261215-pcs_mac_glue-v2-4-45e91f62aafc@marvell.com>
 <5c0e1e2d-5aff-4cd8-ba64-6ffca900ee66@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <5c0e1e2d-5aff-4cd8-ba64-6ffca900ee66@bootlin.com>
X-Proofpoint-GUID: rLfmbyWDNjgWw37I2hwg95j5WyBOzYEr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxNiBTYWx0ZWRfX29XeFcjdsTVW
 j1Qh3B0iw2gugnOaC1WqhZHBOV04MreImGyCHUXmdhfHrjSuqESckbjNzig+oAjx/Jc36t1VAyD
 /KBrZwp2zAQmYVK+BYMg2HSKSF9Z1TA=
X-Authority-Analysis: v=2.4 cv=crwOAF4i c=1 sm=1 tr=0 ts=6b2a0faf cx=c_pps
 a=rEv8fa4AjpPjGxpoe8rlIQ==:117 a=rEv8fa4AjpPjGxpoe8rlIQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=l0iWHRpgs5sLHlkKQ1IR:22 a=EAYMVhzMl8SCOHhVQcBL:22 a=P-IC7800AAAA:8
 a=1gmP9oZus33MYCaYumUA:9 a=CjuIK1q_8ugA:10 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxNiBTYWx0ZWRfXxSS9gkM8j7S4
 oHsbgwFPpLAOxQPFb1kTpYI7iX6UKsSjgoAOPjiWVAJrgs++9jO4vHCO8HkKD0qyUyVV3PedEWr
 fKCphLCezOrK7i05AbkA73x5DfaCYZKKRY8gzcWjIweaKxtvFrq9JxyIYE5/UMBggZ+Bp9+yFCl
 f4Xg0/LbV8L7W0GHPKfImCdfrnG7iSmZJiDfqjqCx98+GPxYcrlokLDTCvOmPZrJtqFA4Lt5QI0
 job+h4R+N0m97kvJTcKVb0TBC0KMWm42+7dsMGbkX1IsN6c+BYcvdM25VTAmGPS++zd4OHaVU4d
 pNoGvMweVW9vcgGGqDwEQwju4dHk4edVfQHGH3pvelfBp+B7Zf8FH3hAuQLcNlaZMrctk6UQY9X
 bVuV7PoZFVPB8S5ksIvINNaiXMFCRbYFuriHNuWoI7NPh4Dhq2w8wBSCTIF62p8WWXr9AzVmkDT
 nzc8AoXvJRagmjU96LA==
X-Proofpoint-ORIG-GUID: rLfmbyWDNjgWw37I2hwg95j5WyBOzYEr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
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

Agreed, I will keep a single 10GBASE-R path in the PCS core, the XPCS driver
and the MP201 glue. Plain 10GBASE-R uses no PCS auto-negotiation.
10GBASE-KR is that same 10GBASE-R interface with in-band Clause 73,
selected with the standard "managed" = "in-band-status" property. I am
taking that as the net_mode selector you suggested.

PHY_INTERFACE_MODE_10GKR already exists in U-Boot, so I will leave the
enum in place and stop using it in these drivers.

I will send this in v3.

Thanks,
Akash

On 2026-12-18 at 09:24:41, Maxime Chevallier (maxime.chevallier@bootlin.com) wrote:
> 
> We've made the mistake on the kernel side before, of separating
> 10GBaseR and 10GBaseKR as dedicated phy_interface_t modes.
> 
> 10GBaseR is your MAC -> PHY/SFP protocol, 10GBaseKR is the medium.
> 
> Just handle 10GBaseR in the PCS core, xpcs driver and xgmac glue, and
> then select if you want plain 10GBaseR or 10GBase-KR by chosing
> the net_mode maybe ?
> 
> That would also avoid some redundancy in the code,
> 
> Maxime
> 
