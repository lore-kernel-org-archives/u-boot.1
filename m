Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 958D7606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 20:08:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Na9s6dfl;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=DRDObJPZ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 28B6740BA1;
	Wed, 23 Dec 2026 20:08:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id K33o5dUCqtgL; Wed, 23 Dec 2026 20:08:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 126C64064F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798056533;
	b=Q+p/zk4r99vRQ1VbZL1uXnSwEze77MuOCEZKOH6CAbZzG2simgbl0C/s9uiHPyxE9/OT
	 2wnUqM7V73Ke3Jrxnjehmt2am5e3VSbJGFqpkf6GXqQHsW0rwPB/K50piM4A4ZIvsHP5G
	 qDFFyeFkNHHVHiaFh8RmFCmOFwZNbdc1dSjcpCKmHm7p92FlzixZQKQQTi8jvtF8rNDPj
	 bp07HQjGKmxq1KilO3sSHxRSs2kT47i93r3Ld8mFJiEAPZxBx2OkWiytnnIEk9UXU13wW
	 fWZA91W3sAfRf5WBYMqV/pbD57Yp/revio07f1WVFHYWWpMvpOrPZK21ZpGEzKPeHxg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798056533;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-Amp-Result:Received:Received:Received:Date:From:To:CC:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=43dfYFRNV1A0XpyBm/k3M23vlzZmvth0jiz1dtj+4Ak=;
	b=TiSRj6AnGNpOvsLzv6mQSoVBk0wg1UKudAA4BHoX8CeQsxy5iztPdaU4gCD7Wd29wAdD
	 2jGj57HJsEKjqarVpBDQVe5pRiDZHrC4uO0/4qV7YMVEmggLZ2vAUf1F9XRawGVxVmTBU
	 +n23/e2VxJooFwSHootT2Z7S7XME4EqgwgAWIeM6Ntzjy9P0eoinYegrRLWl1PnE/qQ+6
	 lCZBsBVD2PJldUHroTUYoynqnMvD7k0S/t+KiLGIUEW4HJPrcf1iSPcDBtLlAgbJjvDbV
	 pJz3Ny4CEoLE3qXDtlxXJT2tcbgwP4TOhePuX2aBI4ow4KqTgUs3CaxgBdbnA+wYbeQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=DRDObJPZ;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798056533;
	bh=43dfYFRNV1A0XpyBm/k3M23vlzZmvth0jiz1dtj+4Ak=;
	h=Date:From:To:CC:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Na9s6dflfUMRKPEuIRjS+Lv7WPMsz69E0Imzyxa3Cjgx9f2DzaH3+35jsnpNzC8hy
	 +7rQEWZMknAYuxzQ/FpSCHolVVyrW6R0egGc+CxNroQUgZtYIZFJ+KjZyI5JORwI/m
	 gaHitZbccOsp1aYpf83yGnw/ZmhFU+UljX7XuZN1/v2VcqB0ikE5m6CR1G4USrhEqP
	 1IlmDSjQbp+FKVrl3+A26owiAyWpqAT1iqU5CTBhV7iq2wgDx33g/fGwnIoU3CxF8T
	 v8qkBRq9srHbaOKxtd03ML3pURCT1HWVnL8Qi4S+qCDysHhVwjF8MvZqyc8fn8EiNt
	 yYdYmSU3O3EEg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 126C64064F;
	Wed, 23 Dec 2026 20:08:53 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id B522D3C4
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 20:08:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9AA6B4064F
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 20:08:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jAwSP2cVRGaB for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 20:08:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org B62D0404C9
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=68.232.154.123
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=68.232.154.123;
 helo=esa.microchip.iphmx.com;
 envelope-from=prvs=8105b25e0=charles.perry@microchip.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=microchip.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=microchip.com header.i=@microchip.com
 header.a=rsa-sha256 header.s=mchp header.b=DRDObJPZ
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com
 [68.232.154.123])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B62D0404C9
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 20:08:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
 t=1798056530; x=1829592530;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:in-reply-to;
 bh=ucOGCcDqeNWYuX8jAoRtS4PfbDQ6W8+Tp4EMvj/6o3c=;
 b=DRDObJPZ7w8lIZt4MC8eQPtgjrQzASyTL0jXEBt15LDlgIt9thJv5IgB
 IfSoOd09mKKIWO1ATGEEzOqyRPSXzfl51Q129AHstP1ZiFYvlsCakWtW2
 qFWZs6A322p3KcH6YhzAkBqJwPb6XzgcaMMFeQz+2VK4bVvaqXAyAy21C
 R1N58r1SeHvBz4m9ANsw1lsqucG4xQU3MOFaaECcEdcUrXMvhbo3naBm4
 9z1b5l+TVbeturn6rEjsaB+WOonRe5ntWUOOwQdQoT7YpR5Z+kLvn8mKs
 opvevxhQJdE4npF6zqom30oKO/gQU+WIuCxtYH2y6JtoIUPHGTh+iWhas w==;
X-CSE-ConnectionGUID: EZiD1sXmTZ+KPyEbuKSIyg==
X-CSE-MsgGUID: VKOq7xvCQmi/xHt8dTFSGA==
X-IronPort-AV: E=Sophos;i="6.29,123,1794898800"; d="scan'208";a="67289072"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
 by esa4.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256;
 23 Dec 2026 13:08:48 -0700
Received: from chn-vm-ex01.mchp-main.com (10.10.85.143) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Wed, 23 Dec 2026 13:08:48 -0700
Received: from MON-LT-C78453.mchp-main.com (10.10.85.11) by
 chn-vm-ex01.mchp-main.com (10.10.85.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58 via Frontend Transport; Wed, 23 Dec 2026 13:08:47 -0700
Date: Wed, 23 Dec 2026 15:08:45 -0500
From: Charles Perry <charles.perry@microchip.com>
To: Joshua Yeong <joshua.yeong@starfivetech.com>
CC: Charles Perry <charles.perry@microchip.com>,
 "u-boot@lists.u-boot-project.org" <u-boot@lists.u-boot-project.org>,
 "trini@konsulko.com" <trini@konsulko.com>, "leo.liang@sifive.com"
 <leo.liang@sifive.com>
Subject: Re: [PATCH 2/2] firmware: rpmi: Make the response timeout configurable
Message-ID: <aywqTQ9PpwAKT11h@MON-LT-C78453.mchp-main.com>
References: <20261222074929.485294-1-joshua.yeong@starfivetech.com>
 <20261222074929.485294-3-joshua.yeong@starfivetech.com>
 <aysWvW96s2N1VGU7@MON-LT-C78453.mchp-main.com>
 <c3748613-f0f4-406a-b9aa-b0a11423cfd0@starfivetech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <c3748613-f0f4-406a-b9aa-b0a11423cfd0@starfivetech.com>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-7.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 02:12:07AM +0000, Joshua Yeong wrote:
> On 23-Dec-2026 8:33 AM, Charles Perry wrote:
> > On Tue, Dec 22, 2026 at 03:49:28PM +0800, Joshua Yeong wrote:
> >> The shared memory transport gives up on a response after 20 ms, which is
> >> too short when the communication with the PuC is slow.
> >>
> >> Add a Kconfig option for the timeout. The default stays at 20 ms.
> > 
> > How does OpenSBI solves this issue? Or how do you solve this problem in
> > OpenSBI?
> > 
> > From what I understand OpenSBI hardcodes 20ms [1] and there's no way to
> > configure it other than patching the code.
> > 
> > [1]: https://elixir.bootlin.com/opensbi/v1.9/source/include/sbi_utils/mailbox/rpmi_msgprot.h#L87
> > 
> 
> Hi Charles,
> 
> I will be submitting changes to OpenSBI as well.
> 

Good Idea!

The implementation of rpmi-shmem in U-Boot follows what OpenSBI did with
some simplifications where possible. It would be better that new problems
get solved first in OpenSBI rather than here.

Also, I'm noting that SCMI uses a DT property 'arm,max-rx-timeout-ms' [1]
rather than a config. That seems like a better idea because a timeout is more
of a firmware detail rather than something a user wants to choose.

[1]: https://elixir.bootlin.com/linux/v7.4/source/Documentation/devicetree/bindings/firmware/arm,scmi.yaml#L127

-- 
Thanks,
Charles
