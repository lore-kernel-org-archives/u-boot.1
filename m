Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFBD5606A31D
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 12:59:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ssuN6zVO;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=m6TkENPS
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C4BCA605D3;
	Fri, 11 Dec 2026 12:59:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9HEFfsDpb4tq; Fri, 11 Dec 2026 12:59:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A299E60A87
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796993964;
	b=qrYVrgzsV9fuPCoaWtawfdMOZBuK7cWwqnvTwcVdTuphw/AE42fWPjjtXY+P7VGPqfGo
	 fA/CE2FrisXZMyND5kP08HjPRM34oeCcC4igJ0q61gDYipzZqZX4M8+5xzXb/0I6INB+0
	 FUrb+D9amg1L3Q/9rupGx/NJ0T+93QhfnyTIcsPalqg2AK/+XTkUUyax8f7+tPNNEvHXE
	 86pe/AL/G7grnOpJrm6gPKiW00mHMs14zSepU8QkOFLfakac2EyunzIeiMsrkun7eBjdP
	 huApw5eq03pE7qBEDlnfLSSNI0c+IQJhkVRKQ26lyAz1sQ6OdEWmaCmd+bDHg0VF+Sg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796993964;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Last-TLS-Session-Version:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=ONJ/PiB+8wol0FsuHzX0ZzknCvEBPVSFuq2/seXov/o=;
	b=XVdTklOgP1dMRLmJsJnrEvEHzRR5APHXJN1MyYbpMW2ul3K9ADpy03OrE/HGjJjmvkFX
	 0tqH6jj+LMktCxHEMfLayKoZNf9mO4iLsI4H8b5g2jCdArYPTMwfxeX/TLiLb9sf23fes
	 kA1eZmKezJdu1yB3qWd42L6zefW+TBrrqrlqiqTc/azaVMXvr4S8MRwZkVzInyuCm2MMs
	 sb5FfWnD5EYyPWfpf3YShK4nSHE2OGpkdkt8m2TXBvPdIgKSruNt7vD4UPKgKvoV8Ryvw
	 KoDT5ZvkRUxupAOY96gIVtyckD2X0okQErVEv2QwMKJOiS44FS7iQbhmIPmSsnzjqug==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796993964;
	bh=ONJ/PiB+8wol0FsuHzX0ZzknCvEBPVSFuq2/seXov/o=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ssuN6zVOliU3aZtUloo4j8uRg3DhzEvjZxzQoErk25y0SaulpedOBJS+8piF76RvF
	 +qLm4jrQrNxbYmueQxP7cpbeky+vhDjQ3ZhodNcxnVMsnECLtgHlFKoxaghBv47K7b
	 yIY+dqZsDxZGKRQlBFZNmCTLFC86nB+RFtjxdhrv3rIYAyYusvdLXOSkPZOOU+Nc6y
	 lzZC3T5PM4Qb7J/n6ALmPzAbluyhblyQEilZdY2Duo4wFLJe0zZpw4y+LXpiWoOq25
	 Wnl7wIz4PzVOjkJNGPgjpxQAT5mimLTCUdhikljN3wlpa6FlvQ6C8P4vmnlDfq268X
	 gdiIWWnol5Ivg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A299E60A87;
	Fri, 11 Dec 2026 12:59:24 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 4B19D1BF
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 12:59:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3D33981099
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 12:59:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id o5wxfbZGlJYF for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 12:59:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 21D0C80FF8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=185.246.85.4
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=maxime.chevallier@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256
 header.s=dkim header.b=m6TkENPS
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 21D0C80FF8
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 12:59:19 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 84DF24E41968;
 Fri, 11 Dec 2026 12:59:17 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 5397760223;
 Fri, 11 Dec 2026 12:59:17 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 60AAC11ED0149; Fri, 11 Dec 2026 13:59:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796993952; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=ONJ/PiB+8wol0FsuHzX0ZzknCvEBPVSFuq2/seXov/o=;
 b=m6TkENPS/7AOP63o85GnOX2n3OGkdOhs8ZXHO8RdezMTHCpczlqPp+Q2tCOPfWKLxJukbo
 Zl7/he6lbigJf1r4iEszGVIaZar/jzclforJngmx7vgQphBI0qeVsFoGyYCmcAzR4uo0DI
 keatwW3/I6cgvs27K8KPP98ByTD8Uopf/oSuy3BtgDLJeBeyJ6x7QIduHWTQpXsmLhv7/P
 eX+MpwOy9eUbJQ8cryuWfAbaU7ngvsf6TumdIKqyqXfWl3cYZ+IMSreR6QvkYifCgV6DyJ
 uKZ15Qy4eJW7ojxRLmzY+86UuFBIK4qgMBeBBTuhdRNKw1EKifiKVEyUD2erDA==
Message-ID: <a9e5fc38-41a8-4574-bbf5-3b38577f6c74@bootlin.com>
Date: Fri, 11 Dec 2026 13:59:05 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/6] arm: octeontx2: Add Marvell CN10K SoC support
To: Tom Rini <trini@konsulko.com>
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Aaron Williams <awilliams@marvell.com>, u-boot@lists.u-boot-project.org,
 Naveen Mamindlapalli <naveenm@marvell.com>,
 Subbaraya Sundeep <sbhatta@marvell.com>,
 Bharat Bhushan <bbhushan2@marvell.com>, sgoutham@marvell.com,
 George Cherian <gcherian@marvell.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Stefan Roese <stefan.roese@mailbox.org>,
 Miquel Raynal <miquel.raynal@bootlin.com>,
 Paul Cercueil <paul.cercueil@bootlin.com>, thomas.richard@bootlin.com,
 gregory.clement@bootlin.com
References: <20261209100931.71325-1-maxime.chevallier@bootlin.com>
 <20261209165233.GW3176972@bill-the-cat>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261209165233.GW3176972@bill-the-cat>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tom,

On 12/9/26 17:52, Tom Rini wrote:
> On Wed, Dec 09, 2026 at 11:09:24AM +0100, Maxime Chevallier wrote:
> 
>> Hi,
>>
>> This series introduces support for the Marvell CN10K series of SoCs.
>> It's based on ARM Neoverse N2, and shares some of the Octeon TX2's boot
>> sequence. The main differences are the platform identification, that's
>> done based on compatible instead of MIDR registers, and the memory
>> layour that's slightly different than OTX2.
>>
>> This series allows reaching a prompt and booting a kernel, but doesn't
>> include support for networking, which will come later.
>>
>> This was developped based on the work from Marvell engineers
>> Naveen Mamindlapalli and Subbaraya Sundeep, who will co-maintain the
>> CN10K support.
>>
>> The devicetree comes from TF-A, so we don't have any in this series.
> 
> Since the device tree comes from TF-A, shouldn't bloblist be enabled for
> passage of it? Thanks!

On this platform, the DT is passed the same was as on Octeon TX2, a raw
pointer to it is set by TF-A in the x1 register directly. That's why it's
not enabled here.

Thanks for the review,

Maxime


