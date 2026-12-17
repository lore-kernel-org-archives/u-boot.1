Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACCD9606A6A1
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 16:52:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ATgEDJNU;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=B9VhaFRN
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E9B3441126;
	Thu, 17 Dec 2026 16:52:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hba36DgsVFeR; Thu, 17 Dec 2026 16:52:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A38C141121
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797526372;
	b=qDXTGGV7WskMwp45Kw5aVQAhCzj0p+GafKI0uzNU94mvo8/g48l8gLrwloKKNx4pF2zM
	 4FiJSGNiIYAMAZ6/CXwoOLsT7tOqiDxYpM6vMSHKErdq/pALE8RyPZzrqquNdlsq2rhNS
	 UinmKG76sM0c1fwkUhuipxkf5odbHVzeD6uq/aegsr7DyBmqiPOeQmlhtr9ak+d35WPii
	 tI2KZ59eUPRaEa3cGTzfBDKUXbDQC3oLRzwNBmBpZuA8aW5nVQJbt+b1Cds7RTpxRwi/K
	 manIcjE0Z6iJrd6SAWR1vLC/AdImO3nhqsiPuhu88Ppr1u2F9JocJApwBvk5C+T/9LQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797526372;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Last-TLS-Session-Version:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=OGIQnWynpBKhiqzTQmuztY+Io+1oSMds4oOYx7c3evM=;
	b=KJcl5eoaMtH75vKTZP4qZ+kN8lJrOpEq2kr8DOfRFLzs3psjxfGEFSiFoXJqGZEVm+0v
	 OJA+FPdyeioMT/5S2k+NHD13oWveir7z85hchaUBCF1QRe4WwC9HiAbkfJhkcnA7aCLgV
	 Z7pHWJyWCUAlvaRF+F9JWETWZAnTjRM66bcKRmC3O+sAp9zR/osLhzjRuDT4bTs2LqeIB
	 srx9m1W6jAa1KXJebajkYWq14wUUtAizg01BuAxnxCd0o0GpvXJRXxkstNCsMj3r42sRr
	 GreMQzBex22X8H6cZDyHB1D61zqtWLAv6hFHg/jaK3BJ+/WF2LYEqHTxCIt+TkZNAdA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797526372;
	bh=OGIQnWynpBKhiqzTQmuztY+Io+1oSMds4oOYx7c3evM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ATgEDJNU03klPBe8zqObhFL5Vw8cqHCsviXcBDo+0AC7ib7Tk5dyl27WKIasRTotU
	 X8r4TbvUexNFH4Wtw0fywy4tR7VstGS7OmCjP49jAvBMm3W8WcRIUVjcjLelR7puDi
	 54cQDo/8fF1oo9ksvVr5iV+VUMmc9xjD41yhe4gtR88VF+zzHQz+uW4lMacGxdXf6t
	 uLeRMKPHWXLptXPWoh7ppbdSyJ+KQmbZjvMyVCZbDlD1O793C7TmYTweZvkJcz2Ka7
	 OulDCipqrBHiJsk9RFAprr/Q22BTAsiyDHAmfPrcs60EKygD3qY/8TJT6dWamnOH3a
	 miDjKHApG6zug==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A38C141121;
	Thu, 17 Dec 2026 16:52:52 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 66644E5C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 16:52:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4C3BA811F5
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 16:52:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zIKMPH5bdGll for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 16:52:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 26460811F0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=185.246.85.4
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=bastien.curutchet@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256
 header.s=dkim header.b=B9VhaFRN
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 26460811F0
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 16:52:47 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id C327B4E41A16;
 Thu, 17 Dec 2026 16:52:44 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 9570D60439;
 Thu, 17 Dec 2026 16:52:44 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 2F567103C1F4B; Thu, 17 Dec 2026 17:52:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797526363; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=OGIQnWynpBKhiqzTQmuztY+Io+1oSMds4oOYx7c3evM=;
 b=B9VhaFRNvoiagdQrhxfztXJ4VthNw/9Nit3SzxzcbhDTBz0IX74fC1dheJBxk30Rhc3+1M
 2mMhwXRxPKxqgFhAmadblpclrLWcN3JzZYbOovotXnpxMgclsbVrHyC1JuKD1GSkO5klwz
 lUgDqZd8R9JGa79iPHswku8DHec+a2UCh37yAkH1HefOKTH1m+tr11fmWvmKmSOPWQoDFA
 jP3z3RvH/fcWDdqGWUNcBRVkPI3TH1PutxaoxhtbWWDhzcrM3oIBCSMW3CLM2dnLBTgIaG
 1Y7okyAQ3rNPUDtLt1WazI36eRSX5OvehKtuQZpLgDjHckHqlXjsd27tFnIrrQ==
Message-ID: <e9fe73d5-7403-4dcc-9125-bf76004dedfa@bootlin.com>
Date: Thu, 17 Dec 2026 17:52:36 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/5] mtd: spi-nor: add generic flash support
To: Takahiro Kuwano <takahiro.kuwano@infineon.com>,
 u-boot@lists.u-boot-project.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Vignesh R <vigneshr@ti.com>, Tom Rini <trini@konsulko.com>,
 Aristo Chen <aristo.chen@canonical.com>,
 Cheng Ming Lin <chengminglin@mxic.com.tw>,
 Cheng Ming Lin <linchengming884@gmail.com>,
 Alvin Zhou <alvinzhou@mxic.com.tw>,
 Tudor Ambarus <Tudor.Ambarus@microchip.com>,
 Cyrille Pitchen <Cyrille.Pitchen@microchip.com>,
 =?UTF-8?Q?Miqu=C3=A8l_Raynal?= <miquel.raynal@bootlin.com>
References: <20261202-spi-nor-sfdp-v1-0-7da74b91566d@bootlin.com>
Content-Language: en-US
From: Bastien Curutchet <bastien.curutchet@bootlin.com>
In-Reply-To: <20261202-spi-nor-sfdp-v1-0-7da74b91566d@bootlin.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

On 12/2/26 4:57 PM, Bastien Curutchet wrote:
> SFDP provides enough information to successfully initialize a NOR-flash
> chip. Yet if the JEDEC ID of a NOR-flash isn't listed in one of the
> manufacturer tables, its initialization fails, even if it contains SFDP
> tables.
> 
> Add a "generic flash" to be used as a fallback when the JEDEC ID isn't
> recognized. The initialization then relies only on the SFDP parsing.
> 
> Also add support for parsing the optional 4-Bytes Address Instruction
> Table to be able to support generic flash bigger than 16 MiB.
> 
> Patch 1 to 3 prepare the introduction of the generic flash support.
> Patch 4 adds the generic flash support
> Patch 5 adds 4BAIT support
> 
Gentle ping here :)

Has anyone had a chance to take a look at this?


Kind regards,
Bastien
